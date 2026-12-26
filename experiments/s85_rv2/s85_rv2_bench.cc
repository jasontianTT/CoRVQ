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

#include <omp.h>
#include <sched.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <unistd.h>
#include <linux/perf_event.h>

#include "seqfor.h"
#include "r16_for.h"
#include "candidates.h"
#include "s84_kernels.h"
#include "s85_cast256_dispatch.h"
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

static void Require(bool value, const char* why) {
  if (!value) throw std::runtime_error(why);
}

// Strict 1-to-1 physical core pinning on 8-core Ky X1 (CPU 0..T-1)
static void PinOpenMPThreads(unsigned threads) {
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
}

// Safe Linux perf_event_open PMU counter wrapper (graceful 0 fallback if restricted)
struct PerfCounters {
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

  void Start() const {
    if (fd_cyc >= 0) {
      ioctl(fd_cyc, PERF_EVENT_IOC_RESET, 0);
      ioctl(fd_cyc, PERF_EVENT_IOC_ENABLE, 0);
    }
    if (fd_ins >= 0) {
      ioctl(fd_ins, PERF_EVENT_IOC_RESET, 0);
      ioctl(fd_ins, PERF_EVENT_IOC_ENABLE, 0);
    }
  }

  void Stop(uint64_t& cyc, uint64_t& ins) const {
    cyc = 0;
    ins = 0;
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
};

// Multi-core LPDDR4X STREAM-Triad & In-Place State-Vector Bandwidth Roofline Benchmark
static void RunRooflineBenchmark(const std::string& boot) {
  constexpr size_t N = 4 * 1024 * 1024;  // 4M floats = 16 MiB per array (48 MiB triad working set >> L2!)
  float* A = static_cast<float*>(std::aligned_alloc(4096, N * sizeof(float)));
  float* B = static_cast<float*>(std::aligned_alloc(4096, N * sizeof(float)));
  float* C = static_cast<float*>(std::aligned_alloc(4096, N * sizeof(float)));
  if (!A || !B || !C) throw std::bad_alloc();
  for (size_t i = 0; i < N; ++i) {
    A[i] = 1.0f;
    B[i] = 2.0f;
    C[i] = 0.5f;
  }
  const float scalar = 3.125f;

  for (unsigned t : {1u, 2u, 4u, 8u}) {
    PinOpenMPThreads(t);
    For loop(t);
    // Warmup
    for (int w = 0; w < 5; ++w) {
      loop.RunRanges(N, [&](unsigned, unsigned, uint64_t b, uint64_t e) {
        for (uint64_t i = b; i < e; ++i) A[i] = B[i] + scalar * C[i];
      });
    }
    std::vector<double> triad_gbps, state_rw_gbps;
    for (int rep = 0; rep < 15; ++rep) {
      uint64_t t0 = Tick();
      loop.RunRanges(N, [&](unsigned, unsigned, uint64_t b, uint64_t e) {
        for (uint64_t i = b; i < e; ++i) A[i] = B[i] + scalar * C[i];
      });
      uint64_t t1 = Tick();
      double bytes_triad = 3.0 * double(N) * sizeof(float);  // 2 reads + 1 write = 48 MiB
      triad_gbps.push_back(bytes_triad / double(t1 - t0));   // bytes / ns == GB/s (10^9 B/s)

      // 2-stream state-vector read-modify-write (16 MiB state = n=21 FP32 / n=20 FP64, read + write = 32 MiB)
      const float cr = 0.9876543f, ci = 0.1566468f;
      uint64_t s0 = Tick();
      loop.RunRanges(N / 2, [&](unsigned, unsigned, uint64_t b, uint64_t e) {
        for (uint64_t k = b; k < e; ++k) {
          float re = A[2 * k], im = A[2 * k + 1];
          A[2 * k] = cr * re - ci * im;
          A[2 * k + 1] = ci * re + cr * im;
        }
      });
      uint64_t s1 = Tick();
      double bytes_rw = 2.0 * double(N) * sizeof(float);  // 16 MiB read + 16 MiB write = 32 MiB
      state_rw_gbps.push_back(bytes_rw / double(s1 - s0));
    }
    std::sort(triad_gbps.begin(), triad_gbps.end());
    std::sort(state_rw_gbps.begin(), state_rw_gbps.end());
    printf("{\"schema\":\"s85-roofline\",\"boot_id\":\"%s\",\"threads\":%u,\"stream_triad_gbps\":%.4f,\"stream_triad_peak_gbps\":%.4f,\"state_rw_gbps\":%.4f,\"state_rw_peak_gbps\":%.4f,\"guard_sum\":%.6g}\n",
           boot.c_str(), t, triad_gbps[triad_gbps.size() / 2], triad_gbps.back(),
           state_rw_gbps[state_rw_gbps.size() / 2], state_rw_gbps.back(), double(A[0] + A[N - 1]));
    fflush(stdout);
  }
  std::free(C);
  std::free(B);
  std::free(A);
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

__attribute__((noinline)) static void Pack256(unsigned threads, float* d, const float* s, size_t amplitudes) {
  For(threads).RunRanges(amplitudes / 8, [&](unsigned, unsigned, uint64_t b, uint64_t e) {
    for (uint64_t blk = b; blk < e; ++blk) {
      size_t base_i = blk * 8;
      size_t base_j = blk * 16;
      for (unsigned l = 0; l < 8; ++l) {
        d[base_j + l] = s[2 * (base_i + l)];
        d[base_j + 8 + l] = s[2 * (base_i + l) + 1];
      }
    }
  });
}

__attribute__((noinline)) static void Unpack256(unsigned threads, float* d, const float* s, size_t amplitudes) {
  For(threads).RunRanges(amplitudes / 8, [&](unsigned, unsigned, uint64_t b, uint64_t e) {
    for (uint64_t blk = b; blk < e; ++blk) {
      size_t base_i = blk * 8;
      size_t base_j = blk * 16;
      for (unsigned l = 0; l < 8; ++l) {
        d[2 * (base_i + l)] = s[base_j + l];
        d[2 * (base_i + l) + 1] = s[base_j + 8 + l];
      }
    }
  });
}

template <typename FP>
static void InitStateParallel(unsigned threads, FP* dst, size_t amplitudes, bool is_probe) {
  if (!is_probe) {
    For(threads).RunRanges(2 * amplitudes, [&](unsigned, unsigned, uint64_t b, uint64_t e) {
      if (b < e) std::memset(dst + b, 0, (e - b) * sizeof(FP));
    });
    dst[0] = FP(1);
    return;
  }
  double norm2 = 0.0;
  for (size_t i = 0; i < amplitudes; ++i) {
    double re = std::cos(0.173 * double(i % 1021) + 0.31);
    double im = std::sin(0.239 * double(i % 997) + 0.19);
    dst[2 * i] = FP(re);
    dst[2 * i + 1] = FP(im);
    norm2 += re * re + im * im;
  }
  FP inv = FP(1.0 / std::sqrt(norm2));
  for (size_t i = 0; i < 2 * amplitudes; ++i) dst[i] *= inv;
}

template <typename FP>
struct PreparedOp {
  unsigned op_id = 0;
  std::vector<unsigned> q;
  std::vector<FP> matrix;
  int exact_cls = -1;
  int univ_id = -1;
  uint64_t perm_offsets[8] = {};
  std::vector<FP> perm_matrix;
};

template <typename FP>
struct PreparedProgram {
  unsigned n = 0;
  unsigned fusion = 3;
  int case_idx = -1;
  bool is_probe = false;
  std::vector<PreparedOp<FP>> ops;
  unsigned h3_disc_ops = 0;
  unsigned exact_hits = 0;
  unsigned univ_hits = 0;
  unsigned univ_rescued = 0;
};

template <typename FP>
static void FinalizeOp(PreparedProgram<FP>& prog, PreparedOp<FP>& op) {
  op.exact_cls = S84ClassifyExact<FP>(op.q, op.matrix);
  uint8_t perm[8] = {};
  op.univ_id = S84PrepareUniv3Q<FP>(op.q, op.matrix, perm, op.perm_matrix);
  if (op.univ_id >= 0) {
    for (unsigned u = 0; u < 8; ++u) op.perm_offsets[u] = 2 * r1::Offset(perm[u], op.q);
  }
  if (op.q.size() == 3 && op.univ_id >= 0) {
    ++prog.h3_disc_ops;
    ++prog.univ_hits;
    if (op.exact_cls < 0) ++prog.univ_rescued;
  }
  if (op.exact_cls >= 0) ++prog.exact_hits;
}

template <typename FP>
static PreparedProgram<FP> LoadS85Case(unsigned n, unsigned fusion,
                                       const std::string& data_root,
                                       const std::string& qsim_rel,
                                       const std::string& prog_rel,
                                       const std::string& gate_rel,
                                       qsim::Circuit<qsim::GateQSim<FP>>& out_circuit) {
  PreparedProgram<FP> prog;
  prog.n = n;
  prog.fusion = fusion;
  if (qsim_rel != "NONE") {
    prog.is_probe = false;
    Require(qsim::CircuitQsimParser<qsim::IOFile>::FromFile(
                std::numeric_limits<unsigned>::max(), data_root + "/" + qsim_rel, out_circuit) &&
                out_circuit.num_qubits == n,
            "qsim parse");
    if constexpr (sizeof(FP) == 4) {
      if (prog_rel != "NONE") {
        std::ifstream pf(data_root + "/" + prog_rel);
        std::string magic;
        unsigned gn = 0, gf = 0, count = 0;
        pf >> magic >> gn >> gf >> prog.case_idx >> count;
        Require(magic == "S85PROG32v1" && gn == n && gf == fusion && count > 0, "s85prog header");
        for (unsigned i = 0; i < count; ++i) {
          PreparedOp<FP> op;
          unsigned h = 0;
          pf >> op.op_id >> h;
          op.q.resize(h);
          for (unsigned j = 0; j < h; ++j) pf >> op.q[j];
          op.matrix.resize(2u << (2 * h));
          for (size_t j = 0; j < op.matrix.size(); ++j) {
            uint32_t u = 0;
            pf >> u;
            float fv = 0.0f;
            std::memcpy(&fv, &u, 4);
            op.matrix[j] = FP(fv);
          }
          FinalizeOp(prog, op);
          prog.ops.push_back(std::move(op));
        }
        return prog;
      }
    }
    using Fuser = qsim::MultiQubitGateFuser<qsim::IO, qsim::GateQSim<FP>>;
    typename Fuser::Parameter param;
    param.max_fused_size = fusion;
    auto fused = Fuser::FuseGates(param, n, out_circuit.gates, true);
    for (const auto& fg : fused) {
      if (fg.qubits.empty()) continue;
      PreparedOp<FP> op;
      op.q = fg.qubits;
      op.matrix.assign(fg.matrix.begin(), fg.matrix.end());
      FinalizeOp(prog, op);
      prog.ops.push_back(std::move(op));
    }
  } else {
    prog.is_probe = true;
    std::ifstream gf(data_root + "/" + gate_rel);
    std::string magic;
    unsigned gn = 0, gf3 = 0, gh = 0;
    gf >> magic >> gn >> gf3 >> gh;
    Require(magic == "S84GATEv1" && gn == n && gh == 3, "gate header");
    PreparedOp<FP> op;
    op.q.resize(gh);
    for (unsigned j = 0; j < gh; ++j) gf >> op.q[j];
    op.matrix.resize(2u << (2 * gh));
    for (size_t j = 0; j < op.matrix.size(); ++j) {
      double dv = 0.0;
      gf >> dv;
      op.matrix[j] = FP(dv);
    }
    FinalizeOp(prog, op);
    prog.ops.push_back(std::move(op));
  }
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

// ======================= FP32 Multi-Threaded Engine (VLEN = 256) =======================
static const char* ModeNamesFP32[] = {
    "segq_rv2",             // 0
    "component_m1",         // 1
    "corvq_137_only",       // 2
    "corvq_univ",           // 3
    "corvq_span_safe",      // 4
    "corvq_span_safe_sham", // 5
    "adapted_cast256",      // 6
    "adapted_cast256_sham", // 7
    "orig_cast256",         // 8
    "qsim_omp_f3",          // 9
};
static constexpr unsigned kNumModesFP32 = 10;
static inline bool IsPacked32(unsigned m) { return m == 6 || m == 7 || m == 8; }

static void ApplyExactIdx32(const For& loop, unsigned n, const PreparedOp<float>& o,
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

static void ApplyExactUnit32(const For& loop, unsigned n, const PreparedOp<float>& o,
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

static void ApplyUnivIdx32(const For& loop, unsigned n, const PreparedOp<float>& o,
                           float* s, unsigned slot, unsigned lanes) {
  const uint64_t groups = uint64_t{1} << (n - 3);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
  auto fn = S84GetUniv32(o.univ_id, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[8];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < 8; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, batch, o.perm_matrix.data(), index, 1, 0);
  });
}

static void ApplyUnivUnit32(const For& loop, unsigned n, const PreparedOp<float>& o,
                            float* s, unsigned slot, unsigned lanes) {
  const uint64_t groups = uint64_t{1} << (n - 3);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
  auto fn = S84GetUniv32(o.univ_id, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[8];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < 8; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, span_len, o.perm_matrix.data(), span_offs, n_spans, 0);
  });
}

__attribute__((noinline)) static void ExecuteProgramFP32(
    unsigned threads, unsigned mode, unsigned n, const PreparedProgram<float>& p,
    SimSegQ32& sim, SimSegQ32::StateSpace::State& state, float* data, unsigned lanes) {
  For loop(threads);
  if (IsPacked32(mode)) {
    const bool adapted = (mode == 6 || mode == 7);
    for (const auto& o : p.ops) {
      uint64_t tasks = (uint64_t{1} << (n - o.q.size())) / 8;
      auto kernel = S85GetCast256(p.case_idx, o.op_id, adapted);
      loop.RunRanges(tasks, [&](unsigned, unsigned, uint64_t begin, uint64_t end) {
        if (begin == end) return;
        void* args[] = {data, &begin, &end, const_cast<float*>(o.matrix.data())};
        kernel(args);
      });
    }
    return;
  }
  if (mode == 9) {
    qsim::SimulatorBasic<For, float> qsim_omp(threads);
    auto qst = qsim::SimulatorBasic<For, float>::StateSpace::Create(data, n);
    for (const auto& o : p.ops) {
      qsim_omp.ApplyGate(o.q, o.matrix.data(), qst);
    }
    return;
  }
  for (const auto& o : p.ops) {
    if (mode == 0) {
      sim.ApplyGate(o.q, o.matrix.data(), state);
      continue;
    }
    const unsigned minq = o.q[0];
    const uint64_t groups = uint64_t{1} << (n - o.q.size());
    if (mode == 1) {
      if (o.exact_cls >= 0) ApplyExactIdx32(loop, n, o, data, 0, lanes);
      else if (o.univ_id >= 0) ApplyUnivIdx32(loop, n, o, data, 0, lanes);
      else sim.ApplyGate(o.q, o.matrix.data(), state);
    } else if (mode == 2) {
      if (o.exact_cls >= 0) {
        bool u = false;
        unsigned sl = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84ExactCertLmul(o.exact_cls), u);
        if (u) ApplyExactUnit32(loop, n, o, data, sl, lanes);
        else ApplyExactIdx32(loop, n, o, data, sl, lanes);
      } else {
        sim.ApplyGate(o.q, o.matrix.data(), state);
      }
    } else if (mode == 3) {
      if (o.univ_id >= 0) {
        bool u = false;
        unsigned sl = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84UnivCertLmul(o.univ_id), u);
        if (u) ApplyUnivUnit32(loop, n, o, data, sl, lanes);
        else ApplyUnivIdx32(loop, n, o, data, sl, lanes);
      } else {
        sim.ApplyGate(o.q, o.matrix.data(), state);
      }
    } else if (mode == 4 || mode == 5) {
      if (o.exact_cls >= 0) {
        bool u = false;
        unsigned sl = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84ExactCertLmul(o.exact_cls), u);
        if (u) ApplyExactUnit32(loop, n, o, data, sl, lanes);
        else ApplyExactIdx32(loop, n, o, data, sl, lanes);
      } else if (o.univ_id >= 0) {
        bool u = false;
        unsigned sl = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84UnivCertLmul(o.univ_id), u);
        if (u) ApplyUnivUnit32(loop, n, o, data, sl, lanes);
        else ApplyUnivIdx32(loop, n, o, data, sl, lanes);
      } else {
        sim.ApplyGate(o.q, o.matrix.data(), state);
      }
    } else {
      throw std::runtime_error("unknown fp32 mode");
    }
  }
}

// ======================= FP64 Multi-Threaded Engine (VLEN = 256) =======================
static const char* ModeNamesFP64[] = {
    "rvv_dense_fp64",            // 0
    "component_m1_fp64",         // 1
    "corvq_idx_fp64",            // 2
    "corvq_univ_fp64",           // 3
    "corvq_span_safe_fp64",      // 4
    "corvq_span_safe_fp64_sham", // 5
    "qsim_omp_f3_fp64",          // 6
};
static constexpr unsigned kNumModesFP64 = 7;

static void ApplyDense64(const For& loop, unsigned n, const PreparedOp<double>& o,
                         double* s, unsigned lanes) {
  const unsigned h = unsigned(o.q.size());
  if (h < 1 || h > 3) {
    qsim::SimulatorBasic<For, double> qs(loop.num_threads);
    auto st = qsim::SimulatorBasic<For, double>::StateSpace::Create(s, n);
    qs.ApplyGate(o.q, o.matrix.data(), st);
    return;
  }
  const uint64_t groups = uint64_t{1} << (n - h);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  uint64_t offset[8];
  for (unsigned c = 0; c < (1u << h); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  if (span_len >= lanes) {
    const uint64_t n_spans = batch / span_len;
    uint32_t span_offs[256];
    for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 16 * r1::Base(j * span_len, o.q);
    S84Kernel64 fn = (h == 1) ? s84_dense64_h1_u : (h == 2 ? s84_dense64_h2_u : s84_dense64_h3_u);
    r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
      double* ptr[8];
      double* base = s + 2 * r1::Base(owner * batch, o.q);
      for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
      fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
    });
  } else {
    uint32_t index[256];
    for (unsigned j = 0; j < batch; ++j) index[j] = 16 * r1::Base(j, o.q);
    S84Kernel64 fn = (h == 1) ? s84_dense64_h1_v : (h == 2 ? s84_dense64_h2_v : s84_dense64_h3_v);
    r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
      double* ptr[8];
      double* base = s + 2 * r1::Base(owner * batch, o.q);
      for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
      fn(ptr, batch, o.matrix.data(), index, 1, 0);
    });
  }
}

static void ApplyExactIdx64(const For& loop, unsigned n, const PreparedOp<double>& o,
                            double* s, unsigned slot, unsigned lanes) {
  const uint64_t groups = uint64_t{1} << (n - o.q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < batch; ++j) index[j] = 16 * r1::Base(j, o.q);
  for (unsigned c = 0; c < (1u << o.q.size()); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  auto fn = S84GetExact64(o.exact_cls, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    double* ptr[16];
    double* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned c = 0; c < (1u << o.q.size()); ++c) ptr[c] = base + offset[c];
    fn(ptr, batch, o.matrix.data(), index, 1, 0);
  });
}

static void ApplyExactUnit64(const For& loop, unsigned n, const PreparedOp<double>& o,
                             double* s, unsigned slot, unsigned lanes) {
  const uint64_t groups = uint64_t{1} << (n - o.q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 16 * r1::Base(j * span_len, o.q);
  for (unsigned c = 0; c < (1u << o.q.size()); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  auto fn = S84GetExact64(o.exact_cls, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    double* ptr[16];
    double* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned c = 0; c < (1u << o.q.size()); ++c) ptr[c] = base + offset[c];
    fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
  });
}

static void ApplyUnivIdx64(const For& loop, unsigned n, const PreparedOp<double>& o,
                           double* s, unsigned slot, unsigned lanes) {
  const uint64_t groups = uint64_t{1} << (n - 3);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  for (unsigned j = 0; j < batch; ++j) index[j] = 16 * r1::Base(j, o.q);
  auto fn = S84GetUniv64(o.univ_id, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    double* ptr[8];
    double* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < 8; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, batch, o.perm_matrix.data(), index, 1, 0);
  });
}

static void ApplyUnivUnit64(const For& loop, unsigned n, const PreparedOp<double>& o,
                            double* s, unsigned slot, unsigned lanes) {
  const uint64_t groups = uint64_t{1} << (n - 3);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 16 * r1::Base(j * span_len, o.q);
  auto fn = S84GetUniv64(o.univ_id, slot);
  r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    double* ptr[8];
    double* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < 8; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, span_len, o.perm_matrix.data(), span_offs, n_spans, 0);
  });
}

__attribute__((noinline)) static void ExecuteProgramFP64(
    unsigned threads, unsigned mode, unsigned n, const PreparedProgram<double>& p,
    double* data, unsigned lanes) {
  if (mode == 6) {
    qsim::SimulatorBasic<For, double> qsim_omp(threads);
    auto qst = qsim::SimulatorBasic<For, double>::StateSpace::Create(data, n);
    for (const auto& o : p.ops) qsim_omp.ApplyGate(o.q, o.matrix.data(), qst);
    return;
  }
  For loop(threads);
  for (const auto& o : p.ops) {
    if (mode == 0) {
      ApplyDense64(loop, n, o, data, lanes);
      continue;
    }
    const unsigned minq = o.q[0];
    const uint64_t groups = uint64_t{1} << (n - o.q.size());
    if (mode == 1) {
      if (o.exact_cls >= 0) ApplyExactIdx64(loop, n, o, data, 0, lanes);
      else if (o.univ_id >= 0) ApplyUnivIdx64(loop, n, o, data, 0, lanes);
      else ApplyDense64(loop, n, o, data, lanes);
    } else if (mode == 2) {
      if (o.exact_cls >= 0) ApplyExactIdx64(loop, n, o, data, 1, lanes);
      else if (o.univ_id >= 0) ApplyUnivIdx64(loop, n, o, data, 1, lanes);
      else ApplyDense64(loop, n, o, data, lanes);
    } else if (mode == 3) {
      if (o.univ_id >= 0) {
        bool u = false;
        unsigned sl = PickSpanSafeSlot(n, 8, lanes, minq, groups, S84UnivCertLmul(o.univ_id), u);
        if (u) ApplyUnivUnit64(loop, n, o, data, sl, lanes);
        else ApplyUnivIdx64(loop, n, o, data, sl, lanes);
      } else {
        ApplyDense64(loop, n, o, data, lanes);
      }
    } else if (mode == 4 || mode == 5) {
      if (o.exact_cls >= 0) {
        bool u = false;
        unsigned sl = PickSpanSafeSlot(n, 8, lanes, minq, groups, S84ExactCertLmul(o.exact_cls), u);
        if (u) ApplyExactUnit64(loop, n, o, data, sl, lanes);
        else ApplyExactIdx64(loop, n, o, data, sl, lanes);
      } else if (o.univ_id >= 0) {
        bool u = false;
        unsigned sl = PickSpanSafeSlot(n, 8, lanes, minq, groups, S84UnivCertLmul(o.univ_id), u);
        if (u) ApplyUnivUnit64(loop, n, o, data, sl, lanes);
        else ApplyUnivIdx64(loop, n, o, data, sl, lanes);
      } else {
        ApplyDense64(loop, n, o, data, lanes);
      }
    } else {
      throw std::runtime_error("unknown fp64 mode");
    }
  }
}

struct PairSpec {
  unsigned id, left, right;
};

static std::vector<unsigned> ParseThreadList(const std::string& s) {
  std::vector<unsigned> out;
  std::stringstream ss(s);
  std::string item;
  while (std::getline(ss, item, ',')) {
    unsigned t = unsigned(std::stoul(item));
    Require(t == 1 || t == 2 || t == 4 || t == 8, "thread count");
    out.push_back(t);
  }
  Require(!out.empty(), "empty thread list");
  return out;
}

template <typename FP>
static int RunS85Suite(std::ifstream& pf, const std::vector<unsigned>& thread_list,
                       unsigned ncases, unsigned blocks, unsigned warmups,
                       unsigned target_ms, const std::string& data_root,
                       const std::string& action, const std::string& boot) {
  constexpr bool is_fp64 = (sizeof(FP) == 8);
  constexpr double tol = is_fp64 ? 1e-12 : 3e-5;
  constexpr unsigned max_modes = is_fp64 ? kNumModesFP64 : kNumModesFP32;
  const char** mode_names = is_fp64 ? ModeNamesFP64 : ModeNamesFP32;
  const unsigned vlen_bytes = S84VlenBytes();
  const unsigned lanes = vlen_bytes / sizeof(FP);
  const char* prec_tag = is_fp64 ? "fp64" : "fp32";
  const uint64_t target_slot_ns = uint64_t(target_ms) * 1000000ULL;

  PerfCounters perf;
  unsigned total_admissions = 0, total_obs = 0;
  std::string tok;

  for (unsigned ci = 0; ci < ncases; ++ci) {
    std::string cid, qsim_rel, prog_rel, gate_rel;
    unsigned n = 0, fusion = 0, npairs = 0;
    pf >> tok >> cid >> n >> fusion >> qsim_rel >> prog_rel >> gate_rel >> npairs;
    Require(tok == "CASE" && n >= 8 && n <= 24 && npairs > 0, "case header");
    std::vector<PairSpec> pairs;
    std::set<unsigned> used_modes;
    for (unsigned pi = 0; pi < npairs; ++pi) {
      PairSpec ps;
      pf >> tok >> ps.id >> ps.left >> ps.right;
      Require(tok == "PAIR" && ps.id == pi && ps.left < max_modes && ps.right < max_modes, "pair spec");
      pairs.push_back(ps);
      used_modes.insert(ps.left);
      used_modes.insert(ps.right);
    }

    qsim::Circuit<qsim::GateQSim<FP>> circuit;
    auto prog = LoadS85Case<FP>(n, fusion, data_root, qsim_rel, prog_rel, gate_rel, circuit);

    const size_t amplitudes = size_t{1} << n;
    const size_t count = 2 * amplitudes;

    using RefSim = qsim::SimulatorBasic<qsim::SequentialFor, FP>;
    RefSim ref_sim(1);
    typename RefSim::StateSpace ref_ss(1);
    auto ref = ref_ss.Create(n);
    InitStateParallel<FP>(1, ref.get(), amplitudes, prog.is_probe);
    if (!prog.is_probe) {
      for (const auto& g : circuit.gates) qsim::ApplyGate(ref_sim, g, ref);
    } else {
      for (const auto& o : prog.ops) ref_sim.ApplyGate(o.q, o.matrix.data(), ref);
    }

    std::vector<FP> initial_buf;
    std::vector<FP> normal_buf;
    if constexpr (!is_fp64) {
      initial_buf.assign(count, FP(0));
      normal_buf.assign(count, FP(0));
      InitStateParallel<FP>(1, initial_buf.data(), amplitudes, prog.is_probe);
    }

    size_t alloc_bytes = ((count + 2048) * sizeof(FP) + 4095) / 4096 * 4096;
    FP* raw = static_cast<FP*>(std::aligned_alloc(4096, alloc_bytes));
    if (!raw) throw std::bad_alloc();
    const FP canary = FP(12345.25);
    std::fill(raw, raw + 1024, canary);
    std::fill(raw + count + 1024, raw + count + 2048, canary);
    FP* data = raw + 1024;

    for (unsigned threads : thread_list) {
      PinOpenMPThreads(threads);
      SimSegQ32 sim32(threads);
      float* dummy32 = is_fp64 ? nullptr : reinterpret_cast<float*>(data);
      auto state32 = SimSegQ32::StateSpace::Create(dummy32, n);

      auto is_packed = [&](unsigned m) {
        if constexpr (is_fp64) return false;
        else return IsPacked32(m);
      };

      auto reset_state = [&](unsigned m) {
        if constexpr (!is_fp64) {
          if (IsPacked32(m)) {
            Pack256(threads, reinterpret_cast<float*>(data), reinterpret_cast<const float*>(initial_buf.data()), amplitudes);
            return;
          }
        }
        InitStateParallel<FP>(threads, data, amplitudes, prog.is_probe);
      };

      auto run_one = [&](unsigned m) {
        if constexpr (is_fp64) {
          ExecuteProgramFP64(threads, m, n, prog, reinterpret_cast<double*>(data), lanes);
        } else {
          ExecuteProgramFP32(threads, m, n, prog, sim32, state32, reinterpret_cast<float*>(data), lanes);
        }
      };

      auto check_state = [&](unsigned m) {
        const FP* cmp = data;
        if constexpr (!is_fp64) {
          if (IsPacked32(m)) {
            Unpack256(threads, reinterpret_cast<float*>(normal_buf.data()), reinterpret_cast<const float*>(data), amplitudes);
            cmp = normal_buf.data();
          }
        }
        double worst = 0.0;
        bool good = true;
        const FP* rptr = ref.get();
        for (size_t i = 0; i < count; ++i) {
          double e = std::abs(double(cmp[i]) - double(rptr[i]));
          good = good && std::isfinite(e) && e <= tol;
          if (e > worst) worst = e;
        }
        for (size_t i = 0; i < 1024; ++i) {
          good = good && raw[i] == canary && raw[count + 1024 + i] == canary;
        }
        return std::make_pair(good, worst);
      };

      for (unsigned m : used_modes) {
        reset_state(m);
        run_one(m);
        auto res = check_state(m);
        printf("{\"schema\":\"s85-admission\",\"prec\":\"%s\",\"vlen_bits\":%u,\"threads\":%u,\"id\":\"%s\",\"n\":%u,\"mode\":\"%s\",\"correct\":%s,\"error\":%.17g}\n",
               prec_tag, vlen_bytes * 8, threads, cid.c_str(), n, mode_names[m],
               res.first ? "true" : "false", res.second);
        fflush(stdout);
        ++total_admissions;
        if (!res.first) {
          std::free(raw);
          return 3;
        }
      }

      if (action == "measure") {
        for (unsigned m : used_modes) {
          for (unsigned w = 0; w < warmups; ++w) {
            reset_state(m);
            run_one(m);
            Require(check_state(m).first, "warmup check");
          }
        }

        // Deterministic inner repetition calibration so each ABBA slot runs >= target_ms (eliminating sub-ms OS tick noise!)
        unsigned reps = 1;
        if (target_slot_ns > 0) {
          reset_state(4);
          uint64_t t0 = Tick();
          run_one(4);
          uint64_t single_ns = std::max<uint64_t>(1, Tick() - t0);
          if (single_ns < target_slot_ns) {
            uint64_t needed = (target_slot_ns + single_ns - 1) / single_ns;
            reps = unsigned(std::min<uint64_t>(128, std::max<uint64_t>(1, needed)));
          }
        }

        for (unsigned b = 0; b < blocks; ++b) {
          for (const auto& ps : pairs) {
            for (unsigned pos = 0; pos < 4; ++pos) {
              unsigned m = (pos == 0 || pos == 3) ? ps.left : ps.right;
              uint64_t exec_sum = 0, pack_sum = 0, unpack_sum = 0;
              uint64_t cyc_sum = 0, ins_sum = 0;

              for (unsigned r = 0; r < reps; ++r) {
                if (!is_packed(m)) {
                  InitStateParallel<FP>(threads, data, amplitudes, prog.is_probe);
                }
                uint64_t t_a = Tick();
                if constexpr (!is_fp64) {
                  if (IsPacked32(m)) {
                    Pack256(threads, reinterpret_cast<float*>(data), reinterpret_cast<const float*>(initial_buf.data()), amplitudes);
                  }
                }
                uint64_t t_b = Tick();
                perf.Start();
                run_one(m);
                uint64_t rc = 0, ri = 0;
                perf.Stop(rc, ri);
                uint64_t t_c = Tick();
                if constexpr (!is_fp64) {
                  if (IsPacked32(m)) {
                    Unpack256(threads, reinterpret_cast<float*>(normal_buf.data()), reinterpret_cast<const float*>(data), amplitudes);
                  }
                }
                uint64_t t_d = Tick();

                exec_sum += (t_c - t_b);
                if (is_packed(m)) {
                  pack_sum += (t_b - t_a);
                  unpack_sum += (t_d - t_c);
                }
                cyc_sum += rc;
                ins_sum += ri;
              }

              // Check numerical accuracy on the final state (note: for packed modes normal_buf is already unpacked!)
              const FP* cmp = data;
              if constexpr (!is_fp64) {
                if (IsPacked32(m)) cmp = normal_buf.data();
              }
              double worst = 0.0;
              bool good = true;
              const FP* rptr = ref.get();
              for (size_t i = 0; i < count; ++i) {
                double e = std::abs(double(cmp[i]) - double(rptr[i]));
                good = good && std::isfinite(e) && e <= tol;
                if (e > worst) worst = e;
              }
              for (size_t i = 0; i < 1024; ++i) {
                good = good && raw[i] == canary && raw[count + 1024 + i] == canary;
              }

              double exec_ns = double(exec_sum) / reps;
              double conv_ns = double(exec_sum + pack_sum + unpack_sum) / reps;
              printf("{\"schema\":\"s85-obs\",\"prec\":\"%s\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"threads\":%u,\"reps\":%u,\"id\":\"%s\",\"n\":%u,\"pair\":%u,\"left\":\"%s\",\"right\":\"%s\",\"mode\":\"%s\",\"block\":%u,\"position\":%u,\"execute_ns\":%.3f,\"with_conversion_ns\":%.3f,\"slot_exec_ns\":%llu,\"cycles\":%.1f,\"instret\":%.1f,\"correct\":%s,\"error\":%.17g}\n",
                     prec_tag, boot.c_str(), vlen_bytes * 8, threads, reps, cid.c_str(), n,
                     ps.id, mode_names[ps.left], mode_names[ps.right], mode_names[m],
                     b, pos, exec_ns, conv_ns, (unsigned long long)exec_sum,
                     double(cyc_sum) / reps, double(ins_sum) / reps,
                     good ? "true" : "false", worst);
              fflush(stdout);
              ++total_obs;
              if (!good) {
                std::free(raw);
                return 3;
              }
            }
          }
        }
      }
    }
    std::free(raw);
  }

  printf("{\"schema\":\"s85-summary\",\"prec\":\"%s\",\"vlen_bits\":%u,\"cases\":%u,\"admissions\":%u,\"observations\":%u,\"correct\":true}\n",
         prec_tag, vlen_bytes * 8, ncases, total_admissions, total_obs);
  fflush(stdout);
  return 0;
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
    Require(ncases > 0 && blocks > 0, "plan header");
    auto thread_list = ParseThreadList(threads_tok);

    if (action == "measure" && magic == "S85PLAN_FP32") {
      RunRooflineBenchmark(boot);
    }

    if (magic == "S85PLAN_FP32") {
      return RunS85Suite<float>(pf, thread_list, ncases, blocks, warmups, target_ms, data_root, action, boot);
    } else if (magic == "S85PLAN_FP64") {
      return RunS85Suite<double>(pf, thread_list, ncases, blocks, warmups, target_ms, data_root, action, boot);
    } else {
      throw std::runtime_error("unknown plan magic: " + magic);
    }
  } catch (const std::exception& e) {
    fprintf(stderr, "ERROR: %s\n", e.what());
    return 2;
  }
}
