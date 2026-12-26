// Exact: for each k<=KMAX and m in 2..MMAX, the key set R_{k,m} = {(3^b mod 2^m, T^k r mod 2^m)}, r<2^k.
// Reports number of keys vs |<3> mod 2^m| * 2^m and the first k at which it is full.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned long long u64;
int main(int argc,char**argv){
  int KMAX=atoi(argv[1]), MMAX=atoi(argv[2]);
  int first[16]={0};
  static unsigned char seen[16][1<<16]; // key index = (b mod ord)*M + t, ord=2^(m-2) (m>=3), idx < 2^(2m-2) <= 2^14 for m<=8
  for(int k=1;k<=KMAX;k++){
    memset(seen,0,sizeof seen);
    u64 N=1ULL<<k;
    for(u64 r=0;r<N;r++){
      u64 x=r; int b=0;
      for(int i=0;i<k;i++){ if(x&1){b++; x=(3*x+1)>>1;} else x>>=1; }
      for(int m=3;m<=MMAX;m++){ u64 M=1ULL<<m; u64 ord=M>>2; seen[m][(b&(ord-1))*M+(x&(M-1))]=1; }
    }
    printf("k=%d",k);
    for(int m=3;m<=MMAX;m++){ u64 M=1ULL<<m; u64 tot=(M>>2)*M, c=0; for(u64 i=0;i<tot;i++) c+=seen[m][i];
      printf(" m%d:%llu/%llu",m,c,tot); if(c==tot&&!first[m]) first[m]=k; }
    printf("\n"); fflush(stdout);
  }
  for(int m=3;m<=MMAX;m++) printf("first full k for m=%d: %d\n",m,first[m]);
}
