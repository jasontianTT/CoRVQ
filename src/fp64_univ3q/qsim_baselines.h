#pragma once
#include <vector>

extern "C" {
void s84_qsim_basic_f32_gate(unsigned num_qubits, const std::vector<unsigned>* qs,
                             const float* matrix, float* rstate);
void s84_qsim_basic_f64_gate(unsigned num_qubits, const std::vector<unsigned>* qs,
                             const double* matrix, double* rstate);
}
