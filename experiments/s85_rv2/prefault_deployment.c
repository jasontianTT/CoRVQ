#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
// Shared benchmark startup, before every backend and outside execution timers.
__attribute__((constructor))static void prefault_text(void){
 struct timespec a,b;clock_gettime(CLOCK_MONOTONIC,&a);FILE*f=fopen("/proc/self/maps","r");if(!f){perror("maps");exit(92);}char line[1024],perms[8];unsigned long begin,end;unsigned pages=0;volatile unsigned char value=0;
 while(fgets(line,sizeof(line),f))if(strstr(line,"/probe.elf")&&sscanf(line,"%lx-%lx %7s",&begin,&end,perms)==3&&strchr(perms,'x'))for(unsigned long p=begin;p<end;p+=4096){value^=*(volatile unsigned char*)p;++pages;}
 fclose(f);clock_gettime(CLOCK_MONOTONIC,&b);if(!pages){fprintf(stderr,"no executable pages\n");exit(93);}
 long long ns=(b.tv_sec-a.tv_sec)*1000000000LL+b.tv_nsec-a.tv_nsec;
 fprintf(stderr,"R12_EXECUTABLE_WARMUP pages=%u ns=%lld checksum=%u\n",pages,ns,(unsigned)value);
}
