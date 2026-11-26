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
#include "../../../src/candidates.h"
#include "s84_kernels.h"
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
    if (fd_cyc >= 0) {
      ioctl(fd_cyc, PERF_EVENT_IOC_RESET, 0);
      ioctl(fd_cyc, PERF_EVENT_IOC_ENABLE, 0);
    }
    if (fd_ins >= 0) {
      ioctl(fd_ins, PERF_EVENT_IOC_RESET, 0);
      ioctl(fd_ins, PERF_EVENT_IOC_ENABLE, 0);
    }
  }

  void Stop(uint64_t& cyc, uint64_t& ins) {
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
#else
  uint64_t c0 = 0;
  uint64_t i0 = 0;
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

template <typename FP>
static void InitStateParallel(unsigned threads, FP* dst, size_t amplitudes) {
  For(threads).RunRanges(2 * amplitudes, [&](unsigned, unsigned, uint64_t b, uint64_t e) {
    if (b < e) std::memset(dst + b, 0, (e - b) * sizeof(FP));
  });
  dst[0] = FP(1);
}

template <typename FP>
struct PreparedOp {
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
  std::vector<PreparedOp<FP>> ops;
  unsigned h4_total = 0;
  unsigned h4_wide = 0;
  unsigned h4_fallback = 0;
  unsigned h3_disc = 0;
  uint64_t fuse_ns = 0;
};

template <typename FP>
static void FinalizeOp(PreparedProgram<FP>& prog, PreparedOp<FP>& op) {
  op.exact_cls = S84ClassifyExact<FP>(op.q, op.matrix);
  uint8_t perm[8] = {};
  op.univ_id = S84PrepareUniv3Q<FP>(op.q, op.matrix, perm, op.perm_matrix);
  if (op.univ_id >= 0) {
    for (unsigned u = 0; u < 8; ++u) op.perm_offsets[u] = 2 * r1::Offset(perm[u], op.q);
    if (op.q.size() == 3) ++prog.h3_disc;
  }
  if (op.q.size() == 4) {
    ++prog.h4_total;
    if (op.exact_cls >= 0) ++prog.h4_wide;
    else ++prog.h4_fallback;
  }
}

// ======================= CoRVQ-Fuser: Component-Preserving Gate Fusion =======================
// Runs greedy multi-qubit fusion at F = 4, keeps any 4-qubit fused gate that satisfies
// wide component admissibility (S84ClassifyExact >= 0, i.e., disconnected with LMUL >= 2
// fitting within the 32 architectural RVV registers: (2*max_k + 3)*2 <= 32), and re-fuses
// the ordered causal sub-DAG fg.gates at F = 3 whenever a 4-qubit cluster would otherwise
// trigger connected 16x16 fallback.
template <typename FP>
static PreparedProgram<FP> BuildFusedProgram(unsigned n,
                                             const std::vector<qsim::GateQSim<FP>>& gates,
                                             unsigned max_fused,
                                             bool comp_preserving,
                                             unsigned& out_split_clusters) {
  using Gate = qsim::GateQSim<FP>;
  using Fuser = qsim::MultiQubitGateFuser<qsim::IO, Gate>;
  PreparedProgram<FP> prog;
  prog.n = n;
  out_split_clusters = 0;

  uint64_t t0 = Tick();
  typename Fuser::Parameter pm;
  pm.max_fused_size = max_fused;
  auto fused = Fuser::FuseGates(pm, n, gates, true);

  if (!comp_preserving) {
    for (const auto& fg : fused) {
      if (fg.qubits.empty()) continue;
      PreparedOp<FP> op;
      op.q = fg.qubits;
      op.matrix.assign(fg.matrix.begin(), fg.matrix.end());
      FinalizeOp(prog, op);
      prog.ops.push_back(std::move(op));
    }
    prog.fuse_ns = Tick() - t0;
    return prog;
  }

  typename Fuser::Parameter p3;
  p3.max_fused_size = 3;
  std::vector<Gate> sub_gates;
  for (const auto& fg : fused) {
    if (fg.qubits.empty()) continue;
    if (fg.qubits.size() == 4) {
      PreparedOp<FP> cand;
      cand.q = fg.qubits;
      cand.matrix.assign(fg.matrix.begin(), fg.matrix.end());
      cand.exact_cls = S84ClassifyExact<FP>(cand.q, cand.matrix);
      if (cand.exact_cls >= 0) {
        ++prog.h4_total;
        ++prog.h4_wide;
        prog.ops.push_back(std::move(cand));
        continue;
      }
      ++out_split_clusters;
      sub_gates.clear();
      sub_gates.reserve(fg.gates.size());
      for (size_t gi = 0; gi < fg.gates.size(); ++gi) {
        Gate g = *fg.gates[gi];
        g.time = unsigned(gi);
        sub_gates.push_back(std::move(g));
      }
      auto sub3 = Fuser::FuseGates(p3, n, sub_gates, true);
      for (const auto& sfg : sub3) {
        if (sfg.qubits.empty()) continue;
        PreparedOp<FP> sop;
        sop.q = sfg.qubits;
        sop.matrix.assign(sfg.matrix.begin(), sfg.matrix.end());
        FinalizeOp(prog, sop);
        prog.ops.push_back(std::move(sop));
      }
    } else {
      PreparedOp<FP> op;
      op.q = fg.qubits;
      op.matrix.assign(fg.matrix.begin(), fg.matrix.end());
      FinalizeOp(prog, op);
      prog.ops.push_back(std::move(op));
    }
  }
  prog.fuse_ns = Tick() - t0;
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

static const char* ModeNames[] = {
    "corvq_f3",          // 0
    "corvq_f3_sham",     // 1
    "corvq_f4_blind",    // 2
    "corvq_f4_fuser",    // 3
};
static constexpr unsigned kNumModes = 4;

// ======================= FP32 Execution =======================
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

__attribute__((noinline)) static void ExecuteSpanSafeFP32(
    unsigned threads, unsigned n, const PreparedProgram<float>& p,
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
    } else if (o.univ_id >= 0) {
      bool u = false;
      unsigned sl = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84UnivCertLmul(o.univ_id), u);
      if (u) ApplyUnivUnit32(loop, n, o, data, sl, lanes);
      else ApplyUnivIdx32(loop, n, o, data, sl, lanes);
    } else {
      sim.ApplyGate(o.q, o.matrix.data(), state);
    }
  }
}

// ======================= FP64 Execution =======================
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

__attribute__((noinline)) static void ExecuteSpanSafeFP64(
    unsigned threads, unsigned n, const PreparedProgram<double>& p,
    double* data, unsigned lanes) {
  For loop(threads);
  for (const auto& o : p.ops) {
    const unsigned minq = o.q[0];
    const uint64_t groups = uint64_t{1} << (n - o.q.size());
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
  }
}

struct PairSpec {
  unsigned id, left, right;
};

template <typename FP>
static int RunS86Suite(std::ifstream& pf, const std::vector<unsigned>& thread_list,
                       unsigned ncases, unsigned blocks, unsigned warmups,
                       unsigned target_ms, const std::string& data_root,
                       const std::string& action, const std::string& boot) {
  constexpr bool is_fp64 = (sizeof(FP) == 8);
  constexpr double tol = is_fp64 ? 1e-12 : 3e-5;
  const unsigned vlen_bytes = S84VlenBytes();
  const unsigned lanes = vlen_bytes / sizeof(FP);
  const char* prec_tag = is_fp64 ? "fp64" : "fp32";
  const uint64_t target_slot_ns = uint64_t(target_ms) * 1000000ULL;

  PerfCounters perf;
  unsigned total_admissions = 0, total_obs = 0;
  std::string tok;

  for (unsigned ci = 0; ci < ncases; ++ci) {
    std::string cid, qsim_rel;
    unsigned n = 0, npairs = 0;
    pf >> tok >> cid >> n >> qsim_rel >> npairs;
    Require(tok == "CASE" && n >= 8 && n <= 24 && npairs > 0, "case header");
    std::vector<PairSpec> pairs;
    std::set<unsigned> used_modes;
    for (unsigned pi = 0; pi < npairs; ++pi) {
      PairSpec ps;
      pf >> tok >> ps.id >> ps.left >> ps.right;
      Require(tok == "PAIR" && ps.id == pi && ps.left < kNumModes && ps.right < kNumModes, "pair spec");
      pairs.push_back(ps);
      used_modes.insert(ps.left);
      used_modes.insert(ps.right);
    }

    qsim::Circuit<qsim::GateQSim<FP>> circuit;
    Require(qsim::CircuitQsimParser<qsim::IOFile>::FromFile(
                std::numeric_limits<unsigned>::max(), data_root + "/" + qsim_rel, circuit) &&
                circuit.num_qubits == n,
            "qsim parse");

    unsigned dummy_split = 0, fuser_split = 0;
    auto prog_f3 = BuildFusedProgram<FP>(n, circuit.gates, 3, false, dummy_split);
    auto prog_f4_blind = BuildFusedProgram<FP>(n, circuit.gates, 4, false, dummy_split);
    auto prog_f4_fuser = BuildFusedProgram<FP>(n, circuit.gates, 4, true, fuser_split);

    printf("{\"schema\":\"s86-case-meta\",\"prec\":\"%s\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"id\":\"%s\",\"n\":%u,\"raw_gates\":%zu,\"f3_ops\":%zu,\"f4_blind_ops\":%zu,\"f4_blind_h4_total\":%u,\"f4_blind_h4_wide\":%u,\"f4_blind_h4_fallback\":%u,\"f4_fuser_ops\":%zu,\"f4_fuser_h4_wide\":%u,\"f4_fuser_h4_split\":%u,\"f4_fuser_h4_fallback\":%u,\"f3_fuse_ns\":%llu,\"f4_blind_fuse_ns\":%llu,\"f4_fuser_fuse_ns\":%llu}\n",
           prec_tag, boot.c_str(), vlen_bytes * 8, cid.c_str(), n, circuit.gates.size(),
           prog_f3.ops.size(), prog_f4_blind.ops.size(), prog_f4_blind.h4_total,
           prog_f4_blind.h4_wide, prog_f4_blind.h4_fallback, prog_f4_fuser.ops.size(),
           prog_f4_fuser.h4_wide, fuser_split, prog_f4_fuser.h4_fallback,
           (unsigned long long)prog_f3.fuse_ns, (unsigned long long)prog_f4_blind.fuse_ns,
           (unsigned long long)prog_f4_fuser.fuse_ns);
    fflush(stdout);

    const size_t amplitudes = size_t{1} << n;
    const size_t count = 2 * amplitudes;

    using RefSim = qsim::SimulatorBasic<qsim::SequentialFor, FP>;
    RefSim ref_sim(1);
    typename RefSim::StateSpace ref_ss(1);
    auto ref = ref_ss.Create(n);
    InitStateParallel<FP>(1, ref.get(), amplitudes);
    for (const auto& g : circuit.gates) qsim::ApplyGate(ref_sim, g, ref);

    size_t alloc_bytes = ((count + 2048) * sizeof(FP) + 4095) / 4096 * 4096;
    FP* raw = static_cast<FP*>(std::aligned_alloc(4096, alloc_bytes));
    if (!raw) throw std::bad_alloc();
    const FP canary = FP(12345.25);
    std::fill(raw, raw + 1024, canary);
    std::fill(raw + count + 1024, raw + count + 2048, canary);
    FP* data = raw + 1024;

    const auto& prog_for_mode = [&](unsigned m) -> const PreparedProgram<FP>& {
      if (m == 0 || m == 1) return prog_f3;
      if (m == 2) return prog_f4_blind;
      return prog_f4_fuser;
    };

    for (unsigned threads : thread_list) {
      PinOpenMPThreads(threads);
      SimSegQ32 sim32(threads);
      float* dummy32 = is_fp64 ? nullptr : reinterpret_cast<float*>(data);
      auto state32 = SimSegQ32::StateSpace::Create(dummy32, n);

      auto run_one = [&](unsigned m) {
        const auto& pr = prog_for_mode(m);
        if constexpr (is_fp64) {
          ExecuteSpanSafeFP64(threads, n, pr, reinterpret_cast<double*>(data), lanes);
        } else {
          ExecuteSpanSafeFP32(threads, n, pr, sim32, state32, reinterpret_cast<float*>(data), lanes);
        }
      };

      auto check_state = [&]() {
        double worst = 0.0;
        bool good = true;
        const FP* rptr = ref.get();
        for (size_t i = 0; i < count; ++i) {
          double e = std::abs(double(data[i]) - double(rptr[i]));
          good = good && std::isfinite(e) && e <= tol;
          if (e > worst) worst = e;
        }
        for (size_t i = 0; i < 1024; ++i) {
          good = good && raw[i] == canary && raw[count + 1024 + i] == canary;
        }
        return std::make_pair(good, worst);
      };

      for (unsigned m : used_modes) {
        InitStateParallel<FP>(threads, data, amplitudes);
        run_one(m);
        auto res = check_state();
        printf("{\"schema\":\"s86-admission\",\"prec\":\"%s\",\"vlen_bits\":%u,\"threads\":%u,\"id\":\"%s\",\"n\":%u,\"mode\":\"%s\",\"correct\":%s,\"error\":%.17g}\n",
               prec_tag, vlen_bytes * 8, threads, cid.c_str(), n, ModeNames[m],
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
            InitStateParallel<FP>(threads, data, amplitudes);
            run_one(m);
            Require(check_state().first, "warmup check");
          }
        }

        // Calibrate inner reps ONCE per (circuit, threads):
        // - fast_reps for pairs without blind F=4 (pairs (0,1) and (0,3)) so sub-ms circuits run >= target_ms
        // - blind_reps for pairs involving blind F=4 (pair (2,3)) capped so slow 16x16 fallback slots stay <= 150 ms
        unsigned fast_reps = 1, blind_reps = 1;
        if (target_slot_ns > 0) {
          InitStateParallel<FP>(threads, data, amplitudes);
          uint64_t t0 = Tick();
          run_one(3);
          uint64_t fast_ns = std::max<uint64_t>(1, Tick() - t0);

          InitStateParallel<FP>(threads, data, amplitudes);
          uint64_t t1 = Tick();
          run_one(2);
          uint64_t blind_ns = std::max<uint64_t>(1, Tick() - t1);

          if (fast_ns < target_slot_ns) {
            uint64_t needed = (target_slot_ns + fast_ns - 1) / fast_ns;
            fast_reps = unsigned(std::min<uint64_t>(64, std::max<uint64_t>(1, needed)));
            uint64_t cap_by_blind = std::max<uint64_t>(1, 150000000ULL / blind_ns);
            blind_reps = unsigned(std::min<uint64_t>(fast_reps, cap_by_blind));
          }
        }

        for (unsigned b = 0; b < blocks; ++b) {
          for (const auto& ps : pairs) {
            unsigned pair_reps = (ps.left == 2 || ps.right == 2) ? blind_reps : fast_reps;
            for (unsigned pos = 0; pos < 4; ++pos) {
              unsigned m = (pos == 0 || pos == 3) ? ps.left : ps.right;
              uint64_t exec_sum = 0, cyc_sum = 0, ins_sum = 0;
              for (unsigned r = 0; r < pair_reps; ++r) {
                InitStateParallel<FP>(threads, data, amplitudes);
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
              auto res = check_state();
              printf("{\"schema\":\"s86-obs\",\"prec\":\"%s\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"threads\":%u,\"reps\":%u,\"id\":\"%s\",\"n\":%u,\"pair\":%u,\"left\":\"%s\",\"right\":\"%s\",\"mode\":\"%s\",\"block\":%u,\"position\":%u,\"execute_ns\":%.3f,\"cycles\":%.1f,\"instret\":%.1f,\"correct\":%s,\"error\":%.17g}\n",
                     prec_tag, boot.c_str(), vlen_bytes * 8, threads, pair_reps, cid.c_str(), n,
                     ps.id, ModeNames[ps.left], ModeNames[ps.right], ModeNames[m],
                     b, pos, double(exec_sum) / pair_reps,
                     double(cyc_sum) / pair_reps, double(ins_sum) / pair_reps,
                     res.first ? "true" : "false", res.second);
              fflush(stdout);
              ++total_obs;
              if (!res.first) {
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

  printf("{\"schema\":\"s86-summary\",\"prec\":\"%s\",\"vlen_bits\":%u,\"cases\":%u,\"admissions\":%u,\"observations\":%u,\"correct\":true}\n",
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

    if (magic == "S86PLAN_FP32") {
      return RunS86Suite<float>(pf, thread_list, ncases, blocks, warmups, target_ms, data_root, action, boot);
    } else if (magic == "S86PLAN_FP64") {
      return RunS86Suite<double>(pf, thread_list, ncases, blocks, warmups, target_ms, data_root, action, boot);
    } else {
      throw std::runtime_error("unknown plan magic: " + magic);
    }
  } catch (const std::exception& e) {
    fprintf(stderr, "ERROR: %s\n", e.what());
    return 2;
  }
}
