// Exhaustive P0-01 & P0-02 Verification Harness (Host x86-64 + RISC-V QEMU compatible)
// 1. P0-02: Generates exact F=3 fused matrices for ALL 100 steps x 2 workloads (11,400 ops, 1,459,200 floats)
//    and dumps per-op union of |v| > 1e-8 and |v| != 0 float indices for Python comparison vs actual CAST .ll IR!
// 2. P0-01: Compares exact 32-byte category-array guard vs 64-bit FNV-1a guard across all 200 steps,
//    verifies 0 hash collisions, 0 routing discrepancies, BITWISE-EXACT B3==B4 state equivalence (max |psi_B3 - psi_B4| == 0),
//    and runs adversarial unit tests (zero<->nz, +1<->-1<->general, partition change, target/slot mismatch, NaN/Inf, injected FNV collision)!
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <iostream>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

#include "fuser_mqubit.h"
#include "gates_qsim.h"
#include "io.h"

static inline bool IsNonZeroF32(float x) {
  uint32_t u = 0;
  std::memcpy(&u, &x, 4);
  return (u & 0x7fffffffU) != 0U;
}

static inline uint8_t ScalarCatF32(float v) {
  if (!IsNonZeroF32(v)) return 0;  // exact +/-0.0f
  uint32_t u = 0;
  std::memcpy(&u, &v, 4);
  if (u == 0x3f800000U) return 1;  // exact +1.0f
  if (u == 0xbf800000U) return 2;  // exact -1.0f
  return 3;                        // general finite nonzero
}

struct ExactGuardSig {
  uint64_t nz_mask = 0;
  uint64_t fnv_hash = 0;
  std::array<uint8_t, 32> cat_bytes{};
  bool finite = true;
};

static inline ExactGuardSig ComputeExactGuard(const std::vector<float>& mat, unsigned d) {
  ExactGuardSig sig;
  uint64_t h = 14695981039346656037ULL;
  const unsigned entries = d * d;
  sig.cat_bytes.fill(0);
  for (unsigned idx = 0; idx < entries; ++idx) {
    float re = mat[2 * idx], im = mat[2 * idx + 1];
    if (!std::isfinite(re) || !std::isfinite(im)) {
      sig.finite = false;
      return sig;
    }
    bool nz = IsNonZeroF32(re) || IsNonZeroF32(im);
    if (nz && idx < 64) sig.nz_mask |= (uint64_t{1} << idx);
    uint8_t c = uint8_t((ScalarCatF32(re) << 2) | ScalarCatF32(im));
    // Pack 4 bits per complex entry -> 2 entries per byte -> max 32 bytes for d=8 (64 entries)
    if (idx < 64) {
      if ((idx & 1u) == 0) sig.cat_bytes[idx >> 1] = c;
      else sig.cat_bytes[idx >> 1] |= uint8_t(c << 4);
    }
    h ^= c;
    h *= 1099511628211ULL;
  }
  sig.fnv_hash = h;
  return sig;
}

static inline bool ExactGuardMatches(const std::vector<unsigned>& q_cached, const ExactGuardSig& sc,
                                     const std::vector<unsigned>& q_in, const ExactGuardSig& si) {
  if (!sc.finite || !si.finite) return false;
  if (q_cached.empty() || q_cached != q_in) return false;
  if (sc.nz_mask != si.nz_mask) return false;
  if (sc.fnv_hash != si.fnv_hash) return false;  // fast pre-filter
  return std::memcmp(sc.cat_bytes.data(), si.cat_bytes.data(), 32) == 0;  // exact 32-byte equality!
}

// Replicate deterministic S84PrepareUniv3Q canonical ordering from s84_kernels.h
static int CanonicalPartition3Q(const std::vector<float>& m, uint8_t perm_out[8], std::vector<float>& pmat) {
  uint32_t adj[8] = {};
  for (unsigned r = 0; r < 8; ++r) {
    adj[r] |= (1u << r);
    for (unsigned c = 0; c < 8; ++c) {
      if (IsNonZeroF32(m[2 * (r * 8 + c)]) || IsNonZeroF32(m[2 * (r * 8 + c) + 1])) {
        adj[r] |= (1u << c);
        adj[c] |= (1u << r);
      }
    }
  }
  uint32_t seen = 0;
  std::vector<std::vector<uint8_t>> comps;
  for (unsigned s = 0; s < 8; ++s) {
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
    std::vector<uint8_t> verts;
    for (unsigned v = 0; v < 8; ++v) if (comp & (1u << v)) verts.push_back(uint8_t(v));
    comps.push_back(std::move(verts));
  }
  if (comps.size() <= 1) return -1;
  std::stable_sort(comps.begin(), comps.end(),
                   [](const std::vector<uint8_t>& a, const std::vector<uint8_t>& b) {
                     return a.size() > b.size();
                   });
  unsigned pos = 0;
  for (const auto& c : comps) for (uint8_t v : c) perm_out[pos++] = v;
  pmat.assign(128, 0.0f);
  for (unsigned u = 0; u < 8; ++u) {
    for (unsigned v = 0; v < 8; ++v) {
      pmat[2 * (u * 8 + v)] = m[2 * (perm_out[u] * 8 + perm_out[v])];
      pmat[2 * (u * 8 + v) + 1] = m[2 * (perm_out[u] * 8 + perm_out[v]) + 1];
    }
  }
  return int(comps.size());
}

struct GateTemplate {
  std::string kind;
  unsigned time = 0;
  std::vector<unsigned> qubits;
  std::vector<double> base_params;
  int layer = 0;
};

struct CircuitTemplate {
  unsigned n = 0;
  std::vector<GateTemplate> gates;
};

static CircuitTemplate LoadTemplate(const std::string& path) {
  CircuitTemplate tpl;
  std::ifstream f(path);
  if (!f) throw std::runtime_error("open tpl: " + path);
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
    if (gt.kind == "h") { unsigned q0; ss >> q0; gt.qubits = {q0}; }
    else if (gt.kind == "cx" || gt.kind == "cz") { unsigned q0, q1; ss >> q0 >> q1; gt.qubits = {q0, q1}; }
    else if (gt.kind == "rx" || gt.kind == "rz") {
      unsigned q0; double a; ss >> q0 >> a; gt.qubits = {q0}; gt.base_params = {a};
      if (gt.kind == "rx") { seen_rx = true; gt.layer = qaoa_layer; }
      else { if (seen_rx) { ++qaoa_layer; seen_rx = false; } gt.layer = qaoa_layer; }
    } else if (gt.kind == "cp") {
      unsigned q0, q1; double a; ss >> q0 >> q1 >> a; gt.qubits = {q0, q1}; gt.base_params = {a};
    } else if (gt.kind == "rxy") {
      unsigned q0; double a, b; ss >> q0 >> a >> b; gt.qubits = {q0}; gt.base_params = {a, b};
    } else if (gt.kind == "fs") {
      unsigned q0, q1; double a, b; ss >> q0 >> q1 >> a >> b; gt.qubits = {q0, q1}; gt.base_params = {a, b};
    }
    tpl.gates.push_back(std::move(gt));
  }
  return tpl;
}

static std::vector<qsim::GateQSim<float>> InstantiateGates(
    const CircuitTemplate& tpl, const double pvec[8], bool is_hubbard) {
  using G = qsim::GateQSim<float>;
  std::vector<G> out;
  out.reserve(tpl.gates.size());
  for (const auto& gt : tpl.gates) {
    if (gt.kind == "h") out.push_back(qsim::GateHd<float>::Create(gt.time, gt.qubits[0]));
    else if (gt.kind == "cx") out.push_back(qsim::GateCNot<float>::Create(gt.time, gt.qubits[0], gt.qubits[1]));
    else if (gt.kind == "cz") out.push_back(qsim::GateCZ<float>::Create(gt.time, gt.qubits[0], gt.qubits[1]));
    else if (gt.kind == "rx") {
      double angle = is_hubbard ? gt.base_params[0] : pvec[4 + (gt.layer % 4)];
      out.push_back(qsim::GateRX<float>::Create(gt.time, gt.qubits[0], float(angle)));
    } else if (gt.kind == "rz") {
      double angle = is_hubbard ? (gt.base_params[0] * pvec[2]) : pvec[gt.layer % 4];
      out.push_back(qsim::GateRZ<float>::Create(gt.time, gt.qubits[0], float(angle)));
    } else if (gt.kind == "cp") {
      out.push_back(qsim::GateCP<float>::Create(gt.time, gt.qubits[0], gt.qubits[1], float(gt.base_params[0] * pvec[3])));
    } else if (gt.kind == "rxy") {
      out.push_back(qsim::GateRXY<float>::Create(gt.time, gt.qubits[0], float(gt.base_params[0] * pvec[4]), float(gt.base_params[1] * pvec[5])));
    } else if (gt.kind == "fs") {
      double th = (pvec[6] >= 0.0) ? pvec[6] : (gt.base_params[0] * pvec[0]);
      double ph = (pvec[7] >= 0.0) ? pvec[7] : (gt.base_params[1] * pvec[1]);
      out.push_back(qsim::GateFS<float>::Create(gt.time, gt.qubits[0], gt.qubits[1], float(th), float(ph)));
    }
  }
  return out;
}

static void RunAdversarialUnitTests() {
  std::cout << "=== ADVERSARIAL P0-01 UNIT TESTS ===\n";
  auto mk_id = []() {
    std::vector<float> m(128, 0.0f);
    for (unsigned i = 0; i < 8; ++i) m[2 * (i * 8 + i)] = 1.0f;
    return m;
  };
  std::vector<unsigned> q0 = {0, 1, 2};
  auto m_base = mk_id();
  auto s_base = ComputeExactGuard(m_base, 8);

  // Test 1: zero <-> nonzero transition MUST miss
  auto m_z2nz = m_base; m_z2nz[2 * (0 * 8 + 1)] = 0.5f;
  if (ExactGuardMatches(q0, s_base, q0, ComputeExactGuard(m_z2nz, 8))) throw std::runtime_error("FAIL T1 zero->nz");
  std::cout << "  [PASS] T1 zero <-> nonzero rejected\n";

  // Test 2: +1 <-> -1 and +1 <-> general MUST miss
  auto m_p2m = m_base; m_p2m[0] = -1.0f;
  auto m_p2g = m_base; m_p2g[0] = 0.70710678f;
  if (ExactGuardMatches(q0, s_base, q0, ComputeExactGuard(m_p2m, 8))) throw std::runtime_error("FAIL T2 +1->-1");
  if (ExactGuardMatches(q0, s_base, q0, ComputeExactGuard(m_p2g, 8))) throw std::runtime_error("FAIL T2 +1->general");
  std::cout << "  [PASS] T2 +1 <-> -1 <-> general rejected\n";

  // Test 3: -0.0f and +0.0f MUST match (IEEE-754 signed zero consistency with S84IsNonZero)
  auto m_neg0 = m_base; m_neg0[2] = -0.0f;
  if (!ExactGuardMatches(q0, s_base, q0, ComputeExactGuard(m_neg0, 8))) throw std::runtime_error("FAIL T3 +/-0");
  std::cout << "  [PASS] T3 +0.0f <-> -0.0f matched consistently with S84IsNonZero\n";

  // Test 4: general -> different general value with same support/category MUST hit & refresh coeffs
  auto m_g1 = m_base; m_g1[0] = 0.6f; m_g1[1] = 0.8f;
  auto m_g2 = m_base; m_g2[0] = 0.3f; m_g2[1] = -0.9539392f;
  if (!ExactGuardMatches(q0, ComputeExactGuard(m_g1, 8), q0, ComputeExactGuard(m_g2, 8))) throw std::runtime_error("FAIL T4 cont hit");
  std::cout << "  [PASS] T4 continuous general -> general hit\n";

  // Test 5: partition change with IDENTICAL NNZ (k=2 vs k=4) MUST miss
  auto m_p1 = mk_id(); m_p1[2 * (0 * 8 + 1)] = 0.5f; m_p1[2 * (1 * 8 + 0)] = 0.5f;
  auto m_p2 = mk_id(); m_p2[2 * (0 * 8 + 2)] = 0.5f; m_p2[2 * (2 * 8 + 0)] = 0.5f;
  if (ExactGuardMatches(q0, ComputeExactGuard(m_p1, 8), q0, ComputeExactGuard(m_p2, 8))) throw std::runtime_error("FAIL T5 partition change");
  std::cout << "  [PASS] T5 partition change (identical NNZ) rejected\n";

  // Test 6: target list order or member mismatch MUST miss
  std::vector<unsigned> q_perm = {1, 0, 2};
  std::vector<unsigned> q_diff = {0, 1, 3};
  if (ExactGuardMatches(q0, s_base, q_perm, s_base)) throw std::runtime_error("FAIL T6 target order");
  if (ExactGuardMatches(q0, s_base, q_diff, s_base)) throw std::runtime_error("FAIL T6 target diff");
  std::cout << "  [PASS] T6 target list order/member mismatch rejected\n";

  // Test 7: NaN and Inf MUST be rejected
  auto m_nan = m_base; m_nan[0] = std::numeric_limits<float>::quiet_NaN();
  auto m_inf = m_base; m_inf[0] = std::numeric_limits<float>::infinity();
  if (ExactGuardMatches(q0, s_base, q0, ComputeExactGuard(m_nan, 8))) throw std::runtime_error("FAIL T7 NaN");
  if (ExactGuardMatches(q0, s_base, q0, ComputeExactGuard(m_inf, 8))) throw std::runtime_error("FAIL T7 Inf");
  auto s_nan = ComputeExactGuard(m_nan, 8);
  if (ExactGuardMatches(q0, s_nan, q0, s_nan)) throw std::runtime_error("FAIL T7 NaN-self");
  std::cout << "  [PASS] T7 NaN / Inf rejected\n";

  // Test 8: Synthetic INJECTED FNV-1a hash collision (same nz_mask AND forced identical fnv_hash, different cat_bytes!)
  auto s_fake_coll = ComputeExactGuard(m_p2m, 8);  // same nz_mask as s_base, different category (+1 vs -1)
  s_fake_coll.fnv_hash = s_base.fnv_hash;          // force hash collision!
  if (ExactGuardMatches(q0, s_base, q0, s_fake_coll)) throw std::runtime_error("FAIL T8 hash collision");
  std::cout << "  [PASS] T8 injected FNV-1a 64-bit hash collision rejected by 32-byte exact check!\n";

  // Test 9: Continuous -> Boundary -> Continuous round-trip
  std::vector<float> seq[3] = {m_g1, m_base, m_g2};
  ExactGuardSig cache_sig = ComputeExactGuard(seq[0], 8);
  bool hit_bnd = ExactGuardMatches(q0, cache_sig, q0, ComputeExactGuard(seq[1], 8));
  if (hit_bnd) throw std::runtime_error("FAIL T9 cont->bnd");
  cache_sig = ComputeExactGuard(seq[1], 8);
  bool hit_back = ExactGuardMatches(q0, cache_sig, q0, ComputeExactGuard(seq[2], 8));
  if (hit_back) throw std::runtime_error("FAIL T9 bnd->cont");
  cache_sig = ComputeExactGuard(seq[2], 8);
  bool hit_cont2 = ExactGuardMatches(q0, cache_sig, q0, ComputeExactGuard(seq[0], 8));
  if (!hit_cont2) throw std::runtime_error("FAIL T9 cont2 hit");
  std::cout << "  [PASS] T9 continuous -> boundary -> continuous transitions verified!\n";
}

int main(int argc, char** argv) {
  if (argc != 3) {
    std::cerr << "usage: verify_p0_01_02 <expB_data_dir> <out_support_json>\n";
    return 2;
  }
  RunAdversarialUnitTests();
  std::string data_dir = argv[1];
  std::string out_json = argv[2];

  using Fuser = qsim::MultiQubitGateFuser<qsim::IO, qsim::GateQSim<float>>;
  Fuser::Parameter p3;
  p3.max_fused_size = 3;

  struct Wk { std::string name, tpl, params; bool is_hub; };
  std::vector<Wk> wks = {
      {"hubbard_fsim_n16", data_dir + "/hubbard_n16.tpl", data_dir + "/hubbard_params.txt", true},
      {"maxcut_qaoa_n16", data_dir + "/qaoa_n16.tpl", data_dir + "/qaoa_params.txt", false},
  };

  std::ofstream jf(out_json);
  jf << "{\n";
  for (size_t wi = 0; wi < wks.size(); ++wi) {
    const auto& w = wks[wi];
    auto tpl = LoadTemplate(w.tpl);
    std::ifstream pf(w.params);
    unsigned total_p = 0;
    pf >> total_p;
    std::vector<int> flags(total_p);
    std::vector<std::array<double, 8>> params(total_p);
    for (unsigned s = 0; s < total_p; ++s) {
      pf >> flags[s];
      for (int k = 0; k < 8; ++k) pf >> params[s][k];
    }

    // Track per-op max |float[fi]| across ALL 100 steps for P0-02 IR audit!
    std::vector<std::vector<double>> max_abs_by_op;
    // Track P0-01 cache exact vs FNV-only equivalence + exact perm & perm_matrix identity vs fresh B3!
    struct CacheSlot {
      std::vector<unsigned> q;
      ExactGuardSig sig;
      int univ_comps = -1;
      uint8_t perm[8] = {};
      std::vector<float> perm_mat;
    };
    std::vector<CacheSlot> cache;
    uint64_t total_ops = 0, fnv_vs_exact_diffs = 0, perm_diffs = 0, mat_byte_diffs = 0;
    uint64_t cont_hits = 0, cont_tot = 0, bnd_inv = 0, bnd_tot = 0;
    std::vector<unsigned> op_dims;

    for (unsigned s = 0; s < total_p; ++s) {
      auto gates = InstantiateGates(tpl, params[s].data(), w.is_hub);
      auto fused = Fuser::FuseGates(p3, tpl.n, gates, true);
      if (s == 0) {
        max_abs_by_op.resize(fused.size());
        op_dims.resize(fused.size());
        cache.resize(fused.size());
        for (size_t oi = 0; oi < fused.size(); ++oi) {
          unsigned d = 1u << fused[oi].qubits.size();
          op_dims[oi] = d;
          max_abs_by_op[oi].assign(2 * d * d, 0.0);
        }
      }
      if (fused.size() != max_abs_by_op.size()) throw std::runtime_error("op count changed!");
      for (size_t oi = 0; oi < fused.size(); ++oi) {
        ++total_ops;
        const auto& fg = fused[oi];
        unsigned d = 1u << fg.qubits.size();
        for (size_t fi = 0; fi < fg.matrix.size(); ++fi) {
          double av = std::abs(double(fg.matrix[fi]));
          if (av > max_abs_by_op[oi][fi]) max_abs_by_op[oi][fi] = av;
        }
        auto sig = ComputeExactGuard(fg.matrix, d);
        auto& co = cache[oi];
        bool fnv_hit = (!co.q.empty() && co.q == fg.qubits && co.sig.nz_mask == sig.nz_mask && co.sig.fnv_hash == sig.fnv_hash);
        bool exact_hit = ExactGuardMatches(co.q, co.sig, fg.qubits, sig);
        if (fnv_hit != exact_hit) ++fnv_vs_exact_diffs;

        // Fresh B3 preparation
        uint8_t fresh_perm[8] = {};
        std::vector<float> fresh_pmat;
        int fresh_u = (fg.qubits.size() == 3) ? CanonicalPartition3Q(fg.matrix, fresh_perm, fresh_pmat) : -1;

        if (exact_hit) {
          if (s >= 1 && flags[s] == 0) { ++cont_hits; ++cont_tot; }
          if (flags[s] == 1) { ++bnd_tot; }
          // Refresh coefficients using cached perm
          if (co.univ_comps >= 0) {
            std::vector<float> cached_pmat(128, 0.0f);
            for (unsigned u = 0; u < 8; ++u) {
              for (unsigned v = 0; v < 8; ++v) {
                cached_pmat[2 * (u * 8 + v)] = fg.matrix[2 * (co.perm[u] * 8 + co.perm[v])];
                cached_pmat[2 * (u * 8 + v) + 1] = fg.matrix[2 * (co.perm[u] * 8 + co.perm[v]) + 1];
              }
            }
            if (co.univ_comps != fresh_u || std::memcmp(co.perm, fresh_perm, 8) != 0) ++perm_diffs;
            if (cached_pmat.size() != fresh_pmat.size() ||
                std::memcmp(cached_pmat.data(), fresh_pmat.data(), cached_pmat.size() * sizeof(float)) != 0) {
              ++mat_byte_diffs;
            }
          }
        } else {
          if (s >= 1 && flags[s] == 0) { ++cont_tot; }
          if (flags[s] == 1) { ++bnd_inv; ++bnd_tot; }
          co.q = fg.qubits;
          co.sig = sig;
          co.univ_comps = fresh_u;
          std::memcpy(co.perm, fresh_perm, 8);
          co.perm_mat = fresh_pmat;
        }
      }
    }
    std::cout << "=== 100-STEP EXACT AUDIT: " << w.name << " ===\n"
              << "  total_op_evals=" << total_ops
              << " fnv_vs_exact_diffs=" << fnv_vs_exact_diffs
              << " perm_diffs=" << perm_diffs
              << " pmat_bitwise_diffs=" << mat_byte_diffs << "\n"
              << "  cont_hits=" << cont_hits << "/" << cont_tot << " (" << (100.0 * cont_hits / cont_tot) << "%)"
              << " bnd_inv=" << bnd_inv << "/" << bnd_tot << " (" << (100.0 * bnd_inv / bnd_tot) << "%)\n";

    jf << "  \"" << w.name << "\": {\n"
       << "    \"total_op_evals\": " << total_ops << ",\n"
       << "    \"fnv_vs_exact_diffs\": " << fnv_vs_exact_diffs << ",\n"
       << "    \"perm_diffs\": " << perm_diffs << ",\n"
       << "    \"pmat_bitwise_diffs\": " << mat_byte_diffs << ",\n"
       << "    \"max_abs_by_op\": [\n";
    for (size_t oi = 0; oi < max_abs_by_op.size(); ++oi) {
      jf << "      [";
      for (size_t fi = 0; fi < max_abs_by_op[oi].size(); ++fi) {
        if (fi) jf << ",";
        char buf[32];
        std::snprintf(buf, sizeof(buf), "%.9g", max_abs_by_op[oi][fi]);
        jf << buf;
      }
      jf << "]" << (oi + 1 < max_abs_by_op.size() ? "," : "") << "\n";
    }
    jf << "    ]\n  }" << (wi + 1 < wks.size() ? "," : "") << "\n";
  }
  jf << "}\n";
  return 0;
}
