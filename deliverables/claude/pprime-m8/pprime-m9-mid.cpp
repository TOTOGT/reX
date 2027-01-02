// m=9, k=K (default 73): randomized WITNESS search for the middle fibres.  For real b with b+64>K the P' label b mod 64 = b has only the fibre b.
// A witness is an itinerary (set of odd positions, |S|=b) with endpoint t = T^K r mod 512; r is recovered from the closed form
// u = -sum_j 3^{-j} 2^{n_j} mod 2^(K+9), r = u mod 2^K, T^K r = -3^b floor(u/2^K) (mod 512).  Every witness is re-verified by direct
// trajectory in pprime-m9-mid-verify.py (not trusted from this program).  Found pairs prove coverage; failure to find proves nothing.
// usage: ./a K BLO BHI SAMPLES
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
typedef unsigned __int128 u128; typedef uint64_t u64;
u64 s=88172645463325252ULL; u64 rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return s;}
int main(int argc,char**argv){
  int K=atoi(argv[1]),BLO=atoi(argv[2]),BHI=atoi(argv[3]); long N=atol(argv[4]); const int m=9; const int W=K+m; // W<=127
  u128 mod=((u128)1<<W)-1; // mask
  // inverse of 3 mod 2^W via Newton
  u128 inv3=1; for(int i=0;i<8;i++) inv3=inv3*(2-3*inv3);
  inv3&=mod;
  std::vector<u128> ip(K+2); ip[0]=1; for(int j=1;j<=K+1;j++) ip[j]=(ip[j-1]*inv3)&mod;
  int bad=0;
  for(int b=BLO;b<=BHI;b++){
    std::vector<int8_t> have(512,0); std::vector<u128> mask(512,0);
    std::vector<int> pos(K); u128 p3b=1; for(int i=0;i<b;i++)p3b*=3; p3b&=511;
    for(long it=0;it<N;it++){
      // random b-subset via partial Fisher-Yates
      for(int i=0;i<K;i++)pos[i]=i;
      for(int i=0;i<b;i++){int j=i+rnd()%(K-i);std::swap(pos[i],pos[j]);}
      std::sort(pos.begin(),pos.begin()+b);
      u128 u=0; for(int j=1;j<=b;j++) u=(u+ip[j]*((u128)1<<pos[j-1]))&mod;
      u=(0-u)&mod; u128 w=u>>K; int t=(int)((( (u128)512 - ((p3b*(w&511))&511))) &511);
      if(!have[t]){have[t]=1; u128 mk=0; for(int i=0;i<b;i++)mk|=((u128)1<<pos[i]); mask[t]=mk;}
    }
    int c=0; for(int t=0;t<256;t++) if(have[t]&&have[t+256])c++;
    printf("b=%d classes %d/256\n",b,c); if(c<256)bad++;
    FILE*f=fopen("pprime-m9-mid-witnesses.txt","a"); for(int t=0;t<256;t++) if(have[t]&&have[t+256]) for(int q=0;q<2;q++){int tt=t+256*q; fprintf(f,"%d %d %llu %llu\n",b,tt,(unsigned long long)(mask[tt]>>64),(unsigned long long)mask[tt]);} fclose(f);
  }
  printf("fibres with <256: %d\n",bad);
}
