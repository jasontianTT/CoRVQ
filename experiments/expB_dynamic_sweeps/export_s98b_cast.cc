// Export unmodified upstream CAST c53ac13 LLVM IR for Experiment B:
//   mode="runtime": MatrixLoadMode::StackLoadMatElems, zeroTol=1e-8, oneTol=0.0 (compile-once dynamic!)
//   mode="const":   MatrixLoadMode::UseMatImmValues,   zeroTol=1e-8, oneTol=1e-8 (constant-folded!)
#include "cast/CPU/CPUKernelManager.h"
#include "llvm/IR/Verifier.h"
#include "llvm/Passes/OptimizationLevel.h"
#include <cstring>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>

class Exporter : public cast::CPUKernelManager {
 public:
  using cast::KernelManagerBase::applyLLVMOptimization;
  void save(const std::string& path) {
    assert(llvmContextModulePairs.size() == 1);
    auto& m = *llvmContextModulePairs[0].llvmModule;
    assert(!llvm::verifyModule(m, &llvm::errs()));
    std::error_code ec;
    llvm::raw_fd_ostream f(path, ec);
    assert(!ec);
    m.print(f, nullptr);
  }
};

int main(int argc, char** argv) {
  if (argc != 5) {
    std::cerr << "usage: export_s98b_cast <ops.txt> <out_dir> <runtime|const> <128|256>\n";
    return 2;
  }
  std::ifstream input(argv[1]);
  std::string out_dir = argv[2];
  std::string mode = argv[3];
  unsigned width = unsigned(std::stoul(argv[4]));
  std::filesystem::create_directories(out_dir);

  std::string base;
  unsigned h = 0, count = 0;
  while (input >> base >> h) {
    if (h < 1 || h > 3) return 3;
    std::vector<int> q(h);
    for (auto& v : q) input >> v;
    unsigned d = 1u << h;
    auto matrix = std::make_shared<cast::ScalarGateMatrix>(h);
    for (unsigned i = 0; i < d * d; ++i) {
      uint32_t re = 0, im = 0;
      input >> re >> im;
      float r = 0.0f, j = 0.0f;
      std::memcpy(&r, &re, 4);
      std::memcpy(&j, &im, 4);
      matrix->matrix().reData()[i] = r;
      matrix->matrix().imData()[i] = j;
    }
    if (!input) return 4;
    auto gate = cast::StandardQuantumGate::Create(matrix, nullptr, q);
    cast::CPUKernelGenConfig cfg(static_cast<cast::CPUSimdWidth>(width), 32);
    cfg.usePDEP = false;
    cfg.zeroTol = 1e-8;
    if (mode == "runtime") {
      cfg.oneTol = 0.0;  // Keep all structurally-nonzero entries dynamically loaded from float* mat!
      cfg.matrixLoadMode = cast::MatrixLoadMode::StackLoadMatElems;
    } else if (mode == "const") {
      cfg.oneTol = 1e-8;
      cfg.matrixLoadMode = cast::MatrixLoadMode::UseMatImmValues;
    } else {
      return 6;
    }
    Exporter e;
    std::string name = base + "_w" + std::to_string(width);
    auto result = e.genStandaloneGate(cfg, gate, name);
    if (!result) {
      std::cerr << result.takeError();
      return 5;
    }
    e.applyLLVMOptimization(1, llvm::OptimizationLevel::O3, false);
    e.save(out_dir + "/" + name + ".ll");
    ++count;
  }
  std::cout << count << " operators exported (" << mode << ", w" << width << ")\n";
  return 0;
}
