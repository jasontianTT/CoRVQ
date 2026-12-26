#ifndef PATHTUNE_SIMULATOR_SEGQ_OPT1_H_
#define PATHTUNE_SIMULATOR_SEGQ_OPT1_H_

#include <type_traits>
#include "simulator_segq.h"

#if defined(PT_SEGQ_HAVE_RVV_ASM)
extern "C" void pt_segq_opt1_apply8_f32_rvv_asm(
    float* const streams[8], size_t count, const float matrix[128]);
#endif

namespace qsim {

// Separate research candidate; no changes to frozen G1/G2/G3/L1 sources.
// Template switches permit prospective ablations, not runtime case selection.
template <typename For, typename FP = float, bool EnableThree = true,
          bool EnableBatch = true>
class SimulatorSegQOpt1 final : public SimulatorBase {
 public:
  static_assert(std::is_same<FP, float>::value, "Opt1 requires FP32");
  using StateSpace = StateSpaceBasic<For, FP>;
  using State = typename StateSpace::State;
  using fp_type = typename StateSpace::fp_type;

  explicit SimulatorSegQOpt1(unsigned threads,
                             SimulatorSegQCounters* counters = nullptr)
      : for_(threads), legacy_(threads, counters), shared_(counters) {}

  void ApplyGate(const std::vector<unsigned>& qs, const fp_type* matrix,
                 State& state) const {
#if defined(PT_SEGQ_HAVE_RVV_ASM)
    if (Eligible(qs, state.num_qubits())) {
      if (qs.size() == 1) ApplyHigh<1>(qs, matrix, state);
      else if (qs.size() == 2) ApplyHigh<2>(qs, matrix, state);
      else { ApplyHigh<3>(qs, matrix, state); ++three_calls_; }
      ++own_vector_calls_;
      if (shared_) ++shared_->vector_gate_calls;
      return;
    }
#endif
    legacy_.ApplyGate(qs, matrix, state);
  }

  void ApplyControlledGate(const std::vector<unsigned>& qs,
                           const std::vector<unsigned>& cqs, uint64_t cvals,
                           const fp_type* matrix, State& state) const {
    if (cqs.empty()) ApplyGate(qs, matrix, state);
    else legacy_.ApplyControlledGate(qs, cqs, cvals, matrix, state);
  }

  std::complex<double> ExpectationValue(const std::vector<unsigned>& qs,
                                        const fp_type* matrix,
                                        const State& state) const {
    return legacy_.ExpectationValue(qs, matrix, state);
  }

  static unsigned SIMDRegisterSize() {
    return SimulatorSegQ<For, FP>::SIMDRegisterSize();
  }
  uint64_t vector_gate_calls() const {
    return own_vector_calls_ + legacy_.vector_gate_calls();
  }
  uint64_t scalar_fallback_calls() const {
    return legacy_.scalar_fallback_calls();
  }
  uint64_t three_gate_calls() const { return three_calls_; }

 private:
#if defined(PT_SEGQ_HAVE_RVV_ASM)
  static bool Eligible(const std::vector<unsigned>& qs, unsigned nq) {
    const uint64_t width = SIMDRegisterSize();
    if (!width || (width & (width - 1)) || qs.empty() ||
        qs.size() > (EnableThree ? 3u : 2u) || nq >= 63) return false;
    if (!std::is_sorted(qs.begin(), qs.end()) ||
        std::adjacent_find(qs.begin(), qs.end()) != qs.end() || qs.back() >= nq)
      return false;
    return (uint64_t{1} << qs.front()) >= width;
  }

  template <unsigned H>
  void ApplyHigh(const std::vector<unsigned>& qs, const fp_type* matrix,
                 State& state) const {
    const uint64_t width = SIMDRegisterSize();
    const uint64_t span = uint64_t{1} << qs[0];
    const uint64_t independent = uint64_t{1} << (state.num_qubits() - H);
    // Span and batch are powers of two. Never cross the lowest target bit.
    const uint64_t batch = EnableBatch
        ? std::min(span, std::max<uint64_t>(256, width)) : width;
    const uint64_t stride_blocks = batch / width;
    const uint64_t blocks = independent / width;
    uint64_t masks[H + 1], offsets[1 << H];
    FillIndices<H>(state.num_qubits(), qs, masks, offsets);
    auto kernel = [](unsigned, unsigned, uint64_t block, uint64_t width,
                     uint64_t batch, uint64_t stride_blocks,
                     const uint64_t* masks, const uint64_t* offsets,
                     const fp_type* gate, fp_type* data) {
      // Keep the original VL-block Run size so batching does not disable
      // ParallelForT<1024>. A batch has exactly one owner, even if it crosses
      // a thread partition; the other block callbacks do not touch memory.
      if (block & (stride_blocks - 1)) return;
      uint64_t i = block * width;
      uint64_t base = i & masks[0];
      for (unsigned h = 1; h <= H; ++h) {
        i <<= 1;
        base |= i & masks[h];
      }
      fp_type* p0 = data + 2 * base;
      if constexpr (H == 1) {
        pt_segq_segment_apply_f32_rvv_asm(p0, p0 + offsets[1], batch, gate, 1);
      } else if constexpr (H == 2) {
        pt_segq_segment_apply4_f32_rvv_asm(
            p0, p0 + offsets[1], p0 + offsets[2], p0 + offsets[3], batch, gate);
      } else {
        float* streams[8];
        for (unsigned j = 0; j < 8; ++j) streams[j] = p0 + offsets[j];
        pt_segq_opt1_apply8_f32_rvv_asm(streams, batch, gate);
      }
    };
    for_.Run(blocks, kernel, width, batch, stride_blocks, masks, offsets,
             matrix, state.get());
  }
#endif
  For for_;
  SimulatorSegQ<For, FP> legacy_;
  SimulatorSegQCounters* shared_;
  mutable uint64_t own_vector_calls_ = 0;
  mutable uint64_t three_calls_ = 0;
};
}  // namespace qsim
#endif
