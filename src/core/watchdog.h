#pragma once
#include <atomic>
#include <cstdint>
#include <pthread.h>
#include <time.h>
#include <unistd.h>
// One sleeping watchdog per autonomous job. It never schedules individual cells.
// POSIX alarm() did not fire on the admitted RT-Smart image; retain that failure.
struct R10Watchdog {
 std::atomic<int64_t> deadline{0};std::atomic<bool> stopping{false};pthread_t thread{};bool live=false;int expiry_fd=-1;int64_t hard_deadline=0;
 static int64_t Now(){timespec t{};if(clock_gettime(CLOCK_MONOTONIC,&t))_exit(125);return int64_t(t.tv_sec)*1000000000+t.tv_nsec;}
 static void* Poll(void* ptr){auto*w=static_cast<R10Watchdog*>(ptr);while(!w->stopping.load()){timespec t{1,0};nanosleep(&t,nullptr);auto d=w->deadline.load();auto now=Now();if((d&&now>=d)||(w->hard_deadline&&now>=w->hard_deadline)){if(w->expiry_fd>=0){write(w->expiry_fd,"WATCHDOG_EXPIRED\n",17);close(w->expiry_fd);}_exit(124);}}return nullptr;}
 bool Start(){live=pthread_create(&thread,nullptr,Poll,this)==0;return live;}
 void Arm(double seconds){deadline.store(Now()+int64_t(seconds*1000000000));}
 void Clear(){deadline.store(0);}
 ~R10Watchdog(){if(live){stopping.store(true);pthread_join(thread,nullptr);}}
};
