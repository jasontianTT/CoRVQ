#ifndef PATHTUNE_SIMULATOR_SEGQ_OPT2_H_
#define PATHTUNE_SIMULATOR_SEGQ_OPT2_H_
#include "simulator_segq_opt1.h"
#if defined(PT_SEGQ_HAVE_RVV_ASM)
extern "C" {
void pt_segq_opt2_low1_f32_rvv_asm(float* state, size_t pairs, const float matrix[8]);
void pt_segq_opt2_mixed2_f32_rvv_asm(float* low, float* high, size_t groups, const float matrix[32]);
}
#endif
namespace qsim {
template <typename For, typename FP = float>
class SimulatorSegQOpt2 final : public SimulatorBase {
 public:
  using StateSpace = StateSpaceBasic<For, FP>;
  using State = typename StateSpace::State;
  using fp_type = typename StateSpace::fp_type;
  explicit SimulatorSegQOpt2(unsigned threads, SimulatorSegQCounters* shared = nullptr)
      : for_(threads), prior_(threads, shared), shared_(shared) {}

  void ApplyGate(const std::vector<unsigned>& qs, const fp_type* matrix, State& state) const {
#if defined(PT_SEGQ_HAVE_RVV_ASM)
    const uint64_t width = SIMDRegisterSize();
    const bool low = qs.size() == 1 && qs[0] == 0;
    const bool mixed = qs.size() == 2 && qs[0] == 0 && qs[1] > 0 && qs[1] < 63 &&
                       (uint64_t{1} << (qs[1] - 1)) >= width;
    if (width && !(width & (width - 1)) && state.num_qubits() < 63 &&
        !qs.empty() && qs.back() < state.num_qubits() && (low || mixed)) {
      const unsigned h = low ? 1 : 2;
      const uint64_t independent = uint64_t{1} << (state.num_qubits() - h);
      const uint64_t span = low ? independent : uint64_t{1} << (qs[1] - 1);
      const uint64_t batch = std::min(span, std::max<uint64_t>(256, width));
      // Small states still use a short VL, not a zero-sized dispatch.
      const uint64_t unit = std::min(independent, width);
      const uint64_t stride = batch / unit;
      const uint64_t high_offset = low ? 0 : uint64_t{1} << (qs[1] + 1);
      auto kernel = [](unsigned, unsigned, uint64_t block, uint64_t unit, uint64_t batch,
                       uint64_t stride, uint64_t span, uint64_t high_offset,
                       const fp_type* gate, fp_type* data) {
        if (block & (stride - 1)) return;
        const uint64_t i = block * unit;
        if (!high_offset) pt_segq_opt2_low1_f32_rvv_asm(data + 4 * i, batch, gate);
        else {
          // First remove q0 by interpreting one lane as a pair, then insert
          // the other target bit into that compressed pair index.
          const uint64_t base = (i & (span - 1)) | ((i & ~(span - 1)) << 1);
          fp_type* p = data + 4 * base;
          pt_segq_opt2_mixed2_f32_rvv_asm(p, p + high_offset, batch, gate);
        }
      };
      for_.Run(independent / unit, kernel, unit, batch, stride, span, high_offset, matrix, state.get());
      ++low_calls_;
      if (shared_) ++shared_->vector_gate_calls;
      return;
    }
#endif
    prior_.ApplyGate(qs, matrix, state);
  }
  void ApplyControlledGate(const std::vector<unsigned>& qs, const std::vector<unsigned>& cqs,
                           uint64_t cvals, const fp_type* m, State& state) const {
    if (cqs.empty()) ApplyGate(qs, m, state);
    else prior_.ApplyControlledGate(qs, cqs, cvals, m, state);
  }
  std::complex<double> ExpectationValue(const std::vector<unsigned>& qs, const fp_type* m,
                                        const State& state) const {
    return prior_.ExpectationValue(qs, m, state);
  }
  static unsigned SIMDRegisterSize() { return SimulatorSegQOpt1<For, FP>::SIMDRegisterSize(); }
  uint64_t vector_gate_calls() const { return low_calls_ + prior_.vector_gate_calls(); }
  uint64_t scalar_fallback_calls() const { return prior_.scalar_fallback_calls(); }
  uint64_t three_gate_calls() const { return prior_.three_gate_calls(); }
 private:
  For for_;
  SimulatorSegQOpt1<For, FP> prior_;
  SimulatorSegQCounters* shared_;
  mutable uint64_t low_calls_ = 0;
};
}  // namespace qsim
#endif
