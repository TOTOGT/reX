/* Exact: shortcut map T (x/2 even, (3x+1)/2 odd). For each bit length n in [NMIN,NMAX] and every x of that length,
   max over L of (odd steps among x_0..x_{L-1}) - L/2, stopping when the orbit reaches 1 (after that excess oscillates by 1/2 only;
   the value at reaching 1 is included, plus the two following steps 1->2->1 which cannot raise the max beyond +1/2: handled by running 2 extra steps).
   Prints argmax, L, E(n), E/n. uint64 arithmetic, overflow asserted. Usage: window_excess NMIN NMAX */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(int c,char**v){int a=atoi(v[1]),b=atoi(v[2]);
 for(int n=a;n<=b;n++){uint64_t lo=1ULL<<(n-1),hi=1ULL<<n;long best2=-1000000;uint64_t bx=0;int bL=0;
  #pragma omp parallel
  {long lb=-1000000;uint64_t lx=0;int lL=0;
   #pragma omp for schedule(static,4096)
   for(uint64_t x=lo;x<hi;x++){unsigned __int128 y=x;int L=0,odd=0;int extra=2;
    while(1){int o=y&1;odd+=o;L++;long e2=2L*odd-L;if(e2>lb){lb=e2;lx=x;lL=L;}
     if(o){y=(3*y+1)>>1; if(y>((unsigned __int128)1<<120)){fprintf(stderr,"ovf\n");exit(1);}} else y>>=1;
     if(y==1){ if(extra--==0)break; } }}
   #pragma omp critical
   {if(lb>best2||(lb==best2&&lx<bx)){best2=lb;bx=lx;bL=lL;}}
  }
  printf("n=%2d  argmax x=%8llu  L=%3d  max excess=%6.1f  excess/n=%.3f\n",n,(unsigned long long)bx,bL,best2/2.0,best2/2.0/n);fflush(stdout);}
}
