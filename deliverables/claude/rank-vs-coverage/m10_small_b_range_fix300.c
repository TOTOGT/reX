// Exhaustive y-set for class b (small b): all b-subsets P of [0,k) -> y = T^k r mod 2^m (m=9).
// T^k r = q = unique integer >= D/2^k with q = D*2^-k (mod 3^b), D=sum 3^(b-1-i) 2^(j_i), j_0<...<j_{b-1}.
// usage: m9_small_b k b  -> prints distinct y count and the bitmap as hex-free list of missing y in [0,1024)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned long long u64; typedef unsigned __int128 u128;
static int k,b,LO,HI; static u64 P3,inv2k; static u64 pw[8]; static unsigned char seen[1024];
static u64 modt[300][8]; static u64 hi[300][8]; static int lowf[300]; // per j, per i
#define SC 50
static void leaf(u64 ms,u64 hs,int lf){
  u64 c=(hs>>SC)+(((hs&((1ULL<<SC)-1))!=0||lf)?1:0);
  u64 base=(ms%P3)*inv2k%P3; // D*2^-k mod 3^b
  u64 cm=c%P3; u64 d=(base+P3-cm)%P3; u64 q=c+d; seen[q&1023]=1;}
static void rec(int i,int jmin,u64 ms,u64 hs,int lf){
  if(i==b){leaf(ms,hs,lf);return;}
  for(int j=jmin;j<=k-(b-i);j++){ if(i==0&&(j<LO||j>=HI))continue;
    int l=lf|(j<k-SC); u64 h=hs+((j>=k-SC)?hi[j][i]:0);
    rec(i+1,j+1,ms+modt[j][i],h,l);}}
int main(int c,char**v){k=atoi(v[1]);b=atoi(v[2]);LO=atoi(v[3]);HI=atoi(v[4]);
  P3=1;for(int i=0;i<b;i++)P3*=3;
  u64 i2=(P3+1)/2; inv2k=1;for(int i=0;i<k;i++)inv2k=inv2k*i2%P3;
  for(int j=0;j<k;j++)for(int i=0;i<b;i++){u64 p=1;for(int t=0;t<b-1-i;t++)p*=3; u64 t2=1;for(int t=0;t<j;t++)t2=t2*2%P3;
     modt[j][i]=p%P3*t2%P3; hi[j][i]=(j>=k-SC)?(p<<(j-(k-SC))):0;}
  rec(0,0,0,0,0); int n=0;for(int y=0;y<1024;y++)n+=seen[y];
  printf("raw seen y bitmap (partial) k=%d b=%d missing_count=%d SEEN:",k,b,1024-n);for(int y=0;y<1024;y++)if(seen[y])printf(" %d",y);printf("\n");}
