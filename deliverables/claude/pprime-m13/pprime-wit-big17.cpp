// Witness generator for P' classes with W=K+MM up to 1088 bits (17 x 64-bit limbs).  For each real b in [BLO,BHI]: SAMPLES random b-subsets of
// {0..K-1}; u = -sum_j 3^{-j} 2^{n_j} mod 2^W; endpoint t = -3^b * floor(u/2^K) mod 2^MM.  Writes one line "b t hexmask" per (b,t) first found.
// Nothing here is trusted: pprime_wit_verify.py re-simulates every witness with the real orbit.   usage: ./a K MM BLO BHI SAMPLES outfile
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstring>
typedef uint64_t u64; typedef unsigned __int128 u128;
const int L=17; struct Big{u64 a[L];};
Big add(Big x,const Big&y){u128 c=0;for(int i=0;i<L;i++){c+=(u128)x.a[i]+y.a[i];x.a[i]=(u64)c;c>>=64;}return x;}
Big shl(Big x,int n){Big r;memset(&r,0,sizeof r);int q=n/64,s=n%64;for(int i=L-1;i>=0;i--){u64 v=0;if(i-q>=0){v=x.a[i-q]<<s;if(s&&i-q-1>=0)v|=x.a[i-q-1]>>(64-s);}r.a[i]=v;}return r;}
Big mulsmall(Big x,u64 m){u128 c=0;for(int i=0;i<L;i++){c+=(u128)x.a[i]*m;x.a[i]=(u64)c;c>>=64;}return x;}
void maskW(Big&x,int W){for(int i=0;i<L;i++){int lo=i*64;if(lo>=W)x.a[i]=0;else if(lo+64>W)x.a[i]&=((1ULL<<(W-lo))-1);}}
Big neg(Big x,int W){for(int i=0;i<L;i++)x.a[i]=~x.a[i];Big one;memset(&one,0,sizeof one);one.a[0]=1;x=add(x,one);maskW(x,W);return x;}
u64 bits(const Big&x,int lo,int n){u64 r=0;for(int i=0;i<n;i++){int p=lo+i;r|=((x.a[p/64]>>(p%64))&1)<<i;}return r;}
u64 s=88172645463325252ULL; u64 rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return s;}
int main(int argc,char**argv){
  int K=atoi(argv[1]),MM=atoi(argv[2]),BLO=atoi(argv[3]),BHI=atoi(argv[4]);long N=atol(argv[5]);const char*fn=argv[6];int W=K+MM;
  if(W>L*64){fprintf(stderr,"W too big\n");return 1;}
  // 3^{-1} mod 2^W via Newton on bigs: use inverse of 3 = (2^W*2+1)/3 style: compute by iterating x=x*(2-3x)
  auto mul=[&](const Big&x,const Big&y){Big r;memset(&r,0,sizeof r);for(int i=0;i<L;i++){u128 c=0;for(int j=0;i+j<L;j++){c+=(u128)x.a[i]*y.a[j]+r.a[i+j];r.a[i+j]=(u64)c;c>>=64;}}maskW(r,W);return r;};
  Big inv;memset(&inv,0,sizeof inv);inv.a[0]=1; Big three;memset(&three,0,sizeof three);three.a[0]=3; Big two;memset(&two,0,sizeof two);two.a[0]=2;
  for(int it=0;it<12;it++){Big t=mul(three,inv); t=neg(t,W); t=add(t,two); maskW(t,W); inv=mul(inv,t);}
  Big chk=mul(three,inv); if(chk.a[0]!=1){fprintf(stderr,"inverse failed\n");return 1;}
  std::vector<Big> ip(K+2); memset(&ip[0],0,sizeof(Big)); ip[0].a[0]=1; for(int j=1;j<=K+1;j++)ip[j]=mul(ip[j-1],inv);
  std::vector<std::vector<Big>> T(K+2,std::vector<Big>(K)); for(int j=1;j<=K;j++)for(int n=0;n<K;n++){T[j][n]=shl(ip[j],n);maskW(T[j][n],W);}
  FILE*f=fopen(fn,"a"); u64 M=1ULL<<MM; std::vector<int> pos(K);
  for(int b=BLO;b<=BHI;b++){
    u64 p3b=1;for(int i=0;i<b;i++)p3b=(p3b*3)&(M-1);
    std::vector<char> have(M,0); std::vector<std::vector<int>> wit(M);
    for(long it=0;it<N;it++){
      for(int i=0;i<K;i++)pos[i]=i; for(int i=0;i<b;i++){int j=i+rnd()%(K-i);std::swap(pos[i],pos[j]);} std::sort(pos.begin(),pos.begin()+b);
      Big u;memset(&u,0,sizeof u); for(int j=1;j<=b;j++)u=add(u,T[j][pos[j-1]]); maskW(u,W); u=neg(u,W);
      u64 w=bits(u,K,MM); u64 t=(M-((p3b*w)&(M-1)))&(M-1);
      if(!have[t]){have[t]=1;wit[t].assign(pos.begin(),pos.begin()+b);}
    }
    int c=0; for(u64 t=0;t<M/2;t++) if(have[t]&&have[t+M/2]){c++; for(int q=0;q<2;q++){u64 tt=t+q*(M/2); fprintf(f,"%d %llu",b,(unsigned long long)tt); for(int p:wit[tt])fprintf(f," %d",p); fprintf(f,"\n");}}
    printf("b=%d pairs %d/%llu\n",b,c,(unsigned long long)(M/2));
  }
  fclose(f);
}
