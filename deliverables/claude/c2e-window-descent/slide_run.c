// For each starting x in [2,N], follow the shortcut orbit x_0=x, ..., until it reaches 1 (stop at first 1).
// A sliding window j is "ascending" iff b_j (odd steps among steps j..j+L-1) satisfies 3^b > 2^L, i.e. b >= bmin(L).
// Equivalent to x_{j+L} > x_j only up to the size condition (see c2e-note.md); here we use the exact b-criterion AND also report
// the direct comparison x_{j+L}>x_j. Records: longest run of consecutive ascending windows, smallest x attaining each new record.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
int main(int argc,char**argv){
  int L=atoi(argv[1]); u64 N=strtoull(argv[2],0,10);
  int bmin=0; { u128 p=1; int b=0; u128 q=((u128)1)<<L; while(p<q){p*=3;b++;} bmin=b; } // smallest b with 3^b >= 2^L; never equal
  int rec_b=0, rec_d=0; static unsigned char par[100000]; static u64 val[100000];
  for(u64 x=2;x<=N;x++){
    u64 y=x; int n=0; val[0]=y;
    while(y!=1 && n<99990){ if(y&1){par[n]=1;y=(3*y+1)>>1;} else {par[n]=0;y>>=1;} n++; val[n]=y; }
    if(y!=1) {printf("x=%llu did not reach 1 in cap\n",x);continue;}
    int cur=0,best=0,curd=0,bestd=0,s=0;
    for(int j=0;j+L<=n;j++){
      if(j==0){s=0;for(int i=0;i<L;i++)s+=par[i];} else {s+=par[j+L-1]-par[j-1];}
      if(s>=bmin){cur++;if(cur>best)best=cur;} else cur=0;
      if(val[j+L]>val[j]){curd++;if(curd>bestd)bestd=curd;} else curd=0;
    }
    if(best>rec_b){rec_b=best;printf("L=%d b-criterion record run=%d at x=%llu (orbit length %d)\n",L,best,x,n);fflush(stdout);}
    if(bestd>rec_d){rec_d=bestd;printf("L=%d direct x_{j+L}>x_j record run=%d at x=%llu\n",L,bestd,x);fflush(stdout);}
  }
  printf("L=%d N=%llu bmin=%d done; max b-run=%d, max direct run=%d\n",L,N,bmin,rec_b,rec_d);
}
