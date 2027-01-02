// Own replay: reachable keys t=T^k r mod 2^m for b=6 ones at positions n_1<..<n_6 < k, k=135, m=9.
// closed form: u = -sum_j 3^{-j} 2^{n_j} mod 2^{k+m}; t = -3^b * floor(u/2^k) mod 2^m. 3x64-bit limbs (k+m=144 bits).
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
typedef struct {u64 a[3];} L;
static L add(L x,L y){L z;u128 c=0;for(int i=0;i<3;i++){c+=(u128)x.a[i]+y.a[i];z.a[i]=(u64)c;c>>=64;}return z;}
static L shl(L x,int s){L z={{0,0,0}};int w=s/64,b=s%64;for(int i=2;i>=w;i--){u64 v=x.a[i-w]<<b;if(b&&i-w-1>=0)v|=x.a[i-w-1]>>(64-b);z.a[i]=v;}return z;}
int main(int c,char**v){int k=atoi(v[1]);int B=atoi(v[2]);int m=atoi(v[3]);int W=k+m;unsigned QM=(1u<<m)-1;
 // c_j = -3^{-j} mod 2^W as limbs: compute inverse of 3 via Newton in 192 bits using u128 pair arithmetic through L ops
 // simpler: inv3 mod 2^192 = (2^193+1)/3 pattern: 0xAAAA...AB. 3*0xAB=513=1 mod 256. inv3 = ...AAAB
 L inv3={{0xAAAAAAAAAAAAAAABULL,0xAAAAAAAAAAAAAAAAULL,0xAAAAAAAAAAAAAAAAULL}};
 L neg1={{~0ULL,~0ULL,~0ULL}};
 L cj[8];L p=inv3;
 // multiply L by L mod 2^192 (low part)
 for(int j=1;j<=B;j++){ // cj = -(inv3^j)
  L n={{~p.a[0],~p.a[1],~p.a[2]}};L one={{1,0,0}};n=add(n,one);cj[j]=n;
  // p=p*inv3
  L r={{0,0,0}};
  for(int i=0;i<3;i++)for(int jj=0;jj+i<3;jj++){u128 pr=(u128)p.a[i]*inv3.a[jj];
    // add pr<<(64*(i+jj))
    L t={{0,0,0}};t.a[i+jj]=(u64)pr; if(i+jj+1<3)t.a[i+jj+1]=(u64)(pr>>64); r=add(r,t);}
  p=r;}
 static L sh[8][200];
 for(int j=1;j<=B;j++)for(int n=0;n<k;n++){sh[j][n]=shl(cj[j],n);}
 // mask to W bits is implicit: window uses bits k..k+m-1 and bits above W are ignored
 static char seen[512];long long cnt=0;
 int pos[8];unsigned p3=1;for(int i=0;i<B;i++)p3*=3;
 // iterative nested enumeration
 L part[9];memset(part,0,sizeof part);
 int n[9];int j=1;n[1]=0;
 // recursive via stack
 int idx[8];for(int i=1;i<=B;i++)idx[i]=0;
 j=1;idx[1]=0;part[0]=(L){{0,0,0}};
 while(j>=1){
   if(idx[j]>k-(B-j+1)){j--;if(j>=1)idx[j]++;continue;}
   part[j]=add(part[j-1],sh[j][idx[j]]);
   if(j==B){int li=k/64,bo=k%64;u128 win=((u128)part[j].a[li])>>bo; if(li+1<3)win|=((u128)part[j].a[li+1])<<(64-bo); u64 w=(u64)(win&QM);
     unsigned t=(unsigned)((0-p3*w)&QM); // 3^6 =729 only for B=6
     seen[t]=1;cnt++;idx[j]++;}
   else{j++;idx[j]=idx[j-1]+1;}
 }
 int got=0;for(int i=0;i<=QM;i++)got+=seen[i];
 printf("k=%d b=%d subsets=%lld reached %d of %u; missing:",k,B,cnt,got,QM+1);
 for(int i=0;i<=QM;i++)if(!seen[i])printf(" %d",i);printf("\n");}
