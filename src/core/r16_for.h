#pragma once
#include <cstdlib>
#include <cstdint>
#include <utility>
#include <type_traits>
#include <vector>
#ifndef R10_K230
#include <omp.h>
#include <sched.h>
#endif

// Identical static contiguous partitions for all integrated backends. The
// requested team is enforced even for small work units; empty intervals are
// legal. There is no backend-specific threshold or dynamic work stealing.
struct R16For {
  unsigned num_threads;
  explicit R16For(unsigned threads) : num_threads(threads) {
#ifdef R10_K230
    if (threads != 1) std::abort();
#else
    if (threads != 1 && threads != 2 && threads != 4 && threads != 8) std::abort();
#endif
  }
  uint64_t GetIndex0(uint64_t size, unsigned thread) const { return size * thread / num_threads; }
  uint64_t GetIndex1(uint64_t size, unsigned thread) const { return size * (thread + 1) / num_threads; }
  template<class F> void RunRanges(uint64_t size, F&& f) const {
#ifndef R10_K230
    if (num_threads > 1) {
      #pragma omp parallel num_threads(num_threads)
      {
        unsigned workers = omp_get_num_threads(), thread = omp_get_thread_num();
        if (workers != num_threads) std::abort();
        f(workers, thread, GetIndex0(size, thread), GetIndex1(size, thread));
      }
      return;
    }
#endif
    f(1, 0, 0, size);
  }
  template<class F, class... A> void Run(uint64_t size, F&& f, A&&... args) const {
    RunRanges(size, [&](unsigned workers, unsigned thread, uint64_t begin, uint64_t end) {
      for (uint64_t i = begin; i < end; ++i) f(workers, thread, i, args...);
    });
  }
  template<class F, class Op, class... A>
  std::vector<typename std::decay_t<Op>::result_type> RunReduceP(uint64_t size, F&& f, Op&& op, A&&... args) const {
    std::vector<typename std::decay_t<Op>::result_type> partial(num_threads, 0);
    RunRanges(size, [&](unsigned workers, unsigned thread, uint64_t begin, uint64_t end) {
      typename std::decay_t<Op>::result_type value = 0;
      for (uint64_t i = begin; i < end; ++i) value = op(value, f(workers, thread, i, args...));
      partial[thread] = value;
    });
    return partial;
  }
  template<class F, class Op, class... A>
  typename std::decay_t<Op>::result_type RunReduce(uint64_t size, F&& f, Op&& op, A&&... args) const {
    auto partial = RunReduceP(size, std::forward<F>(f), op, args...);
    typename std::decay_t<Op>::result_type value = 0;
    for (auto p : partial) value = op(value, p);
    return value;
  }
};

inline void R16SetupThreads(unsigned threads) {
#ifndef R10_K230
  omp_set_dynamic(0);
  omp_set_max_active_levels(1);
  omp_set_num_threads(threads);
#else
  if (threads != 1) std::abort();
#endif
}

inline void R16Environment(unsigned threads, const char* boot, const char* stage) {
  struct Worker { unsigned count = 0; int cpu = -1; std::vector<int> affinity; };
  std::vector<Worker> workers(threads);
  R16For(threads).RunRanges(threads, [&](unsigned count, unsigned thread, uint64_t, uint64_t) {
    auto& w = workers[thread];
    w.count = count;
#ifndef R10_K230
    w.cpu = sched_getcpu();
    cpu_set_t set;
    CPU_ZERO(&set);
    if (sched_getaffinity(0, sizeof(set), &set) == 0)
      for (int i = 0; i < CPU_SETSIZE; ++i) if (CPU_ISSET(i, &set)) w.affinity.push_back(i);
#endif
  });
  printf("{\"schema\":\"r16-run-environment-v1\",\"boot_id\":\"%s\",\"stage\":\"%s\",\"requested_threads\":%u,\"workers\":[", boot, stage, threads);
  for (unsigned i = 0; i < workers.size(); ++i) {
    const auto& w = workers[i];
    if (i) printf(",");
    printf("{\"worker\":%u,\"actual_team_size\":%u,\"sampled_cpu\":", i, w.count);
    if (w.cpu < 0) printf("null"); else printf("%d", w.cpu);
    printf(",\"affinity\":");
    if (w.affinity.empty()) printf("null");
    else { printf("["); for (unsigned j=0;j<w.affinity.size();++j) printf("%s%d",j?",":"",w.affinity[j]); printf("]"); }
    printf("}");
  }
  printf("],\"migration_count\":null,\"migration_count_status\":\"not_measured_by_this_sampler\"}\n");
  fflush(stdout);
}
