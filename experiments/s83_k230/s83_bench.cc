#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <limits>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>

#include "seqfor.h"
#include "r16_for.h"
#include "candidates.h"
#include "s83_kernels.h"
#include "s83_cast_dispatch.h"
#include "circuit_qsim_parser.h"
#include "fuser_mqubit.h"
#include "gate_appl.h"
#include "gates_qsim.h"
#include "io_file.h"
#include "r10_binding.h"
#include "simulator_basic.h"

using For = R16For;
using Basic = qsim::SimulatorBasic<qsim::SequentialFor, float>;
using Sim = r11::Simulator<For, 20>;
using Gate = qsim::GateQSim<float>;

static inline uint64_t Tick() {
  return std::chrono::duration_cast<std::chrono::nanoseconds>(
             std::chrono::steady_clock::now().time_since_epoch())
      .count();
}

static inline void ReadCounters(uint64_t& cyc, uint64_t& ins) {
  asm volatile("rdcycle %0\n\trdinstret %1" : "=r"(cyc), "=r"(ins) :: "memory");
}

static void Require(bool value, const char* why) {
  if (!value) throw std::runtime_error(why);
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

__attribute__((noinline)) static void Pack(float* d, const float* s, size_t amplitudes, unsigned lanes) {
  for (size_t i = 0; i < amplitudes; ++i) {
    size_t j = i / lanes * 2 * lanes + i % lanes;
    d[j] = s[2 * i];
    d[j + lanes] = s[2 * i + 1];
  }
}

__attribute__((noinline)) static void Unpack(float* d, const float* s, size_t amplitudes, unsigned lanes) {
  for (size_t i = 0; i < amplitudes; ++i) {
    size_t j = i / lanes * 2 * lanes + i % lanes;
    d[2 * i] = s[j];
    d[2 * i + 1] = s[j + lanes];
  }
}

struct Op {
  unsigned op_id;
  int cls;
  std::vector<unsigned> q;
  std::vector<float> matrix;
};

struct Program {
  unsigned n = 0, fusion = 0;
  int case_idx = -1;
  std::vector<Op> ops;
  double rebuild_error = 0.0;
};

static Program ReadProgram(const std::string& path) {
  std::ifstream f(path);
  std::string magic;
  unsigned count = 0;
  Program p;
  f >> magic >> p.n >> p.fusion >> p.case_idx >> count;
  Require(magic == "S83PROGv1" && p.n >= 8 && p.n <= 20 && p.fusion >= 1 && p.fusion <= 4 && count > 0,
          "program header");
  for (unsigned i = 0; i < count; ++i) {
    Op op;
    unsigned h = 0;
    f >> op.op_id >> op.cls >> h;
    Require(h >= 1 && h <= 4 && op.cls >= -1 && op.cls < S81NumClasses, "op header");
    op.q.resize(h);
    for (auto& q : op.q) {
      f >> q;
      Require(q < p.n, "target range");
    }
    op.matrix.resize(2u << (2 * h));
    for (auto& v : op.matrix) {
      uint32_t u = 0;
      f >> u;
      std::memcpy(&v, &u, 4);
    }
    S81Validate(op.cls, op.matrix);
    p.ops.push_back(std::move(op));
  }
  Require(bool(f), "program truncated");
  std::string extra;
  Require(!(f >> extra), "program trailing");
  return p;
}

static void VerifyRebuildAndOnlineClassifier(Program& p, const qsim::Circuit<Gate>& c) {
  using Fuser = qsim::MultiQubitGateFuser<qsim::IO, Gate>;
  Fuser::Parameter parameter;
  parameter.max_fused_size = p.fusion;
  auto gates = Fuser::FuseGates(parameter, p.n, c.gates, true);
  Require(gates.size() == p.ops.size(), "fused count mismatch");
  for (unsigned i = 0; i < gates.size(); ++i) {
    const auto& g = gates[i];
    const auto& o = p.ops[i];
    Require(g.qubits == o.q && g.matrix.size() == o.matrix.size(), "fused targets mismatch");
    for (unsigned j = 0; j < g.matrix.size(); ++j) {
      double e = std::abs(double(g.matrix[j]) - double(o.matrix[j]));
      Require(std::isfinite(e) && e <= 1e-6, "fusion numeric mismatch");
      p.rebuild_error = std::max(p.rebuild_error, e);
    }
    int online_cls = S83ClassifyOnline(o.q, o.matrix);
    Require(online_cls == o.cls, "online classifier mismatch");
  }
}

static void BenchmarkOnlinePrep(const std::string& boot, const std::string& cid, unsigned n,
                                unsigned fusion, const std::string& qsim_path,
                                const Program& expected_prog) {
  using Fuser = qsim::MultiQubitGateFuser<qsim::IO, Gate>;
  std::vector<uint64_t> v_parse, v_fuse, v_cls, v_tot, v_cyc, v_ins;
  unsigned raw_gates = 0, fused_ops = 0;
  int checksum = 0;
  for (unsigned rep = 0; rep < 6; ++rep) {
    uint64_t c0 = 0, i0 = 0, c1 = 0, i1 = 0;
    uint64_t t0 = Tick();
    ReadCounters(c0, i0);
    qsim::Circuit<Gate> circuit;
    Require(qsim::CircuitQsimParser<qsim::IOFile>::FromFile(
                std::numeric_limits<unsigned>::max(), qsim_path, circuit) &&
                circuit.num_qubits == n,
            "prep qsim parse");
    uint64_t t1 = Tick();
    Fuser::Parameter parameter;
    parameter.max_fused_size = fusion;
    auto gates = Fuser::FuseGates(parameter, n, circuit.gates, true);
    uint64_t t2 = Tick();
    Require(gates.size() == expected_prog.ops.size(), "prep fused size");
    for (size_t i = 0; i < gates.size(); ++i) {
      int cls = S83ClassifyOnline(gates[i].qubits, gates[i].matrix);
      checksum ^= (cls + 31 * int(i));
    }
    ReadCounters(c1, i1);
    uint64_t t3 = Tick();
    raw_gates = unsigned(circuit.gates.size());
    fused_ops = unsigned(gates.size());
    if (rep > 0) {  // drop first cold-cache rep, keep 5 warm reps
      v_parse.push_back(t1 - t0);
      v_fuse.push_back(t2 - t1);
      v_cls.push_back(t3 - t2);
      v_tot.push_back(t3 - t0);
      v_cyc.push_back(c1 - c0);
      v_ins.push_back(i1 - i0);
    }
  }
  auto med = [](std::vector<uint64_t> v) {
    std::sort(v.begin(), v.end());
    return v[v.size() / 2];
  };
  printf("{\"schema\":\"s83-prep\",\"boot_id\":\"%s\",\"id\":\"%s\",\"n\":%u,\"fusion\":%u,\"raw_gates\":%u,\"fused_ops\":%u,\"parse_ns\":%llu,\"fuse_ns\":%llu,\"classify_ns\":%llu,\"total_prep_ns\":%llu,\"prep_cycles\":%llu,\"prep_instret\":%llu,\"checksum\":%d}\n",
         boot.c_str(), cid.c_str(), n, fusion, raw_gates, fused_ops,
         (unsigned long long)med(v_parse), (unsigned long long)med(v_fuse),
         (unsigned long long)med(v_cls), (unsigned long long)med(v_tot),
         (unsigned long long)med(v_cyc), (unsigned long long)med(v_ins), checksum);
  fflush(stdout);
}

template <class Loop>
static void ApplyIndexed(const Loop& loop, unsigned n, const std::vector<unsigned>& q,
                         float* s, const float* m, int cls, unsigned slot) {
  const uint64_t groups = uint64_t{1} << (n - q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  uint32_t index[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < batch; ++j) index[j] = 8 * r1::Base(j, q);
  for (unsigned c = 0; c < (1u << q.size()); ++c) offset[c] = 2 * r1::Offset(c, q);
  auto fn = S81Get(cls, slot);
  r11::Owners(loop, groups / pt_r1_vlmax(), groups / batch,
              [&](unsigned, unsigned, uint64_t owner) {
                float* ptr[16];
                float* base = s + 2 * r1::Base(owner * batch, q);
                for (unsigned c = 0; c < (1u << q.size()); ++c) ptr[c] = base + offset[c];
                fn(ptr, batch, m, index, 1, 0);
              });
}

template <class Loop>
static void ApplyUnit(const Loop& loop, unsigned n, const std::vector<unsigned>& q,
                      float* s, const float* m, int cls, unsigned slot) {
  const uint64_t groups = uint64_t{1} << (n - q.size());
  const uint64_t batch = std::min(uint64_t{256}, groups);
  const uint64_t span = uint64_t{1} << q[0];
  const uint64_t span_len = std::min(batch, span);
  const uint64_t n_spans = batch / span_len;
  uint32_t span_offs[256];
  uint64_t offset[16];
  for (unsigned j = 0; j < n_spans; ++j) span_offs[j] = 8 * r1::Base(j * span_len, q);
  for (unsigned c = 0; c < (1u << q.size()); ++c) offset[c] = 2 * r1::Offset(c, q);
  auto fn = S81Get(cls, slot);
  r11::Owners(loop, groups / pt_r1_vlmax(), groups / batch,
              [&](unsigned, unsigned, uint64_t owner) {
                float* ptr[16];
                float* base = s + 2 * r1::Base(owner * batch, q);
                for (unsigned c = 0; c < (1u << q.size()); ++c) ptr[c] = base + offset[c];
                fn(ptr, span_len, m, span_offs, n_spans, 0);
              });
}

static const char* ModeNames[] = {
    "segq",                 // 0
    "component_m1",         // 1
    "corvq_fixed",          // 2
    "corvq_fixed_sham",     // 3
    "corvq_span_ge3",       // 4
    "corvq_span_ge2",       // 5
    "corvq_span_safe",      // 6
    "corvq_span_safe_sham", // 7
    "adapted_cast",         // 8
    "adapted_cast_sham",    // 9
};
static constexpr unsigned kNumModes = 10;
static inline bool IsPacked(unsigned mode) { return mode == 8 || mode == 9; }

__attribute__((noinline)) static void ExecuteProgram(unsigned mode, unsigned n, const Program& p,
                                                     Sim& sim, Sim::StateSpace::State& state, float* data) {
  For loop(1);
  if (IsPacked(mode)) {
    for (const auto& o : p.ops) {
      uint64_t tasks = (uint64_t{1} << (n - o.q.size())) / 4;
      auto kernel = S83GetCast(p.case_idx, o.op_id);
      loop.RunRanges(tasks, [&](unsigned, unsigned, uint64_t begin, uint64_t end) {
        if (begin == end) return;
        void* args[] = {data, &begin, &end, const_cast<float*>(o.matrix.data())};
        kernel(args);
      });
    }
    return;
  }
  for (const auto& o : p.ops) {
    if (mode == 0 || o.cls < 0) {
      sim.ApplyGate(o.q, o.matrix.data(), state);
      continue;
    }
    const unsigned minq = o.q[0];
    const unsigned clmul = S81CertLmul(o.cls);
    const uint64_t groups = uint64_t{1} << (n - o.q.size());
    const uint64_t span_len = std::min(std::min(uint64_t{256}, groups), uint64_t{1} << minq);

    if (mode == 1) {
      ApplyIndexed(loop, n, o.q, data, o.matrix.data(), o.cls, 0);
    } else if (mode == 2 || mode == 3) {
      ApplyIndexed(loop, n, o.q, data, o.matrix.data(), o.cls, 1);
    } else if (mode == 4) {
      if (minq >= 3 && span_len >= 8) {
        unsigned slot = (clmul == 4 && span_len >= 16) ? 4 : 3;
        ApplyUnit(loop, n, o.q, data, o.matrix.data(), o.cls, slot);
      } else {
        ApplyIndexed(loop, n, o.q, data, o.matrix.data(), o.cls, 1);
      }
    } else if (mode == 5) {
      if (minq >= 2 && span_len >= 4) {
        unsigned slot = (clmul == 4 && span_len >= 16) ? 4 : (span_len >= 8 ? 3 : 2);
        ApplyUnit(loop, n, o.q, data, o.matrix.data(), o.cls, slot);
      } else {
        ApplyIndexed(loop, n, o.q, data, o.matrix.data(), o.cls, 1);
      }
    } else if (mode == 6 || mode == 7) {
      if (n >= 16 && minq == 3) {
        ApplyIndexed(loop, n, o.q, data, o.matrix.data(), o.cls, 1);
      } else if (minq >= 2 && span_len >= 4) {
        unsigned slot = (clmul == 4 && span_len >= 16) ? 4 : (span_len >= 8 ? 3 : 2);
        ApplyUnit(loop, n, o.q, data, o.matrix.data(), o.cls, slot);
      } else {
        ApplyIndexed(loop, n, o.q, data, o.matrix.data(), o.cls, 1);
      }
    } else {
      throw std::runtime_error("unknown mode");
    }
  }
}

struct PairSpec {
  unsigned id, left, right;
};

int main(int argc, char** argv) {
  try {
    Require(argc == 7, "usage: strong.table novel.table plan.txt data_root verify|measure boot_id");
    auto strong = ReadSelection(argv[1]);
    auto novel = ReadSelection(argv[2]);
    (void)strong;
    r11::active_selection = &novel;
    std::string plan_path = argv[3];
    std::string data_root = argv[4];
    std::string action = argv[5];
    std::string boot = argv[6];
    Require(action == "verify" || action == "measure", "action");

    std::ifstream pf(plan_path);
    std::string tok;
    unsigned ncases = 0, blocks = 0, warmups = 0;
    pf >> tok >> ncases >> blocks >> warmups;
    Require(tok == "S83PLANv1" && ncases > 0 && blocks > 0, "plan header");

    unsigned total_admissions = 0, total_obs = 0;
    for (unsigned ci = 0; ci < ncases; ++ci) {
      std::string cid, qsim_rel, prog_rel;
      unsigned n = 0, fusion = 0, npairs = 0;
      pf >> tok >> cid >> n >> fusion >> qsim_rel >> prog_rel >> npairs;
      Require(tok == "CASE" && n >= 8 && n <= 20 && npairs > 0, "case header");
      std::vector<PairSpec> pairs;
      std::set<unsigned> used_modes;
      for (unsigned pi = 0; pi < npairs; ++pi) {
        PairSpec ps;
        pf >> tok >> ps.id >> ps.left >> ps.right;
        Require(tok == "PAIR" && ps.id == pi && ps.left < kNumModes && ps.right < kNumModes, "pair spec");
        pairs.push_back(ps);
        used_modes.insert(ps.left);
        used_modes.insert(ps.right);
      }

      Program prog = ReadProgram(data_root + "/" + prog_rel);
      Require(prog.n == n && prog.fusion == fusion, "program binding");

      const size_t amplitudes = size_t{1} << n;
      const size_t count = 2 * amplitudes;
      std::vector<float> initial(count, 0.0f), normal(count, 0.0f);
      Basic basic(1);
      Basic::StateSpace ss(1);
      auto ref = ss.Create(n);

      if (qsim_rel != "NONE") {
        qsim::Circuit<Gate> circuit;
        Require(qsim::CircuitQsimParser<qsim::IOFile>::FromFile(
                    std::numeric_limits<unsigned>::max(), data_root + "/" + qsim_rel, circuit) &&
                    circuit.num_qubits == n,
                "qsim parse");
        VerifyRebuildAndOnlineClassifier(prog, circuit);
        initial[0] = 1.0f;
        std::copy(initial.begin(), initial.end(), ref.get());
        for (const auto& gate : circuit.gates) qsim::ApplyGate(basic, gate, ref);
      } else {
        double norm2 = 0.0;
        for (size_t i = 0; i < amplitudes; ++i) {
          float re = std::cos(0.173f * float(i % 1021) + 0.31f);
          float im = std::sin(0.239f * float(i % 997) + 0.19f);
          initial[2 * i] = re;
          initial[2 * i + 1] = im;
          norm2 += double(re) * re + double(im) * im;
        }
        float inv = float(1.0 / std::sqrt(norm2));
        for (auto& v : initial) v *= inv;
        std::copy(initial.begin(), initial.end(), ref.get());
        for (const auto& o : prog.ops) basic.ApplyGate(o.q, o.matrix.data(), ref);
      }

      size_t bytes = ((count + 2048) * 4 + 4095) / 4096 * 4096;
      float* raw = static_cast<float*>(std::aligned_alloc(4096, bytes));
      if (!raw) throw std::bad_alloc();
      std::fill(raw, raw + count + 2048, 12345.25f);
      float* data = raw + 1024;
      Sim sim(1);
      auto state = Sim::StateSpace::Create(data, n);

      auto check = [&](unsigned m) {
        if (IsPacked(m)) Unpack(normal.data(), data, amplitudes, 4);
        else std::copy(data, data + count, normal.begin());
        double worst = 0.0;
        bool good = true;
        const float* rptr = ref.get();
        for (size_t i = 0; i < count; ++i) {
          double e = std::abs(double(normal[i]) - double(rptr[i]));
          good = good && std::isfinite(e) && e <= 3e-5;
          if (e > worst) worst = e;
        }
        for (size_t i = 0; i < 1024; ++i)
          good = good && raw[i] == 12345.25f && raw[count + 1024 + i] == 12345.25f;
        return std::make_pair(good, worst);
      };

      for (unsigned m : used_modes) {
        if (IsPacked(m)) Pack(data, initial.data(), amplitudes, 4);
        else std::copy(initial.begin(), initial.end(), data);
        ExecuteProgram(m, n, prog, sim, state, data);
        auto res = check(m);
        printf("{\"schema\":\"s83-admission\",\"id\":\"%s\",\"n\":%u,\"fusion\":%u,\"mode\":\"%s\",\"ops\":%zu,\"rebuild_err\":%.17g,\"correct\":%s,\"error\":%.17g}\n",
               cid.c_str(), n, fusion, ModeNames[m], prog.ops.size(), prog.rebuild_error,
               res.first ? "true" : "false", res.second);
        fflush(stdout);
        ++total_admissions;
        if (!res.first) {
          std::free(raw);
          return 3;
        }
      }

      if (action == "measure") {
        if (qsim_rel != "NONE") {
          BenchmarkOnlinePrep(boot, cid, n, fusion, data_root + "/" + qsim_rel, prog);
        }
        for (unsigned m : used_modes) {
          for (unsigned w = 0; w < warmups; ++w) {
            if (IsPacked(m)) Pack(data, initial.data(), amplitudes, 4);
            else std::copy(initial.begin(), initial.end(), data);
            ExecuteProgram(m, n, prog, sim, state, data);
            Require(check(m).first, "warmup check");
          }
        }
        for (unsigned b = 0; b < blocks; ++b) {
          for (const auto& ps : pairs) {
            for (unsigned pos = 0; pos < 4; ++pos) {
              unsigned m = (pos == 0 || pos == 3) ? ps.left : ps.right;
              if (!IsPacked(m)) std::copy(initial.begin(), initial.end(), data);
              uint64_t c0 = 0, i0 = 0, c1 = 0, i1 = 0;
              auto t_a = Tick();
              if (IsPacked(m)) Pack(data, initial.data(), amplitudes, 4);
              auto t_b = Tick();
              ReadCounters(c0, i0);
              ExecuteProgram(m, n, prog, sim, state, data);
              ReadCounters(c1, i1);
              auto t_c = Tick();
              if (IsPacked(m)) Unpack(normal.data(), data, amplitudes, 4);
              auto t_d = Tick();

              double worst = 0.0;
              bool good = true;
              const float* cmp_ptr = IsPacked(m) ? normal.data() : data;
              const float* rptr = ref.get();
              for (size_t i = 0; i < count; ++i) {
                double e = std::abs(double(cmp_ptr[i]) - double(rptr[i]));
                good = good && std::isfinite(e) && e <= 3e-5;
                if (e > worst) worst = e;
              }
              for (size_t i = 0; i < 1024; ++i)
                good = good && raw[i] == 12345.25f && raw[count + 1024 + i] == 12345.25f;

              uint64_t exec_ns = t_c - t_b;
              uint64_t pack_ns = IsPacked(m) ? (t_b - t_a) : 0;
              uint64_t unpack_ns = IsPacked(m) ? (t_d - t_c) : 0;
              uint64_t conv_ns = exec_ns + pack_ns + unpack_ns;
              uint64_t d_cyc = c1 - c0;
              uint64_t d_ins = i1 - i0;
              printf("{\"schema\":\"s83-obs\",\"boot_id\":\"%s\",\"id\":\"%s\",\"n\":%u,\"fusion\":%u,\"pair\":%u,\"left\":\"%s\",\"right\":\"%s\",\"mode\":\"%s\",\"block\":%u,\"position\":%u,\"execute_ns\":%llu,\"pack_ns\":%llu,\"unpack_ns\":%llu,\"with_conversion_ns\":%llu,\"cycles\":%llu,\"instret\":%llu,\"correct\":%s,\"error\":%.17g}\n",
                     boot.c_str(), cid.c_str(), n, fusion, ps.id, ModeNames[ps.left], ModeNames[ps.right],
                     ModeNames[m], b, pos,
                     (unsigned long long)exec_ns, (unsigned long long)pack_ns,
                     (unsigned long long)unpack_ns, (unsigned long long)conv_ns,
                     (unsigned long long)d_cyc, (unsigned long long)d_ins,
                     good ? "true" : "false", worst);
              fflush(stdout);
              ++total_obs;
              if (!good) {
                std::free(raw);
                return 3;
              }
            }
          }
        }
      }
      std::free(raw);
    }
    printf("{\"schema\":\"s83-summary\",\"cases\":%u,\"admissions\":%u,\"observations\":%u,\"correct\":true}\n",
           ncases, total_admissions, total_obs);
    fflush(stdout);
    return 0;
  } catch (const std::exception& e) {
    fprintf(stderr, "ERROR: %s\n", e.what());
    return 2;
  }
}
