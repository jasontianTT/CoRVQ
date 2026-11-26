// Campaign S98-B: Live-Silicon 100-Step Dynamic-Coefficient Parameter Sweep
// Comparing B1 (constant-folded CAST RVV port), B2 (UPSTREAM CAST c53ac13 compile-once runtime-coefficient
// RVV port), B3 (CoRVQ compile-free full re-prepare), and B4 (CoRVQ structure-guarded plan cache)
// across Hubbard fSim (16Q) and MaxCut QAOA p=4 (16Q), including 10 structural-boundary parameter steps!
#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

#ifndef R10_K230
#include <omp.h>
#include <sched.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <unistd.h>
#include <linux/perf_event.h>
#endif

#include "seqfor.h"
#include "r16_for.h"
#include "../../../src/candidates.h"
#include "s84_kernels.h"
#include "s98b_cast_dispatch.h"
#include "circuit_qsim_parser.h"
#include "fuser_mqubit.h"
#include "gate_appl.h"
#include "gates_qsim.h"
#include "io_file.h"
#include "r10_binding.h"
#include "simulator_basic.h"

using For = R16For;
using SimSegQ32 = r11::Simulator<For, 20>;

static inline uint64_t Tick() {
  return std::chrono::duration_cast<std::chrono::nanoseconds>(
             std::chrono::steady_clock::now().time_since_epoch())
      .count();
}

static void Require(bool v, const char* why) {
  if (!v) throw std::runtime_error(why);
}

static void PinSingleCore() {
#ifndef R10_K230
  R16SetupThreads(1);
  cpu_set_t set;
  CPU_ZERO(&set);
  CPU_SET(0, &set);
  sched_setaffinity(0, sizeof(set), &set);
#endif
}

static r11::Selection ReadSelection(const char* path) {
  r11::Selection t;
  std::ifstream f(path);
  std::string schema, build;
  f >> schema >> build >> t.identity;
  Require(schema == "R11SELECTv1" && build == R10_BUILD_ID, "table identity");
  unsigned n, h, p, m, sp;
  int k;
  while (f >> n >> h >> p >> k >> m >> sp)
    t.entries.emplace(r10::Key{n, h, p, k}, r11::Choice{m, sp});
  Require(f.eof() && !t.entries.empty(), "table parse");
  return t;
}

static void InitState(float* dst, size_t amplitudes) {
  std::memset(dst, 0, 2 * amplitudes * sizeof(float));
  dst[0] = 1.0f;
}

__attribute__((noinline)) static void PackPacked(float* d, const float* s, size_t amplitudes, unsigned lanes) {
  const size_t nblk = amplitudes / lanes;
  for (size_t blk = 0; blk < nblk; ++blk) {
    const size_t bi = blk * lanes;
    const size_t bj = blk * 2 * lanes;
    for (unsigned l = 0; l < lanes; ++l) {
      d[bj + l] = s[2 * (bi + l)];
      d[bj + lanes + l] = s[2 * (bi + l) + 1];
    }
  }
}

__attribute__((noinline)) static void UnpackPacked(float* d, const float* s, size_t amplitudes, unsigned lanes) {
  const size_t nblk = amplitudes / lanes;
  for (size_t blk = 0; blk < nblk; ++blk) {
    const size_t bi = blk * lanes;
    const size_t bj = blk * 2 * lanes;
    for (unsigned l = 0; l < lanes; ++l) {
      d[2 * (bi + l)] = s[bj + l];
      d[2 * (bi + l) + 1] = s[bj + lanes + l];
    }
  }
}

// Parameterized circuit template: stores fixed topology + base parameters + parameter slot tags
struct GateTemplate {
  std::string kind;
  unsigned time = 0;
  std::vector<unsigned> qubits;
  std::vector<double> base_params;
  int layer = 0;
};

struct CircuitTemplate {
  std::string name;
  unsigned n = 0;
  std::vector<GateTemplate> gates;
};

static CircuitTemplate LoadTemplate(const std::string& path, const std::string& name) {
  CircuitTemplate tpl;
  tpl.name = name;
  std::ifstream f(path);
  Require(bool(f), "open template");
  f >> tpl.n;
  std::string line;
  std::getline(f, line);
  int qaoa_layer = 0;
  bool seen_rx = false;
  while (std::getline(f, line)) {
    if (line.empty()) continue;
    std::istringstream ss(line);
    GateTemplate gt;
    ss >> gt.time >> gt.kind;
    if (gt.kind == "h") {
      unsigned q0; ss >> q0; gt.qubits = {q0};
    } else if (gt.kind == "cx" || gt.kind == "cz") {
      unsigned q0, q1; ss >> q0 >> q1; gt.qubits = {q0, q1};
    } else if (gt.kind == "rx" || gt.kind == "rz") {
      unsigned q0; double a; ss >> q0 >> a; gt.qubits = {q0}; gt.base_params = {a};
      if (gt.kind == "rx") { seen_rx = true; gt.layer = qaoa_layer; }
      else {
        if (seen_rx) { ++qaoa_layer; seen_rx = false; }
        gt.layer = qaoa_layer;
      }
    } else if (gt.kind == "cp") {
      unsigned q0, q1; double a; ss >> q0 >> q1 >> a; gt.qubits = {q0, q1}; gt.base_params = {a};
    } else if (gt.kind == "rxy") {
      unsigned q0; double a, b; ss >> q0 >> a >> b; gt.qubits = {q0}; gt.base_params = {a, b};
    } else if (gt.kind == "fs") {
      unsigned q0, q1; double a, b; ss >> q0 >> q1 >> a >> b; gt.qubits = {q0, q1}; gt.base_params = {a, b};
    } else {
      throw std::runtime_error("unsupported template gate: " + gt.kind);
    }
    tpl.gates.push_back(std::move(gt));
  }
  return tpl;
}

// Instantiate exact qsim::GateQSim<float> vector for parameter step vector pvec (8 doubles)
static std::vector<qsim::GateQSim<float>> InstantiateGates(
    const CircuitTemplate& tpl, const double pvec[8], bool is_hubbard) {
  using G = qsim::GateQSim<float>;
  std::vector<G> out;
  out.reserve(tpl.gates.size());
  for (const auto& gt : tpl.gates) {
    if (gt.kind == "h") {
      out.push_back(qsim::GateHd<float>::Create(gt.time, gt.qubits[0]));
    } else if (gt.kind == "cx") {
      out.push_back(qsim::GateCNot<float>::Create(gt.time, gt.qubits[0], gt.qubits[1]));
    } else if (gt.kind == "cz") {
      out.push_back(qsim::GateCZ<float>::Create(gt.time, gt.qubits[0], gt.qubits[1]));
    } else if (gt.kind == "rx") {
      double angle = is_hubbard ? gt.base_params[0] : pvec[4 + (gt.layer % 4)];
      out.push_back(qsim::GateRX<float>::Create(gt.time, gt.qubits[0], float(angle)));
    } else if (gt.kind == "rz") {
      double angle = is_hubbard ? (gt.base_params[0] * pvec[2]) : pvec[gt.layer % 4];
      out.push_back(qsim::GateRZ<float>::Create(gt.time, gt.qubits[0], float(angle)));
    } else if (gt.kind == "cp") {
      double angle = gt.base_params[0] * pvec[3];
      out.push_back(qsim::GateCP<float>::Create(gt.time, gt.qubits[0], gt.qubits[1], float(angle)));
    } else if (gt.kind == "rxy") {
      double phi = gt.base_params[0] * pvec[4];
      double theta = gt.base_params[1] * pvec[5];
      out.push_back(qsim::GateRXY<float>::Create(gt.time, gt.qubits[0], float(phi), float(theta)));
    } else if (gt.kind == "fs") {
      // pvec[6] >= 0 overrides exact boundary angle theta; otherwise scales base_params[0] by pvec[0]
      double th = (pvec[6] >= 0.0) ? pvec[6] : (gt.base_params[0] * pvec[0]);
      double ph = (pvec[7] >= 0.0) ? pvec[7] : (gt.base_params[1] * pvec[1]);
      out.push_back(qsim::GateFS<float>::Create(gt.time, gt.qubits[0], gt.qubits[1], float(th), float(ph)));
    }
  }
  return out;
}

// Compute exact 64-bit nonzero support bitmask, exact 32-byte packed scalar-category array
// (2 bits each for Re/Im -> 4 bits/entry x 64 entries = 32 bytes; zero hash-collision risk),
// plus FNV-1a pre-filter and finiteness guard for h <= 3 fixed-topology parameter sweeps.
static inline bool ComputeGuardSignature(const std::vector<float>& mat, unsigned d,
                                         uint64_t& nz_mask, uint64_t& cat_sig,
                                         uint8_t cat_bytes[32]) {
  nz_mask = 0;
  std::memset(cat_bytes, 0, 32);
  uint64_t h = 14695981039346656037ULL;
  const unsigned entries = d * d;
  for (unsigned idx = 0; idx < entries; ++idx) {
    float re = mat[2 * idx], im = mat[2 * idx + 1];
    if (!std::isfinite(re) || !std::isfinite(im)) return false;
    bool nz = S84IsNonZero(re) || S84IsNonZero(im);
    if (nz && idx < 64) nz_mask |= (uint64_t{1} << idx);
    auto cat = [](float v) -> uint8_t {
      if (!S84IsNonZero(v)) return 0;  // exact IEEE-754 +/-0.0f
      uint32_t u = 0;
      std::memcpy(&u, &v, 4);
      if (u == 0x3f800000U) return 1;  // exact +1.0f
      if (u == 0xbf800000U) return 2;  // exact -1.0f
      return 3;                        // general finite nonzero
    };
    uint8_t c = uint8_t((cat(re) << 2) | cat(im));
    if (idx < 64) {
      if ((idx & 1u) == 0u) cat_bytes[idx >> 1] = c;
      else cat_bytes[idx >> 1] |= uint8_t(c << 4);
    }
    h ^= c;
    h *= 1099511628211ULL;
  }
  cat_sig = h;
  return true;
}

struct CachedOp {
  std::vector<unsigned> q;
  uint64_t nz_mask = 0;
  uint64_t cat_sig = 0;
  uint8_t cat_bytes[32] = {};
  bool sig_valid = false;
  int exact_cls = -1;
  int univ3_id = -1;
  uint8_t perm[8] = {};
  uint64_t perm_offsets[8] = {};
  std::vector<float> matrix;
  std::vector<float> perm_matrix;
};

static inline unsigned PickSpanSafeSlot(unsigned n, unsigned lanes, unsigned minq, uint64_t groups,
                                        unsigned clmul, bool& use_unit) {
  const uint64_t span_len = std::min({uint64_t{256}, groups, uint64_t{1} << minq});
  const uint64_t state_bytes = (uint64_t{2} << n) * 4ULL;
  const bool dram_guard = (state_bytes >= 512ULL * 1024ULL) && (span_len == 2ULL * lanes);
  if (!dram_guard && span_len >= lanes) {
    use_unit = true;
    if (clmul == 4 && span_len >= 4ULL * lanes) return 4;
    if (span_len >= 2ULL * lanes) return 3;
    return 2;
  }
  use_unit = false;
  return 1;
}

static void ExecuteCoRVQOp(const For& loop, unsigned n, const CachedOp& o,
                           SimSegQ32& sim, SimSegQ32::StateSpace::State& state,
                           float* data, unsigned lanes) {
  const unsigned h = unsigned(o.q.size());
  const uint64_t groups = uint64_t{1} << (n - h);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  if (o.exact_cls >= 0) {
    bool u = false;
    unsigned sl = PickSpanSafeSlot(n, lanes, o.q[0], groups, S84ExactCertLmul(o.exact_cls), u);
    uint64_t offset[8];
    for (unsigned c = 0; c < (1u << h); ++c) offset[c] = 2 * r1::Offset(c, o.q);
    auto fn = S84GetExact32(o.exact_cls, sl);
    if (u) {
      const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
      const uint64_t n_spans = batch / span_len;
      uint32_t span_offs[256];
      for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
      r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
        float* ptr[8];
        float* base = data + 2 * r1::Base(owner * batch, o.q);
        for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
        fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
      });
    } else {
      uint32_t index[256];
      for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
      r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
        float* ptr[8];
        float* base = data + 2 * r1::Base(owner * batch, o.q);
        for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
        fn(ptr, batch, o.matrix.data(), index, 1, 0);
      });
    }
  } else if (o.univ3_id >= 0) {
    bool u = false;
    unsigned sl = PickSpanSafeSlot(n, lanes, o.q[0], groups, S84UnivCertLmul(o.univ3_id), u);
    auto fn = S84GetUniv32(o.univ3_id, sl);
    if (u) {
      const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
      const uint64_t n_spans = batch / span_len;
      uint32_t span_offs[256];
      for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
      r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
        float* ptr[8];
        float* base = data + 2 * r1::Base(owner * batch, o.q);
        for (unsigned k = 0; k < 8; ++k) ptr[k] = base + o.perm_offsets[k];
        fn(ptr, span_len, o.perm_matrix.data(), span_offs, n_spans, 0);
      });
    } else {
      uint32_t index[256];
      for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
      r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
        float* ptr[8];
        float* base = data + 2 * r1::Base(owner * batch, o.q);
        for (unsigned k = 0; k < 8; ++k) ptr[k] = base + o.perm_offsets[k];
        fn(ptr, batch, o.perm_matrix.data(), index, 1, 0);
      });
    }
  } else {
    sim.ApplyGate(o.q, o.matrix.data(), state);
  }
}

static void CheckError(const float* psi, const float* ref, size_t amplitudes,
                       double& max_abs, double& l2_err, double& infid) {
  max_abs = 0.0;
  double l2_sq = 0.0, np2 = 0.0, nr2 = 0.0, dre = 0.0, dim = 0.0;
  for (size_t i = 0; i < amplitudes; ++i) {
    double pr = double(psi[2 * i]), pi = double(psi[2 * i + 1]);
    double rr = double(ref[2 * i]), ri = double(ref[2 * i + 1]);
    double dr = pr - rr, di = pi - ri;
    max_abs = std::max(max_abs, std::max(std::abs(dr), std::abs(di)));
    l2_sq += dr * dr + di * di;
    np2 += pr * pr + pi * pi;
    nr2 += rr * rr + ri * ri;
    dre += rr * pr + ri * pi;
    dim += rr * pi - ri * pr;
  }
  l2_err = std::sqrt(l2_sq);
  double inv_p = 1.0 / std::sqrt(np2), inv_r = 1.0 / std::sqrt(nr2);
  double ar = dre * inv_p * inv_r, ai = dim * inv_p * inv_r;
  infid = 0.0;
  for (size_t i = 0; i < amplitudes; ++i) {
    double ur = double(psi[2 * i]) * inv_p, ui = double(psi[2 * i + 1]) * inv_p;
    double rr = double(ref[2 * i]) * inv_r, ri = double(ref[2 * i + 1]) * inv_r;
    double er = ur - (ar * rr - ai * ri), ei = ui - (ar * ri + ai * rr);
    infid += er * er + ei * ei;
  }
}

int main(int argc, char** argv) {
  try {
    Require(argc == 6, "usage: strong.table novel.table data_root verify|measure boot_id");
    auto strong = ReadSelection(argv[1]);
    auto novel = ReadSelection(argv[2]);
    (void)strong;
    r11::active_selection = &novel;
    std::string data_root = argv[3];
    std::string action = argv[4];
    std::string boot = argv[5];
    PinSingleCore();

    const unsigned vlen_bytes = S84VlenBytes();
    const unsigned lanes = vlen_bytes / sizeof(float);
    const unsigned max_steps = (action == "verify") ? 12u : 100u;

    struct WorkloadSpec {
      std::string name;
      std::string tpl_rel;
      std::string params_rel;
      bool is_hubbard;
      unsigned wk_id;  // 0 = hubbard, 1 = qaoa
    };
    const std::vector<WorkloadSpec> workloads = {
        {"hubbard_fsim_n16", "data/hubbard_n16.tpl", "data/hubbard_params.txt", true, 0},
        {"maxcut_qaoa_n16", "data/qaoa_n16.tpl", "data/qaoa_params.txt", false, 1},
    };

    using Fuser = qsim::MultiQubitGateFuser<qsim::IO, qsim::GateQSim<float>>;
    Fuser::Parameter p3;
    p3.max_fused_size = 3;
    For loop(1);

    for (const auto& ws : workloads) {
      auto tpl = LoadTemplate(data_root + "/" + ws.tpl_rel, ws.name);
      const unsigned n = tpl.n;
      const size_t amplitudes = size_t{1} << n;
      const size_t count = 2 * amplitudes;

      // Read 100 parameter steps (flag 0=continuous, 1=boundary; followed by 8 doubles)
      std::vector<int> step_flags;
      std::vector<std::array<double, 8>> step_params;
      {
        std::ifstream pf(data_root + "/" + ws.params_rel);
        Require(bool(pf), "open params");
        unsigned total_p = 0;
        pf >> total_p;
        for (unsigned s = 0; s < total_p; ++s) {
          int fl = 0;
          std::array<double, 8> arr{};
          pf >> fl;
          for (int k = 0; k < 8; ++k) pf >> arr[k];
          step_flags.push_back(fl);
          step_params.push_back(arr);
        }
      }
      // In verify mode, test first 6 continuous + last 6 boundary steps!
      std::vector<unsigned> run_indices;
      if (action == "verify") {
        for (unsigned i = 0; i < 6; ++i) run_indices.push_back(i);
        for (unsigned i = 90; i < 96; ++i) run_indices.push_back(i);
      } else {
        for (unsigned i = 0; i < std::min<unsigned>(max_steps, unsigned(step_params.size())); ++i)
          run_indices.push_back(i);
      }

      size_t alloc_bytes = ((count + 2048) * sizeof(float) + 4095) / 4096 * 4096;
      float* raw = static_cast<float*>(std::aligned_alloc(4096, alloc_bytes));
      float* raw_pk = static_cast<float*>(std::aligned_alloc(4096, alloc_bytes));
      if (!raw || !raw_pk) throw std::bad_alloc();
      float* data = raw + 1024;
      float* packed = raw_pk + 1024;
      SimSegQ32 sim32(1);
      auto state32 = SimSegQ32::StateSpace::Create(data, n);

      using RefSim = qsim::SimulatorBasic<qsim::SequentialFor, float>;
      RefSim ref_sim(1);
      RefSim::StateSpace ref_ss(1);
      auto ref = ref_ss.Create(n);

      // Step 0 warmup & B1 (constant-folded CAST step 0) execution measurement!
      {
        auto g0 = InstantiateGates(tpl, step_params[0].data(), ws.is_hubbard);
        auto f0 = Fuser::FuseGates(p3, n, g0, true);
        Require(f0.size() == S98BNumOps(ws.wk_id), "op count matches exported CAST kernels");
        InitState(ref.get(), amplitudes);
        for (const auto& g : g0) qsim::ApplyGate(ref_sim, g, ref);

        // Warmup B1 constant-folded & B2 runtime-coeff on step 0
        for (int w = 0; w < 2; ++w) {
          InitState(data, amplitudes);
          PackPacked(packed, data, amplitudes, lanes);
          for (unsigned oi = 0; oi < f0.size(); ++oi) {
            uint64_t groups = uint64_t{1} << (n - f0[oi].qubits.size());
            uint64_t beg = 0, end = groups / lanes;
            void* args[] = {packed, &beg, &end, const_cast<float*>(f0[oi].matrix.data())};
            S98BConstKernel(ws.wk_id, oi)(args);
          }
          UnpackPacked(data, packed, amplitudes, lanes);
        }
        double b1_e = 0, b1_l2 = 0, b1_inf = 0;
        CheckError(data, ref.get(), amplitudes, b1_e, b1_l2, b1_inf);
        Require(b1_e <= 3e-5, "B1 const accuracy");

        uint64_t b1_exec_sum = 0, b1_conv_sum = 0;
        const unsigned b1_reps = (action == "verify") ? 2u : 10u;
        for (unsigned r = 0; r < b1_reps; ++r) {
          InitState(data, amplitudes);
          uint64_t t0 = Tick();
          PackPacked(packed, data, amplitudes, lanes);
          uint64_t t1 = Tick();
          for (unsigned oi = 0; oi < f0.size(); ++oi) {
            uint64_t groups = uint64_t{1} << (n - f0[oi].qubits.size());
            uint64_t beg = 0, end = groups / lanes;
            void* args[] = {packed, &beg, &end, const_cast<float*>(f0[oi].matrix.data())};
            S98BConstKernel(ws.wk_id, oi)(args);
          }
          uint64_t t2 = Tick();
          UnpackPacked(data, packed, amplitudes, lanes);
          uint64_t t3 = Tick();
          b1_exec_sum += (t2 - t1);
          b1_conv_sum += (t1 - t0) + (t3 - t2);
        }
        printf("{\"schema\":\"s98b-b1-const\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"workload\":\"%s\",\"n\":%u,"
               "\"ops\":%zu,\"exec_ns\":%.3f,\"conv_ns\":%.3f,\"max_abs\":%.9e,\"infidelity\":%.9e}\n",
               boot.c_str(), vlen_bytes * 8, ws.name.c_str(), n, f0.size(),
               double(b1_exec_sum) / b1_reps, double(b1_conv_sum) / b1_reps, b1_e, b1_inf);
        fflush(stdout);
      }

      // Now run full 100-step parameter sweep across B2 (CAST runtime compile-once), B3 (CoRVQ re-prepare), B4 (CoRVQ guarded cache)!
      std::vector<CachedOp> b4_cache;
      uint64_t b2_fuse_tot = 0, b2_exec_tot = 0, b2_conv_tot = 0;
      uint64_t b3_fuse_tot = 0, b3_cls_tot = 0, b3_exec_tot = 0;
      uint64_t b4_fuse_tot = 0, b4_guard_tot = 0, b4_exec_tot = 0;
      uint64_t b4_hits = 0, b4_misses = 0, b4_boundary_misses = 0;
      double b2_worst_e = 0, b3_worst_e = 0, b4_worst_e = 0;
      double b2_worst_inf = 0, b3_worst_inf = 0, b4_worst_inf = 0;

      for (unsigned idx_pos = 0; idx_pos < run_indices.size(); ++idx_pos) {
        unsigned s = run_indices[idx_pos];
        int is_boundary = step_flags[s];
        auto gates = InstantiateGates(tpl, step_params[s].data(), ws.is_hubbard);

        // Reference state for exact step verification
        InitState(ref.get(), amplitudes);
        for (const auto& g : gates) qsim::ApplyGate(ref_sim, g, ref);

        // --- B2: Upstream CAST c53ac13 Compile-Once Runtime-Coefficient RVV Port ---
        uint64_t t_b2_f0 = Tick();
        auto fused_b2 = Fuser::FuseGates(p3, n, gates, true);
        uint64_t t_b2_f1 = Tick();
        Require(fused_b2.size() == S98BNumOps(ws.wk_id), "B2 fused op count");

        InitState(data, amplitudes);
        uint64_t t_b2_p0 = Tick();
        PackPacked(packed, data, amplitudes, lanes);
        uint64_t t_b2_e0 = Tick();
        for (unsigned oi = 0; oi < fused_b2.size(); ++oi) {
          uint64_t groups = uint64_t{1} << (n - fused_b2[oi].qubits.size());
          uint64_t beg = 0, end = groups / lanes;
          void* args[] = {packed, &beg, &end, const_cast<float*>(fused_b2[oi].matrix.data())};
          S98BRuntimeKernel(ws.wk_id, oi)(args);
        }
        uint64_t t_b2_e1 = Tick();
        UnpackPacked(data, packed, amplitudes, lanes);
        uint64_t t_b2_u1 = Tick();

        double b2_e = 0, b2_l2 = 0, b2_inf = 0;
        CheckError(data, ref.get(), amplitudes, b2_e, b2_l2, b2_inf);
        Require(b2_e <= 3e-5, "B2 runtime CAST accuracy");
        b2_worst_e = std::max(b2_worst_e, b2_e);
        b2_worst_inf = std::max(b2_worst_inf, b2_inf);
        uint64_t b2_f_ns = t_b2_f1 - t_b2_f0;
        uint64_t b2_e_ns = t_b2_e1 - t_b2_e0;
        uint64_t b2_c_ns = (t_b2_e0 - t_b2_p0) + (t_b2_u1 - t_b2_e1);
        b2_fuse_tot += b2_f_ns;
        b2_exec_tot += b2_e_ns;
        b2_conv_tot += b2_c_ns;

        // --- B3: CoRVQ Compile-Free Full Re-Prepare (0 ms compile) ---
        uint64_t t_b3_f0 = Tick();
        auto fused_b3 = Fuser::FuseGates(p3, n, gates, true);
        uint64_t t_b3_c0 = Tick();
        std::vector<CachedOp> b3_ops;
        b3_ops.reserve(fused_b3.size());
        for (auto& fg : fused_b3) {
          CachedOp op;
          op.q = std::move(fg.qubits);
          op.matrix.assign(fg.matrix.begin(), fg.matrix.end());
          op.exact_cls = S84ClassifyExact<float>(op.q, op.matrix);
          if (op.q.size() == 3 && op.exact_cls < 0) {
            op.univ3_id = S84PrepareUniv3Q<float>(op.q, op.matrix, op.perm, op.perm_matrix);
            if (op.univ3_id >= 0) {
              for (unsigned u = 0; u < 8; ++u) op.perm_offsets[u] = 2 * r1::Offset(op.perm[u], op.q);
            }
          }
          b3_ops.push_back(std::move(op));
        }
        uint64_t t_b3_c1 = Tick();

        InitState(data, amplitudes);
        uint64_t t_b3_e0 = Tick();
        for (const auto& op : b3_ops) ExecuteCoRVQOp(loop, n, op, sim32, state32, data, lanes);
        uint64_t t_b3_e1 = Tick();

        double b3_e = 0, b3_l2 = 0, b3_inf = 0;
        CheckError(data, ref.get(), amplitudes, b3_e, b3_l2, b3_inf);
        Require(b3_e <= 3e-5, "B3 CoRVQ re-prepare accuracy");
        std::vector<float> b3_state_copy(data, data + count);
        b3_worst_e = std::max(b3_worst_e, b3_e);
        b3_worst_inf = std::max(b3_worst_inf, b3_inf);
        uint64_t b3_f_ns = t_b3_c0 - t_b3_f0;
        uint64_t b3_c_ns = t_b3_c1 - t_b3_c0;
        uint64_t b3_e_ns = t_b3_e1 - t_b3_e0;
        b3_fuse_tot += b3_f_ns;
        b3_cls_tot += b3_c_ns;
        b3_exec_tot += b3_e_ns;

        // --- B4: CoRVQ Structure-Guarded Plan Cache (exact 32-byte category comparison; 0 ms compile) ---
        uint64_t t_b4_f0 = Tick();
        auto fused_b4 = Fuser::FuseGates(p3, n, gates, true);
        uint64_t t_b4_g0 = Tick();
        unsigned step_hits = 0, step_misses = 0;
        if (b4_cache.size() != fused_b4.size()) {
          b4_cache.assign(fused_b4.size(), CachedOp{});
        }
        for (size_t oi = 0; oi < fused_b4.size(); ++oi) {
          auto& fg = fused_b4[oi];
          auto& co = b4_cache[oi];
          const unsigned d = 1u << fg.qubits.size();
          uint64_t nz_mask = 0, cat_sig = 0;
          uint8_t cat_bytes[32];
          bool sig_ok = ComputeGuardSignature(fg.matrix, d, nz_mask, cat_sig, cat_bytes);
          bool hit = (sig_ok && co.sig_valid && !co.q.empty() && co.q == fg.qubits &&
                      co.nz_mask == nz_mask && co.cat_sig == cat_sig &&
                      std::memcmp(co.cat_bytes, cat_bytes, 32) == 0);
          if (hit) {
            ++step_hits;
            co.matrix.assign(fg.matrix.begin(), fg.matrix.end());
            if (co.univ3_id >= 0 && co.exact_cls < 0) {
              // Fast O(1) conjugation P^T U P directly using cached basis permutation!
              if (co.perm_matrix.size() != 128) co.perm_matrix.resize(128);
              for (unsigned u = 0; u < 8; ++u) {
                unsigned pu = co.perm[u];
                for (unsigned v = 0; v < 8; ++v) {
                  unsigned pv = co.perm[v];
                  co.perm_matrix[2 * (u * 8 + v)] = co.matrix[2 * (pu * 8 + pv)];
                  co.perm_matrix[2 * (u * 8 + v) + 1] = co.matrix[2 * (pu * 8 + pv) + 1];
                }
              }
            }
          } else {
            ++step_misses;
            co.q = fg.qubits;
            co.nz_mask = nz_mask;
            co.cat_sig = cat_sig;
            std::memcpy(co.cat_bytes, cat_bytes, 32);
            co.sig_valid = sig_ok;
            co.matrix.assign(fg.matrix.begin(), fg.matrix.end());
            co.exact_cls = sig_ok ? S84ClassifyExact<float>(co.q, co.matrix) : -1;
            co.univ3_id = -1;
            if (sig_ok && co.q.size() == 3 && co.exact_cls < 0) {
              co.univ3_id = S84PrepareUniv3Q<float>(co.q, co.matrix, co.perm, co.perm_matrix);
              if (co.univ3_id >= 0) {
                for (unsigned u = 0; u < 8; ++u) co.perm_offsets[u] = 2 * r1::Offset(co.perm[u], co.q);
              }
            }
          }
        }
        uint64_t t_b4_g1 = Tick();

        InitState(data, amplitudes);
        uint64_t t_b4_e0 = Tick();
        for (const auto& op : b4_cache) ExecuteCoRVQOp(loop, n, op, sim32, state32, data, lanes);
        uint64_t t_b4_e1 = Tick();

        double b4_e = 0, b4_l2 = 0, b4_inf = 0;
        CheckError(data, ref.get(), amplitudes, b4_e, b4_l2, b4_inf);
        Require(b4_e <= 3e-5, "B4 CoRVQ guarded cache accuracy");
        // Direct B3 vs B4 state-vector equivalence check (bitwise equality)
        double b3_b4_diff = 0.0;
        for (size_t bi = 0; bi < count; ++bi) {
          double d34 = std::abs(double(data[bi]) - double(b3_state_copy[bi]));
          if (d34 > b3_b4_diff) b3_b4_diff = d34;
        }
        Require(b3_b4_diff == 0.0 && std::memcmp(data, b3_state_copy.data(), count * sizeof(float)) == 0,
                "B3 vs B4 direct bitwise equivalence");
        b4_worst_e = std::max(b4_worst_e, b4_e);
        b4_worst_inf = std::max(b4_worst_inf, b4_inf);
        uint64_t b4_f_ns = t_b4_g0 - t_b4_f0;
        uint64_t b4_g_ns = t_b4_g1 - t_b4_g0;
        uint64_t b4_e_ns = t_b4_e1 - t_b4_e0;
        b4_fuse_tot += b4_f_ns;
        b4_guard_tot += b4_g_ns;
        b4_exec_tot += b4_e_ns;
        b4_hits += step_hits;
        b4_misses += step_misses;
        if (is_boundary) b4_boundary_misses += step_misses;

        printf("{\"schema\":\"s98b-step\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"workload\":\"%s\",\"step\":%u,"
               "\"boundary\":%d,\"ops\":%zu,"
               "\"b2_fuse_ns\":%llu,\"b2_exec_ns\":%llu,\"b2_conv_ns\":%llu,\"b2_err\":%.6e,"
               "\"b3_fuse_ns\":%llu,\"b3_cls_ns\":%llu,\"b3_exec_ns\":%llu,\"b3_err\":%.6e,"
               "\"b4_fuse_ns\":%llu,\"b4_guard_ns\":%llu,\"b4_exec_ns\":%llu,\"b4_err\":%.6e,"
               "\"b4_hits\":%u,\"b4_misses\":%u}\n",
               boot.c_str(), vlen_bytes * 8, ws.name.c_str(), s, is_boundary, b4_cache.size(),
               (unsigned long long)b2_f_ns, (unsigned long long)b2_e_ns, (unsigned long long)b2_c_ns, b2_e,
               (unsigned long long)b3_f_ns, (unsigned long long)b3_c_ns, (unsigned long long)b3_e_ns, b3_e,
               (unsigned long long)b4_f_ns, (unsigned long long)b4_g_ns, (unsigned long long)b4_e_ns, b4_e,
               step_hits, step_misses);
        fflush(stdout);
      }

      printf("{\"schema\":\"s98b-workload-summary\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"workload\":\"%s\","
             "\"steps\":%zu,\"b2_fuse_ms\":%.3f,\"b2_exec_ms\":%.3f,\"b2_conv_ms\":%.3f,\"b2_worst_err\":%.6e,\"b2_worst_infid\":%.6e,"
             "\"b3_fuse_ms\":%.3f,\"b3_cls_ms\":%.3f,\"b3_exec_ms\":%.3f,\"b3_worst_err\":%.6e,\"b3_worst_infid\":%.6e,"
             "\"b4_fuse_ms\":%.3f,\"b4_guard_ms\":%.3f,\"b4_exec_ms\":%.3f,\"b4_worst_err\":%.6e,\"b4_worst_infid\":%.6e,"
             "\"b4_hits\":%llu,\"b4_misses\":%llu,\"b4_boundary_misses\":%llu}\n",
             boot.c_str(), vlen_bytes * 8, ws.name.c_str(), run_indices.size(),
             b2_fuse_tot / 1e6, b2_exec_tot / 1e6, b2_conv_tot / 1e6, b2_worst_e, b2_worst_inf,
             b3_fuse_tot / 1e6, b3_cls_tot / 1e6, b3_exec_tot / 1e6, b3_worst_e, b3_worst_inf,
             b4_fuse_tot / 1e6, b4_guard_tot / 1e6, b4_exec_tot / 1e6, b4_worst_e, b4_worst_inf,
             (unsigned long long)b4_hits, (unsigned long long)b4_misses, (unsigned long long)b4_boundary_misses);
      fflush(stdout);

      std::free(raw_pk);
      std::free(raw);
    }

    printf("{\"schema\":\"s98b-done\",\"vlen_bits\":%u,\"correct\":true}\n", vlen_bytes * 8);
    fflush(stdout);
    return 0;
  } catch (const std::exception& e) {
    fprintf(stderr, "ERROR: %s\n", e.what());
    return 2;
  }
}
