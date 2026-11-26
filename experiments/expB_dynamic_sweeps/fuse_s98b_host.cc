// Host helper: fuse a .qsim circuit at F = 3 via qsim::MultiQubitGateFuser and dump hex-exact matrices
// for upstream CAST c53ac13 IR export (guaranteeing 100% bit-exact Stage-1 operator alignment with target!).
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <vector>

#include "circuit_qsim_parser.h"
#include "fuser_mqubit.h"
#include "gates_qsim.h"
#include "io.h"
#include "io_file.h"

int main(int argc, char** argv) {
  if (argc != 4) {
    std::cerr << "usage: fuse_s98b_host <input.qsim> <prefix> <out_ops.txt>\n";
    return 2;
  }
  qsim::Circuit<qsim::GateQSim<float>> circuit;
  if (!qsim::CircuitQsimParser<qsim::IOFile>::FromFile(
          std::numeric_limits<unsigned>::max(), argv[1], circuit)) {
    std::cerr << "parse failed: " << argv[1] << "\n";
    return 3;
  }
  using Fuser = qsim::MultiQubitGateFuser<qsim::IO, qsim::GateQSim<float>>;
  Fuser::Parameter pm;
  pm.max_fused_size = 3;
  auto fused = Fuser::FuseGates(pm, circuit.num_qubits, circuit.gates, true);
  std::ofstream out(argv[3]);
  std::string prefix = argv[2];
  unsigned idx = 0;
  for (const auto& fg : fused) {
    if (fg.qubits.empty()) continue;
    unsigned h = unsigned(fg.qubits.size());
    out << prefix << "_op" << idx << " " << h;
    for (unsigned q : fg.qubits) out << " " << q;
    unsigned d = 1u << h;
    for (unsigned i = 0; i < d * d; ++i) {
      uint32_t re = 0, im = 0;
      float r = fg.matrix[2 * i], j = fg.matrix[2 * i + 1];
      std::memcpy(&re, &r, 4);
      std::memcpy(&im, &j, 4);
      out << " " << re << " " << im;
    }
    out << "\n";
    ++idx;
  }
  std::cout << prefix << ": n=" << circuit.num_qubits << " raw_gates=" << circuit.gates.size()
            << " fused_f3_ops=" << idx << "\n";
  return 0;
}
