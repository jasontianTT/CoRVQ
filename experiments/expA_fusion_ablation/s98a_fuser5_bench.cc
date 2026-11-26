// Campaign S98-A: Unified Stage-1 Five-Policy Stage-2 Four-Qubit Fusion Ablation
// + Per-Circuit Preparation Breakdown + Exact Measured L2 / State Fidelity + PMU Instret
#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <limits>
#include <set>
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
#include "../../../../src/candidates.h"
#include "s86_univ4q.h"
#include "circuit_qsim_parser.h"
#include "fuser_mqubit.h"
#include "gate_appl.h"
#include "gates_qsim.h"
#include "io_file.h"
#include "matrix.h"
#include "r10_binding.h"
#include "simulator_basic.h"

using For = R16For;
using SimSegQ32 = r11::Simulator<For, 20>;

static inline uint64_t Tick() {
  return std::chrono::duration_cast<std::chrono::nanoseconds>(
             std::chrono::steady_clock::now().time_since_epoch())
      .count();
}

static void Require(bool value, const char* why) {
  if (!value) throw std::runtime_error(why);
}

static void PinOpenMPThreads(unsigned threads) {
#ifndef R10_K230
  R16SetupThreads(threads);
  if (threads == 1) {
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(0, &set);
    sched_setaffinity(0, sizeof(set), &set);
    return;
  }
  #pragma omp parallel num_threads(threads)
  {
    unsigned tid = unsigned(omp_get_thread_num());
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(tid, &set);
    sched_setaffinity(0, sizeof(set), &set);
  }
#else
  (void)threads;
#endif
}

struct PerfCounters {
#ifndef R10_K230
  int fd_cyc = -1;
  int fd_ins = -1;
  PerfCounters() {
    perf_event_attr pe{};
    pe.size = sizeof(pe);
    pe.type = PERF_TYPE_HARDWARE;
    pe.disabled = 1;
    pe.exclude_kernel = 1;
    pe.exclude_hv = 1;
    pe.inherit = 1;
    pe.config = PERF_COUNT_HW_CPU_CYCLES;
    fd_cyc = int(syscall(__NR_perf_event_open, &pe, 0, -1, -1, 0));
    pe.config = PERF_COUNT_HW_INSTRUCTIONS;
    fd_ins = int(syscall(__NR_perf_event_open, &pe, 0, -1, -1, 0));
  }
  ~PerfCounters() {
    if (fd_cyc >= 0) close(fd_cyc);
    if (fd_ins >= 0) close(fd_ins);
  }
  void Start() {
    if (fd_cyc >= 0) { ioctl(fd_cyc, PERF_EVENT_IOC_RESET, 0); ioctl(fd_cyc, PERF_EVENT_IOC_ENABLE, 0); }
    if (fd_ins >= 0) { ioctl(fd_ins, PERF_EVENT_IOC_RESET, 0); ioctl(fd_ins, PERF_EVENT_IOC_ENABLE, 0); }
  }
  void Stop(uint64_t& cyc, uint64_t& ins) {
    cyc = 0; ins = 0;
    if (fd_cyc >= 0) {
      ioctl(fd_cyc, PERF_EVENT_IOC_DISABLE, 0);
      long long v = 0;
      if (read(fd_cyc, &v, sizeof(v)) == sizeof(v) && v > 0) cyc = uint64_t(v);
    }
    if (fd_ins >= 0) {
      ioctl(fd_ins, PERF_EVENT_IOC_DISABLE, 0);
      long long v = 0;
      if (read(fd_ins, &v, sizeof(v)) == sizeof(v) && v > 0) ins = uint64_t(v);
    }
  }
#else
  uint64_t c0 = 0, i0 = 0;
  void Start() {
    asm volatile("rdcycle %0\n\trdinstret %1" : "=r"(c0), "=r"(i0) :: "memory");
  }
  void Stop(uint64_t& cyc, uint64_t& ins) {
    uint64_t c1 = 0, i1 = 0;
    asm volatile("rdcycle %0\n\trdinstret %1" : "=r"(c1), "=r"(i1) :: "memory");
    cyc = c1 - c0;
    ins = i1 - i0;
  }
#endif
};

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

static std::vector<unsigned> ParseThreadList(const std::string& s) {
  std::vector<unsigned> out;
  std::stringstream ss(s);
  std::string item;
  while (std::getline(ss, item, ',')) {
    if (!item.empty()) out.push_back(unsigned(std::stoul(item)));
  }
  Require(!out.empty(), "empty thread list");
  return out;
}

static void InitStateParallel(unsigned threads, float* dst, size_t amplitudes) {
  For(threads).RunRanges(2 * amplitudes, [&](unsigned, unsigned, uint64_t b, uint64_t e) {
    if (b < e) std::memset(dst + b, 0, (e - b) * sizeof(float));
  });
  dst[0] = 1.0f;
}

static void InitStateDouble(double* dst, size_t amplitudes) {
  std::memset(dst, 0, 2 * amplitudes * sizeof(double));
  dst[0] = 1.0;
}

struct PreparedOp {
  std::vector<unsigned> q;
  std::vector<float> matrix;
  int exact_cls = -1;
  int univ3_id = -1;
  int univ4_id = -1;
  uint64_t perm_offsets[16] = {};
  std::vector<float> perm_matrix;
};

struct PreparedProgram {
  unsigned n = 0;
  std::vector<PreparedOp> ops;
  unsigned h4_total = 0;
  unsigned h4_wide = 0;
  unsigned h4_fallback = 0;
  unsigned h3_disc = 0;
  unsigned merges = 0;
  unsigned rejects = 0;
  uint64_t stage2_ns = 0;
  uint64_t classify_ns = 0;
};

static void FinalizeOp(PreparedProgram& prog, PreparedOp& op) {
  op.exact_cls = S84ClassifyExact<float>(op.q, op.matrix);
  if (op.q.size() == 3) {
    uint8_t perm[8] = {};
    op.univ3_id = S84PrepareUniv3Q<float>(op.q, op.matrix, perm, op.perm_matrix);
    if (op.univ3_id >= 0) {
      for (unsigned u = 0; u < 8; ++u) op.perm_offsets[u] = 2 * r1::Offset(perm[u], op.q);
      ++prog.h3_disc;
    }
  } else if (op.q.size() == 4) {
    ++prog.h4_total;
    uint8_t perm4[16] = {};
    op.univ4_id = S86PrepareUniv4Q<float>(op.q, op.matrix, perm4, op.perm_matrix);
    if (op.exact_cls >= 0 || op.univ4_id >= 0) {
      if (op.univ4_id >= 0) {
        for (unsigned u = 0; u < 16; ++u) op.perm_offsets[u] = 2 * r1::Offset(perm4[u], op.q);
      }
      ++prog.h4_wide;
    } else {
      ++prog.h4_fallback;
    }
  }
}

static unsigned MaxCompSize16(const qsim::Matrix<float>& m) {
  uint32_t adj[16] = {};
  for (unsigned r = 0; r < 16; ++r) {
    adj[r] |= (1u << r);
    for (unsigned c = 0; c < 16; ++c) {
      if (S84IsNonZero(m[2 * (r * 16 + c)]) || S84IsNonZero(m[2 * (r * 16 + c) + 1])) {
        adj[r] |= (1u << c);
        adj[c] |= (1u << r);
      }
    }
  }
  uint32_t seen = 0;
  unsigned max_k = 0;
  for (unsigned s = 0; s < 16; ++s) {
    if (seen & (1u << s)) continue;
    uint32_t comp = 0, frontier = (1u << s);
    while (frontier) {
      unsigned u = __builtin_ctz(frontier);
      frontier &= frontier - 1;
      if (comp & (1u << u)) continue;
      comp |= (1u << u);
      frontier |= adj[u] & ~comp;
    }
    seen |= comp;
    unsigned k = __builtin_popcount(comp);
    if (k > max_k) max_k = k;
  }
  return max_k;
}

static unsigned CountNNZ16(const qsim::Matrix<float>& m) {
  unsigned nnz = 0;
  for (unsigned idx = 0; idx < 256; ++idx) {
    if (S84IsNonZero(m[2 * idx]) || S84IsNonZero(m[2 * idx + 1])) ++nnz;
  }
  return nnz;
}

static void MultiplyTwoOps(const std::vector<unsigned>& qA, const qsim::Matrix<float>& mA,
                           const std::vector<unsigned>& qB, const qsim::Matrix<float>& mB,
                           const std::vector<unsigned>& qOut, qsim::Matrix<float>& mOut) {
  const unsigned hOut = unsigned(qOut.size());
  qsim::MatrixIdentity(1u << hOut, mOut);
  auto apply_one = [&](const std::vector<unsigned>& qs, const qsim::Matrix<float>& ms) {
    if (qs.size() == hOut) {
      qsim::MatrixMultiply(hOut, ms, mOut);
    } else {
      unsigned sub_mask = 0;
      for (unsigned q : qs) {
        for (unsigned idx = 0; idx < hOut; ++idx) {
          if (qOut[idx] == q) { sub_mask |= (1u << idx); break; }
        }
      }
      qsim::MatrixMultiply(sub_mask, unsigned(qs.size()), ms, hOut, mOut);
    }
  };
  apply_one(qA, mA);
  apply_one(qB, mB);
}

struct Stage1Node {
  std::vector<unsigned> q;
  uint64_t mask = 0;
  qsim::Matrix<float> mat;
  bool active = true;
};

// Five unified Stage-2 policies sharing IDENTICAL Stage-1 F = 3 inputs & disjoint-support guard!
enum PolicyKind : unsigned {
  kPolF3 = 0,
  kPolF3Sham = 1,
  kPolNoGate = 2,
  kPolNnz64 = 3,
  kPolNnz32 = 4,
  kPolK4 = 5,
};

static const char* ModeNames[] = {
    "f3",
    "f3_sham",
    "f4_no_gate",
    "f4_nnz64",
    "f4_nnz32",
    "f4_k4",
};
static constexpr unsigned kNumModes = 6;

static PreparedProgram BuildFromStage1(unsigned n, const std::vector<Stage1Node>& stage1, PolicyKind pol) {
  PreparedProgram prog;
  prog.n = n;
  std::vector<Stage1Node> nodes = stage1;

  uint64_t t_s2_0 = Tick();
  if (pol != kPolF3 && pol != kPolF3Sham) {
    qsim::Matrix<float> cand_mat;
    std::vector<unsigned> cand_q;
    cand_q.reserve(4);
    bool changed = true;
    while (changed) {
      changed = false;
      for (size_t i = 0; i < nodes.size(); ++i) {
        if (!nodes[i].active) continue;
        uint64_t intervening = 0;
        for (size_t j = i + 1; j < nodes.size(); ++j) {
          if (!nodes[j].active) continue;
          uint64_t umask = nodes[i].mask | nodes[j].mask;
          if (__builtin_popcountll(umask) <= 4 && (nodes[j].mask & intervening) == 0) {
            cand_q.clear();
            for (unsigned b = 0; b < n; ++b) {
              if (umask & (uint64_t{1} << b)) cand_q.push_back(b);
            }
            MultiplyTwoOps(nodes[i].q, nodes[i].mat, nodes[j].q, nodes[j].mat, cand_q, cand_mat);
            bool accept = true;
            if (cand_q.size() == 4) {
              if (pol == kPolNoGate) accept = true;
              else if (pol == kPolNnz64) accept = (CountNNZ16(cand_mat) <= 64);
              else if (pol == kPolNnz32) accept = (CountNNZ16(cand_mat) <= 32);
              else if (pol == kPolK4) accept = (MaxCompSize16(cand_mat) <= 4);
            }
            if (accept) {
              nodes[i].q = cand_q;
              nodes[i].mask = umask;
              nodes[i].mat = cand_mat;
              nodes[j].active = false;
              ++prog.merges;
              changed = true;
              continue;
            } else {
              ++prog.rejects;
            }
          }
          intervening |= nodes[j].mask;
        }
      }
    }
  }
  uint64_t t_s2_1 = Tick();
  prog.stage2_ns = t_s2_1 - t_s2_0;

  uint64_t t_cl_0 = Tick();
  for (auto& nd : nodes) {
    if (!nd.active) continue;
    PreparedOp op;
    op.q = std::move(nd.q);
    op.matrix.assign(nd.mat.begin(), nd.mat.end());
    FinalizeOp(prog, op);
    prog.ops.push_back(std::move(op));
  }
  uint64_t t_cl_1 = Tick();
  prog.classify_ns = t_cl_1 - t_cl_0;
  return prog;
}

static inline unsigned PickSpanSafeSlot(unsigned n, size_t elem_bytes, unsigned lanes,
                                        unsigned minq, uint64_t groups, unsigned clmul,
                                        bool& use_unit) {
  const uint64_t span_len = std::min({uint64_t{256}, groups, uint64_t{1} << minq});
  const uint64_t state_bytes = (uint64_t{2} << n) * elem_bytes;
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

static void ApplyExactIdx32(const For& loop, unsigned n, const PreparedOp& o,
                            float* s, unsigned slot, unsigned lanes) {
  const uint64_t groups = uint64_t{1} << (n - o.q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
  for (unsigned c = 0; c < (1u << o.q.size()); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  auto fn = S84GetExact32(o.exact_cls, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[16];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned c = 0; c < (1u << o.q.size()); ++c) ptr[c] = base + offset[c];
    fn(ptr, batch, o.matrix.data(), index, 1, 0);
  });
}

static void ApplyExactUnit32(const For& loop, unsigned n, const PreparedOp& o,
                             float* s, unsigned slot, unsigned lanes) {
  const uint64_t groups = uint64_t{1} << (n - o.q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
  for (unsigned c = 0; c < (1u << o.q.size()); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  auto fn = S84GetExact32(o.exact_cls, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[16];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned c = 0; c < (1u << o.q.size()); ++c) ptr[c] = base + offset[c];
    fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
  });
}

static void ApplyUnivIdx32(const For& loop, unsigned n, const PreparedOp& o,
                           float* s, unsigned slot, unsigned lanes, bool is_h4) {
  const unsigned h = is_h4 ? 4u : 3u;
  const unsigned d = 1u << h;
  const uint64_t groups = uint64_t{1} << (n - h);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
  auto fn = is_h4 ? S86GetUniv4_32(o.univ4_id, slot) : S84GetUniv32(o.univ3_id, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[16];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < d; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, batch, o.perm_matrix.data(), index, 1, 0);
  });
}

static void ApplyUnivUnit32(const For& loop, unsigned n, const PreparedOp& o,
                            float* s, unsigned slot, unsigned lanes, bool is_h4) {
  const unsigned h = is_h4 ? 4u : 3u;
  const unsigned d = 1u << h;
  const uint64_t groups = uint64_t{1} << (n - h);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
  auto fn = is_h4 ? S86GetUniv4_32(o.univ4_id, slot) : S84GetUniv32(o.univ3_id, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[16];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < d; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, span_len, o.perm_matrix.data(), span_offs, n_spans, 0);
  });
}

__attribute__((noinline)) static void ExecuteSpanSafeFP32(
    unsigned threads, unsigned n, const PreparedProgram& p,
    SimSegQ32& sim, SimSegQ32::StateSpace::State& state, float* data, unsigned lanes) {
  For loop(threads);
  for (const auto& o : p.ops) {
    const unsigned minq = o.q[0];
    const uint64_t groups = uint64_t{1} << (n - o.q.size());
    if (o.exact_cls >= 0) {
      bool u = false;
      unsigned sl = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84ExactCertLmul(o.exact_cls), u);
      if (u) ApplyExactUnit32(loop, n, o, data, sl, lanes);
      else ApplyExactIdx32(loop, n, o, data, sl, lanes);
    } else if (o.univ4_id >= 0) {
      bool u = false;
      unsigned sl = PickSpanSafeSlot(n, 4, lanes, minq, groups, S86Univ4CertLmul(o.univ4_id), u);
      if (u) ApplyUnivUnit32(loop, n, o, data, sl, lanes, true);
      else ApplyUnivIdx32(loop, n, o, data, sl, lanes, true);
    } else if (o.univ3_id >= 0) {
      bool u = false;
      unsigned sl = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84UnivCertLmul(o.univ3_id), u);
      if (u) ApplyUnivUnit32(loop, n, o, data, sl, lanes, false);
      else ApplyUnivIdx32(loop, n, o, data, sl, lanes, false);
    } else {
      sim.ApplyGate(o.q, o.matrix.data(), state);
    }
  }
}

struct FidelityMetrics {
  bool ok = false;
  double max_abs = 0.0;
  double l2_err = 0.0;
  double norm_psi = 0.0;
  double norm_ref = 0.0;
  double norm_drift = 0.0;
  double fidelity = 0.0;
  double infidelity = 0.0;
};

template <typename RefFP>
static FidelityMetrics ComputeFidelity(const float* psi, const RefFP* ref, size_t amplitudes, double tol) {
  FidelityMetrics fm;
  bool finite = true;
  double n_psi2 = 0.0, n_ref2 = 0.0, l2_sq = 0.0;
  double dot_re = 0.0, dot_im = 0.0;
  double max_abs = 0.0;
  for (size_t i = 0; i < amplitudes; ++i) {
    double pr = double(psi[2 * i]), pi = double(psi[2 * i + 1]);
    double rr = double(ref[2 * i]), ri = double(ref[2 * i + 1]);
    double dr = pr - rr, di = pi - ri;
    if (!std::isfinite(pr) || !std::isfinite(pi)) finite = false;
    double ar = std::abs(dr), ai = std::abs(di);
    if (ar > max_abs) max_abs = ar;
    if (ai > max_abs) max_abs = ai;
    l2_sq += dr * dr + di * di;
    n_psi2 += pr * pr + pi * pi;
    n_ref2 += rr * rr + ri * ri;
    // <ref | psi> = conj(ref) * psi = (rr - i ri)(pr + i pi)
    dot_re += rr * pr + ri * pi;
    dot_im += rr * pi - ri * pr;
  }
  fm.max_abs = max_abs;
  fm.l2_err = std::sqrt(l2_sq);
  fm.norm_psi = std::sqrt(n_psi2);
  fm.norm_ref = std::sqrt(n_ref2);
  fm.norm_drift = std::abs(fm.norm_psi - 1.0);
  // Numerically stable infidelity = ||u_hat - alpha * r_hat||_2^2 where alpha = <r_hat | u_hat>
  double inv_p = (fm.norm_psi > 0.0) ? (1.0 / fm.norm_psi) : 0.0;
  double inv_r = (fm.norm_ref > 0.0) ? (1.0 / fm.norm_ref) : 0.0;
  double ar = dot_re * inv_p * inv_r;
  double ai = dot_im * inv_p * inv_r;
  double infid = 0.0;
  for (size_t i = 0; i < amplitudes; ++i) {
    double ur = double(psi[2 * i]) * inv_p, ui = double(psi[2 * i + 1]) * inv_p;
    double rr = double(ref[2 * i]) * inv_r, ri = double(ref[2 * i + 1]) * inv_r;
    // alpha * r_hat = (ar + i ai)(rr + i ri)
    double pr_r = ar * rr - ai * ri;
    double pr_i = ar * ri + ai * rr;
    double er = ur - pr_r, ei = ui - pr_i;
    infid += er * er + ei * ei;
  }
  fm.infidelity = infid;
  fm.fidelity = std::max(0.0, std::min(1.0, 1.0 - infid));
  fm.ok = finite && (max_abs <= tol);
  return fm;
}

int main(int argc, char** argv) {
  try {
    Require(argc == 7, "usage: strong.table novel.table plan.txt data_root verify|measure boot_id");
    auto strong = ReadSelection(argv[1]);
    auto novel = ReadSelection(argv[2]);
    (void)strong;
    r11::active_selection = &novel;
    std::string plan_path = argv[3];
    std::string data_root = argv[4];
    std::string action = argv[5];
    std::string boot = argv[6];
    Require(action == "verify" || action == "measure", "action");

    std::ifstream pf(plan_path);
    std::string magic, threads_tok;
    unsigned ncases = 0, blocks = 0, warmups = 0, target_ms = 0;
    pf >> magic >> threads_tok >> ncases >> blocks >> warmups >> target_ms;
    Require(magic == "S98A_FP32" && ncases > 0 && blocks > 0, "plan header");
    auto thread_list = ParseThreadList(threads_tok);

    const unsigned vlen_bytes = S84VlenBytes();
    const unsigned lanes = vlen_bytes / sizeof(float);
    const uint64_t target_slot_ns = uint64_t(target_ms) * 1000000ULL;
    constexpr double kTol32 = 3e-5;
    PerfCounters perf;
    unsigned total_admissions = 0, total_obs = 0;

    const std::vector<std::pair<unsigned, unsigned>> pairs = {
        {kPolF3, kPolF3Sham},
        {kPolF3, kPolNoGate},
        {kPolF3, kPolNnz64},
        {kPolF3, kPolNnz32},
        {kPolF3, kPolK4},
    };

    for (unsigned ci = 0; ci < ncases; ++ci) {
      std::string tok, cid, qsim_rel;
      unsigned n = 0;
      pf >> tok >> cid >> n >> qsim_rel;
      Require(tok == "CASE" && n >= 8 && n <= 20, "case header");

      // 1. Parse qsim circuit
      qsim::Circuit<qsim::GateQSim<float>> circuit;
      uint64_t tp0 = Tick();
      Require(qsim::CircuitQsimParser<qsim::IOFile>::FromFile(
                  std::numeric_limits<unsigned>::max(), data_root + "/" + qsim_rel, circuit) &&
                  circuit.num_qubits == n,
              "qsim parse");
      uint64_t parse_ns = Tick() - tp0;

      // 2. Unified Stage-1 F = 3 fusion (timed cleanly; identical Stage-1 input for ALL 5 policies!)
      using Fuser = qsim::MultiQubitGateFuser<qsim::IO, qsim::GateQSim<float>>;
      Fuser::Parameter p3;
      p3.max_fused_size = 3;
      uint64_t ts1_0 = Tick();
      auto fused3 = Fuser::FuseGates(p3, n, circuit.gates, true);
      uint64_t stage1_ns = Tick() - ts1_0;

      std::vector<Stage1Node> stage1;
      stage1.reserve(fused3.size());
      for (auto& fg : fused3) {
        if (fg.qubits.empty()) continue;
        uint64_t mk = 0;
        for (unsigned q : fg.qubits) mk |= (uint64_t{1} << q);
        stage1.push_back({std::move(fg.qubits), mk, std::move(fg.matrix), true});
      }

      // 3. Build all 5 Stage-2 policies from IDENTICAL Stage-1 input
      PreparedProgram progs[kNumModes];
      for (unsigned m = 0; m < kNumModes; ++m) {
        if (m == kPolF3Sham) {
          progs[m] = progs[kPolF3];
          continue;
        }
        progs[m] = BuildFromStage1(n, stage1, static_cast<PolicyKind>(m));
        uint64_t prep_total = parse_ns + stage1_ns + progs[m].stage2_ns + progs[m].classify_ns;
        printf("{\"schema\":\"s98a-policy-meta\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"id\":\"%s\",\"n\":%u,"
               "\"raw_gates\":%zu,\"stage1_ops\":%zu,\"policy\":\"%s\",\"ops\":%zu,\"merges\":%u,\"rejects\":%u,"
               "\"h4_total\":%u,\"h4_wide\":%u,\"h4_fallback\":%u,\"parse_ns\":%llu,\"stage1_ns\":%llu,"
               "\"stage2_ns\":%llu,\"classify_ns\":%llu,\"prep_total_ns\":%llu}\n",
               boot.c_str(), vlen_bytes * 8, cid.c_str(), n, circuit.gates.size(), stage1.size(),
               ModeNames[m], progs[m].ops.size(), progs[m].merges, progs[m].rejects,
               progs[m].h4_total, progs[m].h4_wide, progs[m].h4_fallback,
               (unsigned long long)parse_ns, (unsigned long long)stage1_ns,
               (unsigned long long)progs[m].stage2_ns, (unsigned long long)progs[m].classify_ns,
               (unsigned long long)prep_total);
        fflush(stdout);
      }

      // 4. Unfused reference state (FP32 always; plus FP64 on RV2 all n<=20 & K230 n<=18!)
      const size_t amplitudes = size_t{1} << n;
      const size_t count = 2 * amplitudes;

      using RefSim32 = qsim::SimulatorBasic<qsim::SequentialFor, float>;
      RefSim32 ref_sim32(1);
      RefSim32::StateSpace ref_ss32(1);
      auto ref32 = ref_ss32.Create(n);
      InitStateParallel(1, ref32.get(), amplitudes);
      for (const auto& g : circuit.gates) qsim::ApplyGate(ref_sim32, g, ref32);

      bool have_ref64 = true;
#ifdef R10_K230
      have_ref64 = (n <= 18);  // Stay well inside K230 RT-Smart 32 MiB heap!
#endif
      std::vector<double> ref64_vec;
      if (have_ref64) {
        qsim::Circuit<qsim::GateQSim<double>> circ64;
        Require(qsim::CircuitQsimParser<qsim::IOFile>::FromFile(
                    std::numeric_limits<unsigned>::max(), data_root + "/" + qsim_rel, circ64),
                "qsim parse fp64");
        using RefSim64 = qsim::SimulatorBasic<qsim::SequentialFor, double>;
        RefSim64 ref_sim64(1);
        RefSim64::StateSpace ref_ss64(1);
        auto ref64 = ref_ss64.Create(n);
        InitStateDouble(ref64.get(), amplitudes);
        for (const auto& g : circ64.gates) qsim::ApplyGate(ref_sim64, g, ref64);
        ref64_vec.assign(ref64.get(), ref64.get() + count);
      }

      size_t alloc_bytes = ((count + 2048) * sizeof(float) + 4095) / 4096 * 4096;
      float* raw = static_cast<float*>(std::aligned_alloc(4096, alloc_bytes));
      if (!raw) throw std::bad_alloc();
      const float canary = 12345.25f;
      std::fill(raw, raw + 1024, canary);
      std::fill(raw + count + 1024, raw + count + 2048, canary);
      float* data = raw + 1024;

      auto check_canaries = [&]() {
        for (size_t i = 0; i < 1024; ++i) {
          if (raw[i] != canary || raw[count + 1024 + i] != canary) return false;
        }
        return true;
      };

      for (unsigned threads : thread_list) {
        PinOpenMPThreads(threads);
        SimSegQ32 sim32(threads);
        auto state32 = SimSegQ32::StateSpace::Create(data, n);

        auto run_one = [&](unsigned m) {
          ExecuteSpanSafeFP32(threads, n, progs[m], sim32, state32, data, lanes);
        };

        // Admission + exact measured L_inf, L_2, norm drift, and state fidelity!
        for (unsigned m = 0; m < kNumModes; ++m) {
          if (m == kPolF3Sham) continue;
          InitStateParallel(threads, data, amplitudes);
          run_one(m);
          auto f32m = ComputeFidelity<float>(data, ref32.get(), amplitudes, kTol32);
          bool can_ok = check_canaries();
          FidelityMetrics f64m;
          if (have_ref64) f64m = ComputeFidelity<double>(data, ref64_vec.data(), amplitudes, 5e-5);
          bool pass = f32m.ok && can_ok;
          printf("{\"schema\":\"s98a-admission\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"threads\":%u,\"id\":\"%s\",\"n\":%u,"
                 "\"policy\":\"%s\",\"correct\":%s,\"max_abs_f32\":%.9e,\"l2_err_f32\":%.9e,\"norm_psi\":%.12f,"
                 "\"norm_drift\":%.9e,\"fidelity_f32\":%.15f,\"infidelity_f32\":%.9e,"
                 "\"have_ref64\":%s,\"max_abs_f64\":%.9e,\"l2_err_f64\":%.9e,\"fidelity_f64\":%.15f,\"infidelity_f64\":%.9e}\n",
                 boot.c_str(), vlen_bytes * 8, threads, cid.c_str(), n, ModeNames[m],
                 pass ? "true" : "false", f32m.max_abs, f32m.l2_err, f32m.norm_psi, f32m.norm_drift,
                 f32m.fidelity, f32m.infidelity, have_ref64 ? "true" : "false",
                 f64m.max_abs, f64m.l2_err, f64m.fidelity, f64m.infidelity);
          fflush(stdout);
          ++total_admissions;
          if (!pass) { std::free(raw); return 3; }
        }

        if (action == "measure") {
          for (unsigned m = 0; m < kNumModes; ++m) {
            if (m == kPolF3Sham) continue;
            for (unsigned w = 0; w < warmups; ++w) {
              InitStateParallel(threads, data, amplitudes);
              run_one(m);
              Require(check_canaries(), "warmup canary");
            }
          }

          // Calibrate reps per policy cleanly
          uint64_t single_ns[kNumModes] = {};
          for (unsigned m = 0; m < kNumModes; ++m) {
            if (m == kPolF3Sham) { single_ns[m] = single_ns[kPolF3]; continue; }
            InitStateParallel(threads, data, amplitudes);
            uint64_t t0 = Tick();
            run_one(m);
            single_ns[m] = std::max<uint64_t>(1, Tick() - t0);
          }

          for (unsigned b = 0; b < blocks; ++b) {
            for (unsigned pid = 0; pid < pairs.size(); ++pid) {
              unsigned left = pairs[pid].first, right = pairs[pid].second;
              uint64_t min_t = std::min(single_ns[left], single_ns[right]);
              uint64_t max_t = std::max(single_ns[left], single_ns[right]);
              unsigned pair_reps = 1;
              if (target_slot_ns > 0 && min_t < target_slot_ns) {
                uint64_t needed = (target_slot_ns + min_t - 1) / min_t;
                uint64_t cap = std::max<uint64_t>(1, 150000000ULL / max_t);
                pair_reps = unsigned(std::min<uint64_t>({64ULL, needed, cap}));
                if (pair_reps < 1) pair_reps = 1;
              }
              for (unsigned pos = 0; pos < 4; ++pos) {
                unsigned m = (pos == 0 || pos == 3) ? left : right;
                uint64_t exec_sum = 0, cyc_sum = 0, ins_sum = 0;
                for (unsigned r = 0; r < pair_reps; ++r) {
                  InitStateParallel(threads, data, amplitudes);
                  uint64_t tb = Tick();
                  perf.Start();
                  run_one(m);
                  uint64_t rc = 0, ri = 0;
                  perf.Stop(rc, ri);
                  uint64_t tc = Tick();
                  exec_sum += (tc - tb);
                  cyc_sum += rc;
                  ins_sum += ri;
                }
                bool ok = check_canaries();
                double max_e = 0.0;
                for (size_t i = 0; i < count; ++i) {
                  double e = std::abs(double(data[i]) - double(ref32.get()[i]));
                  if (!std::isfinite(e) || e > kTol32) ok = false;
                  if (e > max_e) max_e = e;
                }
                printf("{\"schema\":\"s98a-obs\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"threads\":%u,\"reps\":%u,"
                       "\"id\":\"%s\",\"n\":%u,\"pair\":%u,\"left\":\"%s\",\"right\":\"%s\",\"mode\":\"%s\","
                       "\"block\":%u,\"position\":%u,\"execute_ns\":%.3f,\"cycles\":%.1f,\"instret\":%.1f,"
                       "\"correct\":%s,\"error\":%.9e}\n",
                       boot.c_str(), vlen_bytes * 8, threads, pair_reps, cid.c_str(), n, pid,
                       ModeNames[left], ModeNames[right], ModeNames[m], b, pos,
                       double(exec_sum) / pair_reps, double(cyc_sum) / pair_reps, double(ins_sum) / pair_reps,
                       ok ? "true" : "false", max_e);
                fflush(stdout);
                ++total_obs;
                if (!ok) { std::free(raw); return 3; }
              }
            }
          }
        }
      }
      std::free(raw);
    }

    printf("{\"schema\":\"s98a-summary\",\"vlen_bits\":%u,\"cases\":%u,\"admissions\":%u,\"observations\":%u,\"correct\":true}\n",
           vlen_bytes * 8, ncases, total_admissions, total_obs);
    fflush(stdout);
    return 0;
  } catch (const std::exception& e) {
    fprintf(stderr, "ERROR: %s\n", e.what());
    return 2;
  }
}
