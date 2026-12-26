#ifndef PATHTUNE_SIMULATOR_SEGQ_OPT3_H_
#define PATHTUNE_SIMULATOR_SEGQ_OPT3_H_
#include "simulator_segq_opt2.h"
#if defined(PT_SEGQ_HAVE_RVV_ASM)
extern "C" void pt_segq_opt3_mixed3_f32_rvv_asm(
    float* p0, float* p1, float* p2, float* p3, size_t count, const float matrix[128]);
#endif
namespace qsim {
template <typename For, typename FP = float>
class SimulatorSegQOpt3 final : public SimulatorBase {
 public:
  using StateSpace = StateSpaceBasic<For, FP>;
  using State = typename StateSpace::State;
  using fp_type = typename StateSpace::fp_type;
  explicit SimulatorSegQOpt3(unsigned threads, SimulatorSegQCounters* shared = nullptr)
      : for_(threads), prior_(threads, shared), shared_(shared) {}
  void ApplyGate(const std::vector<unsigned>& qs, const fp_type* matrix, State& state) const {
#if defined(PT_SEGQ_HAVE_RVV_ASM)
    const uint64_t width = SIMDRegisterSize();
    if (width && !(width & (width-1)) && state.num_qubits() < 63 && qs.size() == 3 &&
        qs[0] == 0 && qs[1] > 0 && qs[1] < qs[2] && qs[2] < state.num_qubits() &&
        (uint64_t{1} << (qs[1]-1)) >= width) {
      const uint64_t span = uint64_t{1} << (qs[1]-1);
      const uint64_t batch = std::min(span, std::max<uint64_t>(256, width));
      const uint64_t independent = uint64_t{1} << (state.num_qubits()-3);
      uint64_t masks[4], offsets[8];
      FillIndices<3>(state.num_qubits(), qs, masks, offsets);
      auto kernel = [](unsigned, unsigned, uint64_t block, uint64_t width, uint64_t batch,
                       uint64_t stride, const uint64_t* masks, const uint64_t* offsets,
                       const fp_type* matrix, fp_type* data) {
        if (block & (stride-1)) return;
        uint64_t i = block*width, base = i & masks[0];
        for (unsigned h = 1; h <= 3; ++h) { i <<= 1; base |= i & masks[h]; }
        fp_type* p = data + 2*base;
        // Each stream already includes the q0=1 amplitude, so offsets 1/3/5/7
        // are covered by segment fields, not additional pointers.
        pt_segq_opt3_mixed3_f32_rvv_asm(p, p+offsets[2], p+offsets[4], p+offsets[6], batch, matrix);
      };
      for_.Run(independent/width, kernel, width, batch, batch/width, masks, offsets, matrix, state.get());
      ++mixed_calls_;
      if (shared_) ++shared_->vector_gate_calls;
      return;
    }
#endif
    prior_.ApplyGate(qs, matrix, state);
  }
  void ApplyControlledGate(const std::vector<unsigned>& qs, const std::vector<unsigned>& cqs,
                           uint64_t values, const fp_type* matrix, State& state) const {
    if (cqs.empty()) ApplyGate(qs, matrix, state);
    else prior_.ApplyControlledGate(qs, cqs, values, matrix, state);
  }
  std::complex<double> ExpectationValue(const std::vector<unsigned>& qs, const fp_type* matrix,
                                        const State& state) const { return prior_.ExpectationValue(qs, matrix, state); }
  static unsigned SIMDRegisterSize() { return SimulatorSegQOpt2<For, FP>::SIMDRegisterSize(); }
  uint64_t vector_gate_calls() const { return mixed_calls_ + prior_.vector_gate_calls(); }
  uint64_t scalar_fallback_calls() const { return prior_.scalar_fallback_calls(); }
  uint64_t three_gate_calls() const { return mixed_calls_ + prior_.three_gate_calls(); }
 private:
  For for_;
  SimulatorSegQOpt2<For, FP> prior_;
  SimulatorSegQCounters* shared_;
  mutable uint64_t mixed_calls_ = 0;
};
}  // namespace qsim
#endif
