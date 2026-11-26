#define main S98BBenchMain
#include "s98b_dynamic_bench.cc"
#undef main
#include "watchdog.h"
#include <fcntl.h>
#include <unistd.h>

int main(int argc, char** argv) {
  if (argc != 7) return 2;
  std::string d = argv[6];
  if (!freopen((d + "/raw.jsonl").c_str(), "w", stdout) ||
      !freopen((d + "/stderr.log").c_str(), "w", stderr))
    return 3;
  R10Watchdog w;
  w.expiry_fd = open((d + "/WATCHDOG.txt").c_str(), O_WRONLY | O_CREAT | O_EXCL, 0600);
  w.hard_deadline = R10Watchdog::Now() + int64_t(7200) * 1000000000;
  if (!w.Start()) return 4;
  w.Arm(7200);
  std::ofstream(d + "/STARTED") << "STARTED\n";
  int rc = S98BBenchMain(6, argv);
  w.Clear();
  fflush(stdout);
  fflush(stderr);
  std::ofstream(d + "/EXIT") << rc << "\n";
  return rc;
}
