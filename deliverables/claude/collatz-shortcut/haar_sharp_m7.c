// claude 2027-01-01: B1 sharpness numeric check, m given (default 7), not a Lean proof.
// Rows (3^b mod 2^m, t); cols (c1,c2) in Z_{2^m}^2; entry 1 iff (t+3^b c1) mod 2^m == c2.
// Rank of M*R mod P (R random 2^(2m) x W, entries mod P) <= rank(M mod P) <= rank_Q(M) <= (4^m+20)/6.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef uint64_t u64; typedef uint32_t u32;
static const u64 P=2147483647ULL;
static u64 pw(u64 a,u64 e){u64 r=1;a%=P;while(e){if(e&1)r=r*a%P;a=a*a%P;e>>=1;}return r;}
int main(int argc,char**argv){
  int m=argc>1?atoi(argv[1]):7; int W=argc>2?atoi(argv[2]):0;
  int Mo=1<<m; int ncols=Mo*Mo; int bound=((1<<(2*m))+20)/6;
  if(!W) W=bound+200;
  // distinct sigma = 3^b mod 2^m
  int *sig=malloc(Mo*sizeof(int)); int ns=0; int x=1; char *seen=calloc(Mo,1);
  for(int b=0;b<Mo;b++){ if(!seen[x]){seen[x]=1;sig[ns++]=x;} x=(x*3)%Mo; }
  int nr=ns*Mo;
  u64 state=88172645463325252ULL;
  u32 *R=malloc((size_t)ncols*W*sizeof(u32));
  for(size_t i=0;i<(size_t)ncols*W;i++){ state^=state<<13; state^=state>>7; state^=state<<17; R[i]=(u32)(state%P); }
  u32 *A=calloc((size_t)nr*W,sizeof(u32));
  for(int si=0;si<ns;si++) for(int t=0;t<Mo;t++){
    u32 *row=A+(size_t)(si*Mo+t)*W;
    for(int c1=0;c1<Mo;c1++){ int c2=(t+sig[si]*c1)%Mo; u32 *rr=R+(size_t)(c1*Mo+c2)*W;
      for(int j=0;j<W;j++){ u64 v=row[j]+rr[j]; if(v>=P)v-=P; row[j]=v; } }
  }
  free(R);
  int r=0;
  for(int c=0;c<W&&r<nr;c++){
    int p=-1; for(int i=r;i<nr;i++) if(A[(size_t)i*W+c]){p=i;break;}
    if(p<0) continue;
    if(p!=r){ for(int j=0;j<W;j++){u32 t=A[(size_t)p*W+j];A[(size_t)p*W+j]=A[(size_t)r*W+j];A[(size_t)r*W+j]=t;} }
    u64 inv=pw(A[(size_t)r*W+c],P-2); u32 *pr=A+(size_t)r*W;
    for(int j=c;j<W;j++) pr[j]=(u64)pr[j]*inv%P;
    #pragma omp parallel for schedule(static)
    for(int i=r+1;i<nr;i++){ u32 *ri=A+(size_t)i*W; u64 f=ri[c]; if(!f) continue; u64 g=P-f;
      for(int j=c;j<W;j++) ri[j]=(ri[j]+g*pr[j])%P; }
    r++;
  }
  printf("m=%d sigmas=%d rows=%d cols=%d projwidth=%d rank_of_projection_mod_P=%d bound=(4^m+20)/6=%d %s\n",m,ns,nr,ncols,W,r,bound,r==bound?"EQUAL":"DIFFERENT");
  return 0;
}
