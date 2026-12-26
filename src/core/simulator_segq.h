#ifndef PATHTUNE_SIMULATOR_SEGQ_H_
#define PATHTUNE_SIMULATOR_SEGQ_H_

#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <utility>
#include <vector>

#include "simulator.h"
#include "simulator_basic.h"
#include "statespace_basic.h"

#if defined(PT_SEGQ_HAVE_RVV_ASM)
extern "C" {
void pt_segq_segment_apply_f32_rvv_asm(
    float* a_interleaved, float* b_interleaved, size_t pair_count,
    const float matrix[8], size_t gate_repetitions);
void pt_segq_segment_apply4_f32_rvv_asm(
    float* p0_interleaved, float* p1_interleaved,
    float* p2_interleaved, float* p3_interleaved, size_t group_count,
    const float matrix[32]);
size_t pt_segq_g1_vlmax_e32m1_rvv_asm(void);
}
#endif

namespace qsim {

struct SimulatorSegQCounters {
  uint64_t vector_gate_calls = 0;
  uint64_t scalar_fallback_calls = 0;
};

// G1 prototype: canonical interleaved state plus a proven-safe segment path
// for one high target qubit. Unsupported shapes deliberately use qsim's
// reference scalar backend until their own correctness gate is implemented.
template <typename For, typename FP = float>
class SimulatorSegQ final : public SimulatorBase {
 public:
  static_assert(sizeof(FP) == sizeof(float), "G1 prototype is FP32 only");

  using StateSpace = StateSpaceBasic<For, FP>;
  using State = typename StateSpace::State;
  using fp_type = typename StateSpace::fp_type;

  explicit SimulatorSegQ(unsigned num_threads,
                         SimulatorSegQCounters* shared_counters = nullptr)
      : for_(num_threads), scalar_(num_threads),
        shared_counters_(shared_counters) {}

  void ApplyGate(const std::vector<unsigned>& qs,
                 const fp_type* matrix, State& state) const {
#if defined(PT_SEGQ_HAVE_RVV_ASM)
    if (qs.size() == 1 && CanVectorizeHighQubit(qs[0])) {
      ApplyGate1High(qs[0], matrix, state);
      CountVectorGate();
      return;
    }
    if (qs.size() == 2 && CanVectorizeHighQubits(qs)) {
      ApplyGate2High(qs, matrix, state);
      CountVectorGate();
      return;
    }
#endif
    scalar_.ApplyGate(qs, matrix, state);
    CountScalarFallback();
  }

  void ApplyControlledGate(const std::vector<unsigned>& qs,
                           const std::vector<unsigned>& cqs, uint64_t cvals,
                           const fp_type* matrix, State& state) const {
    if (cqs.empty()) {
      ApplyGate(qs, matrix, state);
      return;
    }
#if defined(PT_SEGQ_HAVE_RVV_ASM)
    if (AllQubitsHigh(qs) && AllQubitsHigh(cqs)) {
      if (qs.size() == 1) {
        ApplyControlledGateHigh<1>(qs, cqs, cvals, matrix, state);
        CountVectorGate();
        return;
      }
      if (qs.size() == 2) {
        ApplyControlledGateHigh<2>(qs, cqs, cvals, matrix, state);
        CountVectorGate();
        return;
      }
    }
#endif
    scalar_.ApplyControlledGate(qs, cqs, cvals, matrix, state);
    CountScalarFallback();
  }

  std::complex<double> ExpectationValue(const std::vector<unsigned>& qs,
                                        const fp_type* matrix,
                                        const State& state) const {
    return scalar_.ExpectationValue(qs, matrix, state);
  }

  static unsigned SIMDRegisterSize() {
#if defined(PT_SEGQ_HAVE_RVV_ASM)
    return static_cast<unsigned>(pt_segq_g1_vlmax_e32m1_rvv_asm());
#else
    return 1;
#endif
  }

  uint64_t vector_gate_calls() const { return vector_gate_calls_; }
  uint64_t scalar_fallback_calls() const { return scalar_fallback_calls_; }

 private:
  void CountVectorGate() const {
    ++vector_gate_calls_;
    if (shared_counters_ != nullptr) ++shared_counters_->vector_gate_calls;
  }

  void CountScalarFallback() const {
    ++scalar_fallback_calls_;
    if (shared_counters_ != nullptr) ++shared_counters_->scalar_fallback_calls;
  }

#if defined(PT_SEGQ_HAVE_RVV_ASM)
  static bool IsPowerOfTwo(size_t value) {
    return value != 0 && (value & (value - 1)) == 0;
  }

  static unsigned Log2PowerOfTwo(size_t value) {
    unsigned result = 0;
    while (value > 1) {
      value >>= 1;
      ++result;
    }
    return result;
  }

  static bool CanVectorizeHighQubit(unsigned qubit) {
    const size_t vlmax = pt_segq_g1_vlmax_e32m1_rvv_asm();
    return IsPowerOfTwo(vlmax) && qubit >= Log2PowerOfTwo(vlmax);
  }

  static bool AllQubitsHigh(const std::vector<unsigned>& qubits) {
    const size_t vlmax = pt_segq_g1_vlmax_e32m1_rvv_asm();
    if (!IsPowerOfTwo(vlmax) || qubits.empty()) return false;
    const unsigned low_bits = Log2PowerOfTwo(vlmax);
    return std::all_of(qubits.begin(), qubits.end(), [low_bits](unsigned q) {
      return q >= low_bits;
    });
  }

  static bool CanVectorizeHighQubits(const std::vector<unsigned>& qubits) {
    return qubits.size() == 2 && AllQubitsHigh(qubits);
  }

  void ApplyGate1High(unsigned qubit, const fp_type* matrix,
                      State& state) const {
    const size_t vlmax = pt_segq_g1_vlmax_e32m1_rvv_asm();
    uint64_t ms[2];
    uint64_t xss[2];
    const std::vector<unsigned> qs = {qubit};
    FillIndices<1>(state.num_qubits(), qs, ms, xss);
    const uint64_t independent = uint64_t{1} << (state.num_qubits() - 1);
    const uint64_t blocks = (independent + vlmax - 1) / vlmax;
    auto kernel = [](unsigned, unsigned, uint64_t block, size_t width,
                     uint64_t size, const fp_type* gate,
                     const uint64_t* masks, const uint64_t* offsets,
                     fp_type* rstate) {
      uint64_t i = block * width;
      const size_t vl = static_cast<size_t>(std::min<uint64_t>(width, size - i));
      uint64_t ii = i & masks[0];
      i *= 2;
      ii |= i & masks[1];
      fp_type* p0 = rstate + 2 * ii;
      pt_segq_segment_apply_f32_rvv_asm(
          p0, p0 + offsets[1], vl, reinterpret_cast<const float*>(gate), 1);
    };
    for_.Run(blocks, kernel, vlmax, independent, matrix, ms, xss, state.get());
  }

  void ApplyGate2High(const std::vector<unsigned>& qubits,
                      const fp_type* matrix, State& state) const {
    const size_t vlmax = pt_segq_g1_vlmax_e32m1_rvv_asm();
    uint64_t ms[3];
    uint64_t xss[4];
    FillIndices<2>(state.num_qubits(), qubits, ms, xss);
    const uint64_t independent = uint64_t{1} << (state.num_qubits() - 2);
    const uint64_t blocks = (independent + vlmax - 1) / vlmax;
    auto kernel = [](unsigned, unsigned, uint64_t block, size_t width,
                     uint64_t size, const fp_type* gate,
                     const uint64_t* masks, const uint64_t* offsets,
                     fp_type* rstate) {
      uint64_t i = block * width;
      const size_t vl = static_cast<size_t>(std::min<uint64_t>(width, size - i));
      uint64_t ii = i & masks[0];
      for (unsigned j = 1; j <= 2; ++j) {
        i *= 2;
        ii |= i & masks[j];
      }
      fp_type* p0 = rstate + 2 * ii;
      pt_segq_segment_apply4_f32_rvv_asm(
          p0, p0 + offsets[1], p0 + offsets[2], p0 + offsets[3], vl,
          reinterpret_cast<const float*>(gate));
    };
    for_.Run(blocks, kernel, vlmax, independent, matrix, ms, xss, state.get());
  }

  template <unsigned H>
  void ApplyControlledGateHigh(const std::vector<unsigned>& qubits,
                               const std::vector<unsigned>& controls,
                               uint64_t control_values,
                               const fp_type* matrix, State& state) const {
    const size_t vlmax = pt_segq_g1_vlmax_e32m1_rvv_asm();
    uint64_t ms[H + 1];
    uint64_t xss[1 << H];
    FillIndices<H>(state.num_qubits(), qubits, ms, xss);
    const auto control_masks =
        GetMasks7(state.num_qubits(), qubits, controls, control_values);
    const uint64_t independent = uint64_t{1} << (state.num_qubits() - H);
    const uint64_t blocks = (independent + vlmax - 1) / vlmax;
    auto kernel = [](unsigned, unsigned, uint64_t block, size_t width,
                     uint64_t size, const fp_type* gate,
                     const uint64_t* masks, const uint64_t* offsets,
                     uint64_t cvalsh, uint64_t cmaskh, fp_type* rstate) {
      uint64_t i = block * width;
      const size_t vl = static_cast<size_t>(std::min<uint64_t>(width, size - i));
      uint64_t ii = i & masks[0];
      for (unsigned j = 1; j <= H; ++j) {
        i *= 2;
        ii |= i & masks[j];
      }
      if ((ii & cmaskh) != cvalsh) return;
      fp_type* p0 = rstate + 2 * ii;
      if constexpr (H == 1) {
        pt_segq_segment_apply_f32_rvv_asm(
            p0, p0 + offsets[1], vl,
            reinterpret_cast<const float*>(gate), 1);
      } else {
        pt_segq_segment_apply4_f32_rvv_asm(
            p0, p0 + offsets[1], p0 + offsets[2], p0 + offsets[3], vl,
            reinterpret_cast<const float*>(gate));
      }
    };
    for_.Run(blocks, kernel, vlmax, independent, matrix, ms, xss,
             control_masks.cvalsh, control_masks.cmaskh, state.get());
  }
#endif

  For for_;
  SimulatorBasic<For, FP> scalar_;
  SimulatorSegQCounters* shared_counters_;
  mutable uint64_t vector_gate_calls_ = 0;
  mutable uint64_t scalar_fallback_calls_ = 0;
};

}  // namespace qsim

#endif  // PATHTUNE_SIMULATOR_SEGQ_H_
