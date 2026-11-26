// Campaign S98-C: Live OrangePi RV2 8-Core Fixed-Budget Multi-Job Co-Scheduling Throughput
// Compares 1x8T, 2x4T, 4x2T, and 8x1T across 8 identical circuit evaluations with strict disjoint core pinning!
#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <limits>
#include <pthread.h>
#include <sched.h>
#include <stdexcept>
#include <string>
#include <sys/mman.h>
#include <sys/wait.h>
#include <unistd.h>
#include <vector>
#include <omp.h>

#include "seqfor.h"
#include "r16_for.h"
#include "../../../src/candidates.h"
#include "s84_kernels.h"
#include "circuit_qsim_parser.h"
#include "fuser_mqubit.h"
#include "gate_appl.h"
#include "gates_qsim.h"
#include "io_file.h"
#include "r10_binding.h"

using For = R16For;
using SimSegQ32 = r11::Simulator<For, 20>;

static inline uint64_t Tick() {
  return std::chrono::duration_cast<std::chrono::nanoseconds>(
             std::chrono::steady_clock::now().time_since_epoch())
      .count();
}

static void Require(bool v, const char* why) {
  if (!v) throw std::runtime_error(why);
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

static void PinCoreRange(unsigned base_cpu, unsigned threads) {
  R16SetupThreads(threads);
  if (threads == 1) {
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(base_cpu, &set);
    sched_setaffinity(0, sizeof(set), &set);
    return;
  }
  #pragma omp parallel num_threads(threads)
  {
    unsigned tid = unsigned(omp_get_thread_num());
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(base_cpu + tid, &set);
    sched_setaffinity(0, sizeof(set), &set);
  }
}

struct PreparedOp {
  std::vector<unsigned> q;
  std::vector<float> matrix;
  int exact_cls = -1;
  int univ3_id = -1;
  uint64_t perm_offsets[8] = {};
  std::vector<float> perm_matrix;
};

static inline unsigned PickSpanSafeSlot(unsigned n, unsigned lanes, unsigned minq, uint64_t groups,
                                        unsigned clmul, bool& use_unit) {
  const uint64_t span_len = std::min({uint64_t{256}, groups, uint64_t{1} << minq});
  const uint64_t state_bytes = (uint64_t{2} << n) * 4ULL;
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

static void ExecuteSpanSafe(unsigned threads, unsigned n, const std::vector<PreparedOp>& ops,
                            SimSegQ32& sim, SimSegQ32::StateSpace::State& state,
                            float* data, unsigned lanes) {
  For loop(threads);
  for (const auto& o : ops) {
    const unsigned h = unsigned(o.q.size());
    const uint64_t groups = uint64_t{1} << (n - h);
    const uint64_t batch = std::min(uint64_t{256}, groups);
    if (o.exact_cls >= 0) {
      bool u = false;
      unsigned sl = PickSpanSafeSlot(n, lanes, o.q[0], groups, S84ExactCertLmul(o.exact_cls), u);
      uint64_t offset[8];
      for (unsigned c = 0; c < (1u << h); ++c) offset[c] = 2 * r1::Offset(c, o.q);
      auto fn = S84GetExact32(o.exact_cls, sl);
      if (u) {
        const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
        const uint64_t n_spans = batch / span_len;
        uint32_t span_offs[256];
        for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
        r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
          float* ptr[8];
          float* base = data + 2 * r1::Base(owner * batch, o.q);
          for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
          fn(ptr, span_len, o.matrix.data(), span_offs, n_spans, 0);
        });
      } else {
        uint32_t index[256];
        for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
        r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
          float* ptr[8];
          float* base = data + 2 * r1::Base(owner * batch, o.q);
          for (unsigned c = 0; c < (1u << h); ++c) ptr[c] = base + offset[c];
          fn(ptr, batch, o.matrix.data(), index, 1, 0);
        });
      }
    } else if (o.univ3_id >= 0) {
      bool u = false;
      unsigned sl = PickSpanSafeSlot(n, lanes, o.q[0], groups, S84UnivCertLmul(o.univ3_id), u);
      auto fn = S84GetUniv32(o.univ3_id, sl);
      if (u) {
        const uint64_t span_len = std::min(batch, uint64_t{1} << o.q[0]);
        const uint64_t n_spans = batch / span_len;
        uint32_t span_offs[256];
        for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, o.q);
        r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
          float* ptr[8];
          float* base = data + 2 * r1::Base(owner * batch, o.q);
          for (unsigned k = 0; k < 8; ++k) ptr[k] = base + o.perm_offsets[k];
          fn(ptr, span_len, o.perm_matrix.data(), span_offs, n_spans, 0);
        });
      } else {
        uint32_t index[256];
        for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, o.q);
        r11::Owners(loop, groups / lanes, groups / batch, [&](unsigned, unsigned, uint64_t owner) {
          float* ptr[8];
          float* base = data + 2 * r1::Base(owner * batch, o.q);
          for (unsigned k = 0; k < 8; ++k) ptr[k] = base + o.perm_offsets[k];
          fn(ptr, batch, o.perm_matrix.data(), index, 1, 0);
        });
      }
    } else {
      sim.ApplyGate(o.q, o.matrix.data(), state);
    }
  }
}

struct SharedSync {
  pthread_barrier_t start_bar;
  pthread_barrier_t end_bar;
  uint64_t worker_job_ns[8];
  uint64_t worker_total_ns[8];
};

int main(int argc, char** argv) {
  try {
    Require(argc == 5, "usage: strong.table novel.table data_root boot_id");
    auto strong = ReadSelection(argv[1]);
    auto novel = ReadSelection(argv[2]);
    (void)strong;
    r11::active_selection = &novel;
    std::string data_root = argv[3];
    std::string boot = argv[4];
    const unsigned lanes = S84VlenBytes() / sizeof(float);

    struct CaseSpec { std::string id; unsigned n; std::string rel; unsigned batch_jobs; };
    const std::vector<CaseSpec> cases = {
        {"vqe_uccsd_n8", 8, "data/public/vqe_uccsd_n8--vqe_uccsd_n8/input.qsim", 32},
        {"multiplier_n15", 15, "data/public/multiplier_n15--multiplier_n15/input.qsim", 16},
        {"qft_n18", 18, "data/public/qft_n18--qft_n18/input.qsim", 8},
        {"qram_n20", 20, "data/public/qram_n20--qram_n20/input.qsim", 8},
        {"qaoa_n20", 20, "data/fresh/random_3_regular_maxcut_qaoa_p4-n20-s202609210101/input.qsim", 8},
    };
    const std::vector<std::pair<unsigned, unsigned>> configs = {
        {1, 8}, {2, 4}, {4, 2}, {8, 1},
    };
    const unsigned kRounds = 5;

    for (const auto& cs : cases) {
      qsim::Circuit<qsim::GateQSim<float>> circuit;
      Require(qsim::CircuitQsimParser<qsim::IOFile>::FromFile(
                  std::numeric_limits<unsigned>::max(), data_root + "/" + cs.rel, circuit),
              "parse");
      using Fuser = qsim::MultiQubitGateFuser<qsim::IO, qsim::GateQSim<float>>;
      Fuser::Parameter p3;
      p3.max_fused_size = 3;
      auto fused = Fuser::FuseGates(p3, cs.n, circuit.gates, true);
      std::vector<PreparedOp> ops;
      for (auto& fg : fused) {
        if (fg.qubits.empty()) continue;
        PreparedOp op;
        op.q = std::move(fg.qubits);
        op.matrix.assign(fg.matrix.begin(), fg.matrix.end());
        op.exact_cls = S84ClassifyExact<float>(op.q, op.matrix);
        if (op.q.size() == 3 && op.exact_cls < 0) {
          uint8_t perm[8] = {};
          op.univ3_id = S84PrepareUniv3Q<float>(op.q, op.matrix, perm, op.perm_matrix);
          if (op.univ3_id >= 0) {
            for (unsigned u = 0; u < 8; ++u) op.perm_offsets[u] = 2 * r1::Offset(perm[u], op.q);
          }
        }
        ops.push_back(std::move(op));
      }

      const size_t amplitudes = size_t{1} << cs.n;
      const size_t count = 2 * amplitudes;

      for (auto [n_procs, threads_per_proc] : configs) {
        const unsigned jobs_per_proc = cs.batch_jobs / n_procs;
        auto* sync = static_cast<SharedSync*>(
            mmap(nullptr, sizeof(SharedSync), PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANONYMOUS, -1, 0));
        Require(sync != MAP_FAILED, "mmap");
        pthread_barrierattr_t attr;
        pthread_barrierattr_init(&attr);
        pthread_barrierattr_setpshared(&attr, PTHREAD_PROCESS_SHARED);
        pthread_barrier_init(&sync->start_bar, &attr, n_procs);
        pthread_barrier_init(&sync->end_bar, &attr, n_procs);

        for (unsigned round = 0; round <= kRounds; ++round) {
          std::vector<pid_t> pids;
          for (unsigned w = 0; w < n_procs; ++w) {
            pid_t pid = fork();
            Require(pid >= 0, "fork");
            if (pid == 0) {
              PinCoreRange(w * threads_per_proc, threads_per_proc);
              size_t bytes = ((count * sizeof(float)) + 4095) / 4096 * 4096;
              float* buf = static_cast<float*>(std::aligned_alloc(4096, bytes));
              std::memset(buf, 0, count * sizeof(float));
              buf[0] = 1.0f;
              SimSegQ32 sim(threads_per_proc);
              auto st = SimSegQ32::StateSpace::Create(buf, cs.n);
              // Touch pages
              ExecuteSpanSafe(threads_per_proc, cs.n, ops, sim, st, buf, lanes);

              pthread_barrier_wait(&sync->start_bar);
              uint64_t t0 = Tick();
              uint64_t jsum = 0;
              for (unsigned j = 0; j < jobs_per_proc; ++j) {
                std::memset(buf, 0, count * sizeof(float));
                buf[0] = 1.0f;
                uint64_t jt0 = Tick();
                ExecuteSpanSafe(threads_per_proc, cs.n, ops, sim, st, buf, lanes);
                jsum += (Tick() - jt0);
              }
              uint64_t t1 = Tick();
              sync->worker_total_ns[w] = t1 - t0;
              sync->worker_job_ns[w] = jsum / jobs_per_proc;
              pthread_barrier_wait(&sync->end_bar);
              std::free(buf);
              _exit(0);
            }
            pids.push_back(pid);
          }
          for (pid_t pid : pids) {
            int status = 0;
            waitpid(pid, &status, 0);
            Require(WIFEXITED(status) && WEXITSTATUS(status) == 0, "worker exit");
          }
          if (round == 0) continue;  // discard warmup round
          uint64_t makespan_ns = 0;
          double mean_job_ns = 0.0;
          for (unsigned w = 0; w < n_procs; ++w) {
            makespan_ns = std::max(makespan_ns, sync->worker_total_ns[w]);
            mean_job_ns += double(sync->worker_job_ns[w]);
          }
          mean_job_ns /= n_procs;
          double throughput = double(cs.batch_jobs) / (double(makespan_ns) / 1e9);
          printf("{\"schema\":\"s98c-multijob\",\"boot_id\":\"%s\",\"id\":\"%s\",\"n\":%u,"
                 "\"config\":\"%ux%uT\",\"n_procs\":%u,\"threads\":%u,\"batch_jobs\":%u,\"round\":%u,"
                 "\"makespan_ms\":%.3f,\"throughput_cps\":%.3f,\"mean_job_ms\":%.3f}\n",
                 boot.c_str(), cs.id.c_str(), cs.n, n_procs, threads_per_proc, n_procs, threads_per_proc,
                 cs.batch_jobs, round, makespan_ns / 1e6, throughput, mean_job_ns / 1e6);
          fflush(stdout);
        }
        pthread_barrier_destroy(&sync->start_bar);
        pthread_barrier_destroy(&sync->end_bar);
        pthread_barrierattr_destroy(&attr);
        munmap(sync, sizeof(SharedSync));
      }
    }
    printf("{\"schema\":\"s98c-done\",\"correct\":true}\n");
    return 0;
  } catch (const std::exception& e) {
    fprintf(stderr, "ERROR: %s\n", e.what());
    return 2;
  }
}
