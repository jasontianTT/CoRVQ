#include "qsim_baselines.h"
#include "seqfor.h"
#include "simulator_basic.h"

extern "C" void s84_qsim_basic_f32_gate(unsigned num_qubits, const std::vector<unsigned>* qs,
                                        const float* matrix, float* rstate) {
  using Sim32 = qsim::SimulatorBasic<qsim::SequentialFor, float>;
  Sim32 sim(1);
  auto state = Sim32::StateSpace::Create(rstate, num_qubits);
  sim.ApplyGate(*qs, matrix, state);
}

extern "C" void s84_qsim_basic_f64_gate(unsigned num_qubits, const std::vector<unsigned>* qs,
                                        const double* matrix, double* rstate) {
  using Sim64 = qsim::SimulatorBasic<qsim::SequentialFor, double>;
  Sim64 sim(1);
  auto state = Sim64::StateSpace::Create(rstate, num_qubits);
  sim.ApplyGate(*qs, matrix, state);
}
