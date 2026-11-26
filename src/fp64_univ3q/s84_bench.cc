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
#include <stdexcept>
#include <string>
#include <vector>

#include "seqfor.h"
#include "r16_for.h"
#include "../../../src/candidates.h"
#include "s84_kernels.h"
#include "qsim_baselines.h"
#include "circuit_qsim_parser.h"
#include "fuser_mqubit.h"
#include "gate_appl.h"
#include "gates_qsim.h"
#include "io_file.h"
#include "r10_binding.h"
#include "simulator_basic.h"

using For = R16For;
using SimSegQ32 = r11::Simulator<For, 20>;

static bool g_enable_hw_counters = true;

static inline uint64_t Tick() {
  return std::chrono::duration_cast<std::chrono::nanoseconds>(
             std::chrono::steady_clock::now().time_since_epoch())
      .count();
}

static inline void ReadCounters(uint64_t& cyc, uint64_t& ins) {
  if (!g_enable_hw_counters) {
    cyc = 0;
    ins = 0;
    return;
  }
  asm volatile("rdcycle %0\n\trdinstret %1" : "=r"(cyc), "=r"(ins) :: "memory");
}

static void Require(bool value, const char* why) {
  if (!value) throw std::runtime_error(why);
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

template <typename FP>
static void InitState(FP* dst, size_t amplitudes, bool is_probe) {
  if (!is_probe) {
    std::memset(dst, 0, 2 * amplitudes * sizeof(FP));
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
  bool is_probe = false;
  std::vector<PreparedOp<FP>> ops;
  std::vector<PreparedOp<FP>> raw_ops;
  unsigned h3_disc_ops = 0;
  unsigned exact_hits = 0;
  unsigned univ_hits = 0;
  unsigned univ_rescued = 0;
  uint64_t prep_classify_ns = 0;
};

template <typename FP>
static void FinalizeOpClassification(PreparedProgram<FP>& prog, PreparedOp<FP>& op) {
  uint64_t t0 = Tick();
  op.exact_cls = S84ClassifyExact<FP>(op.q, op.matrix);
  uint8_t perm[8] = {};
  op.univ_id = S84PrepareUniv3Q<FP>(op.q, op.matrix, perm, op.perm_matrix);
  if (op.univ_id >= 0) {
    for (unsigned u = 0; u < 8; ++u) {
      op.perm_offsets[u] = 2 * r1::Offset(perm[u], op.q);
    }
  }
  uint64_t t1 = Tick();
  prog.prep_classify_ns += (t1 - t0);
  if (op.q.size() == 3 && op.univ_id >= 0) {
    ++prog.h3_disc_ops;
    ++prog.univ_hits;
    if (op.exact_cls < 0) ++prog.univ_rescued;
  }
  if (op.exact_cls >= 0) ++prog.exact_hits;
}

template <typename FP>
static PreparedProgram<FP> LoadCaseProgram(unsigned n, unsigned fusion,
                                           const std::string& data_root,
                                           const std::string& qsim_rel,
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
    for (const auto& g : out_circuit.gates) {
      Require(g.controlled_by.empty(), "unexpected explicit control gate");
      if (g.qubits.empty()) continue;
      PreparedOp<FP> rop;
      rop.q = g.qubits;
      rop.matrix.assign(g.matrix.begin(), g.matrix.end());
      prog.raw_ops.push_back(std::move(rop));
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
      FinalizeOpClassification(prog, op);
      prog.ops.push_back(std::move(op));
    }
  } else {
    prog.is_probe = true;
    std::ifstream gf(data_root + "/" + gate_rel);
    std::string magic;
    unsigned gn = 0, gf3 = 0, gh = 0;
    gf >> magic >> gn >> gf3 >> gh;
    Require(magic == "S84GATEv1" && gn == n && gh == 3, "gate probe header");
    PreparedOp<FP> op;
    op.q.resize(gh);
    for (unsigned j = 0; j < gh; ++j) gf >> op.q[j];
    op.matrix.resize(2u << (2 * gh));
    for (size_t j = 0; j < op.matrix.size(); ++j) {
      double dv = 0.0;
      gf >> dv;
      op.matrix[j] = FP(dv);
    }
    Require(bool(gf), "gate probe body");
    FinalizeOpClassification(prog, op);
    prog.raw_ops.push_back(op);
    prog.ops.push_back(std::move(op));
  }
  return prog;
}

// ======================= Dynamic RVV Instruction / VLoop Telemetry =======================
struct VLoopStats {
  uint64_t indexed_vloops = 0;
  uint64_t unit_vloops = 0;
};

static inline uint64_t CeilDiv(uint64_t a, uint64_t b) { return (a + b - 1) / b; }

// ======================= FP32 Execution Engine =======================
static const char* ModeNamesFP32[] = {
    "segq",                 // 0
    "component_m1",         // 1
    "corvq_137_only",       // 2
    "corvq_univ",           // 3
    "corvq_span_safe",      // 4
    "corvq_span_safe_sham", // 5
    "qsim_basic_f3",        // 6
    "qsim_basic_f1",        // 7
};
static constexpr unsigned kNumModesFP32 = 8;

static void ApplyExactIdx32(const For& loop, unsigned n, const PreparedOp<float>& o,
                            float* s, unsigned slot, unsigned lanes, VLoopStats* st) {
  const uint64_t groups = uint64_t{1} << (n - o.q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
  for (unsigned c = 0; c < (1u << o.q.size()); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  auto fn = S84GetExact32(o.exact_cls, slot);
  unsigned lm = (slot == 0) ? 1u : S84ExactCertLmul(o.exact_cls);
  if (st) st->indexed_vloops += (groups / batch) * CeilDiv(batch, uint64_t(lanes) * lm);
  loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[16];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned c = 0; c < (1u << o.q.size()); ++c) ptr[c] = base + offset[c];
    fn(ptr, batch, o.matrix.data(), index, 1, 0);
  });
}

static void ApplyExactUnit32(const For& loop, unsigned n, const PreparedOp<float>& o,
                             float* s, unsigned slot, unsigned lanes, VLoopStats* st) {
  const uint64_t groups = uint64_t{1} << (n - o.q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
  for (unsigned c = 0; c < (1u << o.q.size()); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  auto fn = S84GetExact32(o.exact_cls, slot);
  unsigned lm = (slot == 4) ? 4u : (slot == 3 ? 2u : 1u);
  if (st) st->unit_vloops += (groups / batch) * n_spans * CeilDiv(span_len, uint64_t(lanes) * lm);
  loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[16];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned c = 0; c < (1u << o.q.size()); ++c) ptr[c] = base + offset[c];
    fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
  });
}

static void ApplyUnivIdx32(const For& loop, unsigned n, const PreparedOp<float>& o,
                           float* s, unsigned slot, unsigned lanes, VLoopStats* st) {
  const uint64_t groups = uint64_t{1} << (n - 3);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
  auto fn = S84GetUniv32(o.univ_id, slot);
  unsigned lm = (slot == 0) ? 1u : S84UnivCertLmul(o.univ_id);
  if (st) st->indexed_vloops += (groups / batch) * CeilDiv(batch, uint64_t(lanes) * lm);
  loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[8];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < 8; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, batch, o.perm_matrix.data(), index, 1, 0);
  });
}

static void ApplyUnivUnit32(const For& loop, unsigned n, const PreparedOp<float>& o,
                            float* s, unsigned slot, unsigned lanes, VLoopStats* st) {
  const uint64_t groups = uint64_t{1} << (n - 3);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
  auto fn = S84GetUniv32(o.univ_id, slot);
  unsigned lm = (slot == 4) ? 4u : (slot == 3 ? 2u : 1u);
  if (st) st->unit_vloops += (groups / batch) * n_spans * CeilDiv(span_len, uint64_t(lanes) * lm);
  loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    float* ptr[8];
    float* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < 8; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, span_len, o.perm_matrix.data(), span_offs, n_spans, 0);
  });
}

static void ApplyDense32(const For& loop, unsigned n, const PreparedOp<float>& o,
                         float* s, unsigned lanes, VLoopStats* st) {
  const unsigned h = unsigned(o.q.size());
  if (h < 1 || h > 3) {
    s84_qsim_basic_f32_gate(n, &o.q, o.matrix.data(), s);
    return;
  }
  const uint64_t groups = uint64_t{1} << (n - h);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  uint64_t offset[8];
  for (unsigned c = 0; c < (1u << h); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  unsigned lm = (h == 1) ? 4u : (h == 2 ? 2u : 1u);
  if (span_len >= lanes) {
    const uint64_t n_spans = batch / span_len;
    uint32_t span_offs[256];
    for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
    S84Kernel32 fn = (h == 1) ? s84_dense32_h1_u : (h == 2 ? s84_dense32_h2_u : s84_dense32_h3_u);
    if (st) st->unit_vloops += (groups / batch) * n_spans * CeilDiv(span_len, uint64_t(lanes) * lm);
    loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
      float* ptr[8];
      float* base = s + 2 * r1::Base(owner * batch, o.q);
      for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
      fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
    });
  } else {
    uint32_t index[256];
    for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
    S84Kernel32 fn = (h == 1) ? s84_dense32_h1_v : (h == 2 ? s84_dense32_h2_v : s84_dense32_h3_v);
    if (st) st->indexed_vloops += (groups / batch) * CeilDiv(batch, uint64_t(lanes) * lm);
    loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
      float* ptr[8];
      float* base = s + 2 * r1::Base(owner * batch, o.q);
      for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
      fn(ptr, batch, o.matrix.data(), index, 1, 0);
    });
  }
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

__attribute__((noinline)) static void ExecuteProgramFP32(
    unsigned mode, unsigned n, const PreparedProgram<float>& p,
    SimSegQ32& sim, SimSegQ32::StateSpace::State& state, float* data,
    unsigned lanes, bool force_vla_fallback, VLoopStats* st = nullptr) {
  if (mode == 6) {
    for (const auto& o : p.ops) {
      s84_qsim_basic_f32_gate(n, &o.q, o.matrix.data(), data);
    }
    return;
  }
  if (mode == 7) {
    for (const auto& ro : p.raw_ops) {
      s84_qsim_basic_f32_gate(n, &ro.q, ro.matrix.data(), data);
    }
    return;
  }
  For loop(1);
  auto fallback_fn = [&](const PreparedOp<float>& o) {
    if (force_vla_fallback || lanes != 4) ApplyDense32(loop, n, o, data, lanes, st);
    else sim.ApplyGate(o.q, o.matrix.data(), state);
  };
  for (const auto& o : p.ops) {
    if (mode == 0) {
      fallback_fn(o);
      continue;
    }
    const unsigned minq = o.q[0];
    const uint64_t groups = uint64_t{1} << (n - o.q.size());

    if (mode == 1) {  // component_m1
      if (o.exact_cls >= 0) {
        ApplyExactIdx32(loop, n, o, data, 0, lanes, st);
      } else if (o.univ_id >= 0) {
        ApplyUnivIdx32(loop, n, o, data, 0, lanes, st);
      } else {
        fallback_fn(o);
      }
    } else if (mode == 2) {  // corvq_137_only (no universal fallback)
      if (o.exact_cls >= 0) {
        bool use_unit = false;
        unsigned slot = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84ExactCertLmul(o.exact_cls), use_unit);
        if (use_unit) ApplyExactUnit32(loop, n, o, data, slot, lanes, st);
        else ApplyExactIdx32(loop, n, o, data, slot, lanes, st);
      } else {
        fallback_fn(o);
      }
    } else if (mode == 3) {  // corvq_univ (ONLY the 21 universal partition kernels!)
      if (o.univ_id >= 0) {
        bool use_unit = false;
        unsigned slot = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84UnivCertLmul(o.univ_id), use_unit);
        if (use_unit) ApplyUnivUnit32(loop, n, o, data, slot, lanes, st);
        else ApplyUnivIdx32(loop, n, o, data, slot, lanes, st);
      } else {
        fallback_fn(o);
      }
    } else if (mode == 4 || mode == 5) {  // corvq_span_safe (137 exact + 21 universal fallback!)
      if (o.exact_cls >= 0) {
        bool use_unit = false;
        unsigned slot = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84ExactCertLmul(o.exact_cls), use_unit);
        if (use_unit) ApplyExactUnit32(loop, n, o, data, slot, lanes, st);
        else ApplyExactIdx32(loop, n, o, data, slot, lanes, st);
      } else if (o.univ_id >= 0) {
        bool use_unit = false;
        unsigned slot = PickSpanSafeSlot(n, 4, lanes, minq, groups, S84UnivCertLmul(o.univ_id), use_unit);
        if (use_unit) ApplyUnivUnit32(loop, n, o, data, slot, lanes, st);
        else ApplyUnivIdx32(loop, n, o, data, slot, lanes, st);
      } else {
        fallback_fn(o);
      }
    } else {
      throw std::runtime_error("unknown fp32 mode");
    }
  }
}

// ======================= FP64 Execution Engine =======================
static const char* ModeNamesFP64[] = {
    "rvv_dense_fp64",            // 0
    "component_m1_fp64",         // 1
    "corvq_idx_fp64",            // 2
    "corvq_univ_fp64",           // 3
    "corvq_span_safe_fp64",      // 4
    "corvq_span_safe_fp64_sham", // 5
    "qsim_basic_f3_fp64",        // 6
};
static constexpr unsigned kNumModesFP64 = 7;

static void ApplyDense64(const For& loop, unsigned n, const PreparedOp<double>& o,
                         double* s, unsigned lanes, VLoopStats* st) {
  const unsigned h = unsigned(o.q.size());
  if (h < 1 || h > 3) {
    s84_qsim_basic_f64_gate(n, &o.q, o.matrix.data(), s);
    return;
  }
  const uint64_t groups = uint64_t{1} << (n - h);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  uint64_t offset[8];
  for (unsigned c = 0; c < (1u << h); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  unsigned lm = (h == 1) ? 4u : (h == 2 ? 2u : 1u);
  if (span_len >= lanes) {
    const uint64_t n_spans = batch / span_len;
    uint32_t span_offs[256];
    for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 16 * r1::Base(j * span_len, o.q);
    S84Kernel64 fn = (h == 1) ? s84_dense64_h1_u : (h == 2 ? s84_dense64_h2_u : s84_dense64_h3_u);
    if (st) st->unit_vloops += (groups / batch) * n_spans * CeilDiv(span_len, uint64_t(lanes) * lm);
    loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
      double* ptr[8];
      double* base = s + 2 * r1::Base(owner * batch, o.q);
      for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
      fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
    });
  } else {
    uint32_t index[256];
    for (unsigned j = 0; j < batch; ++j) index[j] = 16 * r1::Base(j, o.q);
    S84Kernel64 fn = (h == 1) ? s84_dense64_h1_v : (h == 2 ? s84_dense64_h2_v : s84_dense64_h3_v);
    if (st) st->indexed_vloops += (groups / batch) * CeilDiv(batch, uint64_t(lanes) * lm);
    loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
      double* ptr[8];
      double* base = s + 2 * r1::Base(owner * batch, o.q);
      for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
      fn(ptr, batch, o.matrix.data(), index, 1, 0);
    });
  }
}

static void ApplyExactIdx64(const For& loop, unsigned n, const PreparedOp<double>& o,
                            double* s, unsigned slot, unsigned lanes, VLoopStats* st) {
  const uint64_t groups = uint64_t{1} << (n - o.q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < batch; ++j) index[j] = 16 * r1::Base(j, o.q);
  for (unsigned c = 0; c < (1u << o.q.size()); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  auto fn = S84GetExact64(o.exact_cls, slot);
  unsigned lm = (slot == 0) ? 1u : S84ExactCertLmul(o.exact_cls);
  if (st) st->indexed_vloops += (groups / batch) * CeilDiv(batch, uint64_t(lanes) * lm);
  loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    double* ptr[16];
    double* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned c = 0; c < (1u << o.q.size()); ++c) ptr[c] = base + offset[c];
    fn(ptr, batch, o.matrix.data(), index, 1, 0);
  });
}

static void ApplyExactUnit64(const For& loop, unsigned n, const PreparedOp<double>& o,
                             double* s, unsigned slot, unsigned lanes, VLoopStats* st) {
  const uint64_t groups = uint64_t{1} << (n - o.q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 16 * r1::Base(j * span_len, o.q);
  for (unsigned c = 0; c < (1u << o.q.size()); ++c) offset[c] = 2 * r1::Offset(c, o.q);
  auto fn = S84GetExact64(o.exact_cls, slot);
  unsigned lm = (slot == 4) ? 4u : (slot == 3 ? 2u : 1u);
  if (st) st->unit_vloops += (groups / batch) * n_spans * CeilDiv(span_len, uint64_t(lanes) * lm);
  loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    double* ptr[16];
    double* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned c = 0; c < (1u << o.q.size()); ++c) ptr[c] = base + offset[c];
    fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
  });
}

static void ApplyUnivIdx64(const For& loop, unsigned n, const PreparedOp<double>& o,
                           double* s, unsigned slot, unsigned lanes, VLoopStats* st) {
  const uint64_t groups = uint64_t{1} << (n - 3);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  for (unsigned j = 0; j < batch; ++j) index[j] = 16 * r1::Base(j, o.q);
  auto fn = S84GetUniv64(o.univ_id, slot);
  unsigned lm = (slot == 0) ? 1u : S84UnivCertLmul(o.univ_id);
  if (st) st->indexed_vloops += (groups / batch) * CeilDiv(batch, uint64_t(lanes) * lm);
  loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    double* ptr[8];
    double* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < 8; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, batch, o.perm_matrix.data(), index, 1, 0);
  });
}

static void ApplyUnivUnit64(const For& loop, unsigned n, const PreparedOp<double>& o,
                            double* s, unsigned slot, unsigned lanes, VLoopStats* st) {
  const uint64_t groups = uint64_t{1} << (n - 3);
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 16 * r1::Base(j * span_len, o.q);
  auto fn = S84GetUniv64(o.univ_id, slot);
  unsigned lm = (slot == 4) ? 4u : (slot == 3 ? 2u : 1u);
  if (st) st->unit_vloops += (groups / batch) * n_spans * CeilDiv(span_len, uint64_t(lanes) * lm);
  loop.Run(groups / batch, [&](unsigned, unsigned, uint64_t owner) {
    double* ptr[8];
    double* base = s + 2 * r1::Base(owner * batch, o.q);
    for (unsigned u = 0; u < 8; ++u) ptr[u] = base + o.perm_offsets[u];
    fn(ptr, span_len, o.perm_matrix.data(), span_offs, n_spans, 0);
  });
}

__attribute__((noinline)) static void ExecuteProgramFP64(
    unsigned mode, unsigned n, const PreparedProgram<double>& p,
    double* data, unsigned lanes, VLoopStats* st = nullptr) {
  if (mode == 6) {
    for (const auto& o : p.ops) {
      s84_qsim_basic_f64_gate(n, &o.q, o.matrix.data(), data);
    }
    return;
  }
  For loop(1);
  for (const auto& o : p.ops) {
    if (mode == 0) {
      ApplyDense64(loop, n, o, data, lanes, st);
      continue;
    }
    const unsigned minq = o.q[0];
    const uint64_t groups = uint64_t{1} << (n - o.q.size());

    if (mode == 1) {  // component_m1_fp64
      if (o.exact_cls >= 0) ApplyExactIdx64(loop, n, o, data, 0, lanes, st);
      else if (o.univ_id >= 0) ApplyUnivIdx64(loop, n, o, data, 0, lanes, st);
      else ApplyDense64(loop, n, o, data, lanes, st);
    } else if (mode == 2) {  // corvq_idx_fp64
      if (o.exact_cls >= 0) ApplyExactIdx64(loop, n, o, data, 1, lanes, st);
      else if (o.univ_id >= 0) ApplyUnivIdx64(loop, n, o, data, 1, lanes, st);
      else ApplyDense64(loop, n, o, data, lanes, st);
    } else if (mode == 3) {  // corvq_univ_fp64
      if (o.univ_id >= 0) {
        bool use_unit = false;
        unsigned slot = PickSpanSafeSlot(n, 8, lanes, minq, groups, S84UnivCertLmul(o.univ_id), use_unit);
        if (use_unit) ApplyUnivUnit64(loop, n, o, data, slot, lanes, st);
        else ApplyUnivIdx64(loop, n, o, data, slot, lanes, st);
      } else {
        ApplyDense64(loop, n, o, data, lanes, st);
      }
    } else if (mode == 4 || mode == 5) {  // corvq_span_safe_fp64
      if (o.exact_cls >= 0) {
        bool use_unit = false;
        unsigned slot = PickSpanSafeSlot(n, 8, lanes, minq, groups, S84ExactCertLmul(o.exact_cls), use_unit);
        if (use_unit) ApplyExactUnit64(loop, n, o, data, slot, lanes, st);
        else ApplyExactIdx64(loop, n, o, data, slot, lanes, st);
      } else if (o.univ_id >= 0) {
        bool use_unit = false;
        unsigned slot = PickSpanSafeSlot(n, 8, lanes, minq, groups, S84UnivCertLmul(o.univ_id), use_unit);
        if (use_unit) ApplyUnivUnit64(loop, n, o, data, slot, lanes, st);
        else ApplyUnivIdx64(loop, n, o, data, slot, lanes, st);
      } else {
        ApplyDense64(loop, n, o, data, lanes, st);
      }
    } else {
      throw std::runtime_error("unknown fp64 mode");
    }
  }
}

struct PairSpec {
  unsigned id, left, right;
};

template <typename FP>
static int RunSuite(std::ifstream& pf, unsigned ncases, unsigned blocks, unsigned warmups,
                    const std::string& data_root, const std::string& action,
                    const std::string& boot) {
  constexpr bool is_fp64 = (sizeof(FP) == 8);
  constexpr double tol = is_fp64 ? 1e-12 : 3e-5;
  constexpr unsigned max_modes = is_fp64 ? kNumModesFP64 : kNumModesFP32;
  const char** mode_names = is_fp64 ? ModeNamesFP64 : ModeNamesFP32;
  const unsigned vlen_bytes = S84VlenBytes();
  const unsigned lanes = vlen_bytes / sizeof(FP);
  const char* prec_tag = is_fp64 ? "fp64" : "fp32";

  unsigned total_admissions = 0, total_obs = 0;
  std::string tok;

  for (unsigned ci = 0; ci < ncases; ++ci) {
    std::string cid, qsim_rel, gate_rel;
    unsigned n = 0, fusion = 0, npairs = 0;
    pf >> tok >> cid >> n >> fusion >> qsim_rel >> gate_rel >> npairs;
    Require(tok == "CASE" && n >= 8 && n <= 20 && npairs > 0, "case header");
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
    auto prog = LoadCaseProgram<FP>(n, fusion, data_root, qsim_rel, gate_rel, circuit);

    printf("{\"schema\":\"s84-case-meta\",\"prec\":\"%s\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"lanes\":%u,\"id\":\"%s\",\"n\":%u,\"raw_ops\":%zu,\"fused_ops\":%zu,\"h3_disc_ops\":%u,\"exact_hits\":%u,\"univ_hits\":%u,\"univ_rescued\":%u,\"classify_ns\":%llu}\n",
           prec_tag, boot.c_str(), vlen_bytes * 8, lanes, cid.c_str(), n,
           prog.raw_ops.size(), prog.ops.size(), prog.h3_disc_ops,
           prog.exact_hits, prog.univ_hits, prog.univ_rescued,
           (unsigned long long)prog.prep_classify_ns);
    fflush(stdout);

    const size_t amplitudes = size_t{1} << n;
    const size_t count = 2 * amplitudes;

    using RefSim = qsim::SimulatorBasic<qsim::SequentialFor, FP>;
    RefSim ref_sim(1);
    typename RefSim::StateSpace ref_ss(1);
    auto ref = ref_ss.Create(n);
    InitState<FP>(ref.get(), amplitudes, prog.is_probe);
    if (!prog.is_probe) {
      for (const auto& g : circuit.gates) qsim::ApplyGate(ref_sim, g, ref);
    } else {
      for (const auto& o : prog.ops) ref_sim.ApplyGate(o.q, o.matrix.data(), ref);
    }

    size_t alloc_bytes = ((count + 2048) * sizeof(FP) + 4095) / 4096 * 4096;
    FP* raw = static_cast<FP*>(std::aligned_alloc(4096, alloc_bytes));
    if (!raw) throw std::bad_alloc();
    const FP canary = FP(12345.25);
    std::fill(raw, raw + 1024, canary);
    std::fill(raw + count + 1024, raw + count + 2048, canary);
    FP* data = raw + 1024;

    SimSegQ32 sim32(1);
    float* dummy32 = is_fp64 ? nullptr : reinterpret_cast<float*>(data);
    auto state32 = SimSegQ32::StateSpace::Create(dummy32, n);

    const bool force_vla = (boot.find("VLEN") != std::string::npos);
    auto run_one = [&](unsigned m, VLoopStats* st) {
      if constexpr (is_fp64) {
        ExecuteProgramFP64(m, n, prog, reinterpret_cast<double*>(data), lanes, st);
      } else {
        ExecuteProgramFP32(m, n, prog, sim32, state32, reinterpret_cast<float*>(data), lanes, force_vla, st);
      }
    };

    auto check = [&]() {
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
      InitState<FP>(data, amplitudes, prog.is_probe);
      VLoopStats st{};
      uint64_t ac0 = 0, ai0 = 0, ac1 = 0, ai1 = 0;
      ReadCounters(ac0, ai0);
      run_one(m, &st);
      ReadCounters(ac1, ai1);
      auto res = check();
      printf("{\"schema\":\"s84-admission\",\"prec\":\"%s\",\"vlen_bits\":%u,\"id\":\"%s\",\"n\":%u,\"mode\":\"%s\",\"ops\":%zu,\"indexed_vloops\":%llu,\"unit_vloops\":%llu,\"cycles\":%llu,\"instret\":%llu,\"correct\":%s,\"error\":%.17g}\n",
             prec_tag, vlen_bytes * 8, cid.c_str(), n, mode_names[m], prog.ops.size(),
             (unsigned long long)st.indexed_vloops, (unsigned long long)st.unit_vloops,
             (unsigned long long)(ac1 - ac0), (unsigned long long)(ai1 - ai0),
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
          InitState<FP>(data, amplitudes, prog.is_probe);
          run_one(m, nullptr);
          Require(check().first, "warmup check");
        }
      }
      for (unsigned b = 0; b < blocks; ++b) {
        for (const auto& ps : pairs) {
          for (unsigned pos = 0; pos < 4; ++pos) {
            unsigned m = (pos == 0 || pos == 3) ? ps.left : ps.right;
            InitState<FP>(data, amplitudes, prog.is_probe);
            uint64_t c0 = 0, i0 = 0, c1 = 0, i1 = 0;
            auto t_b = Tick();
            ReadCounters(c0, i0);
            run_one(m, nullptr);
            ReadCounters(c1, i1);
            auto t_c = Tick();
            auto res = check();
            uint64_t exec_ns = t_c - t_b;
            printf("{\"schema\":\"s84-obs\",\"prec\":\"%s\",\"boot_id\":\"%s\",\"vlen_bits\":%u,\"id\":\"%s\",\"n\":%u,\"pair\":%u,\"left\":\"%s\",\"right\":\"%s\",\"mode\":\"%s\",\"block\":%u,\"position\":%u,\"execute_ns\":%llu,\"cycles\":%llu,\"instret\":%llu,\"correct\":%s,\"error\":%.17g}\n",
                   prec_tag, boot.c_str(), vlen_bytes * 8, cid.c_str(), n,
                   ps.id, mode_names[ps.left], mode_names[ps.right], mode_names[m],
                   b, pos, (unsigned long long)exec_ns,
                   (unsigned long long)(c1 - c0), (unsigned long long)(i1 - i0),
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

    std::free(raw);
  }

  printf("{\"schema\":\"s84-summary\",\"prec\":\"%s\",\"vlen_bits\":%u,\"cases\":%u,\"admissions\":%u,\"observations\":%u,\"correct\":true}\n",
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
    if (boot.rfind("NOCSR_", 0) == 0) g_enable_hw_counters = false;

    std::ifstream pf(plan_path);
    std::string magic;
    unsigned ncases = 0, blocks = 0, warmups = 0;
    pf >> magic >> ncases >> blocks >> warmups;
    Require(ncases > 0 && blocks > 0, "plan header");
    if (magic == "S84PLAN_FP32") {
      return RunSuite<float>(pf, ncases, blocks, warmups, data_root, action, boot);
    } else if (magic == "S84PLAN_FP64") {
      return RunSuite<double>(pf, ncases, blocks, warmups, data_root, action, boot);
    } else {
      throw std::runtime_error("unknown plan magic: " + magic);
    }
  } catch (const std::exception& e) {
    fprintf(stderr, "ERROR: %s\n", e.what());
    return 2;
  }
}
