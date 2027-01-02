// P' sizes: P'(S)={(b mod 2^(m-3), t mod 2^(m-1)): (a,t),(a,t+2^(m-1)) in S}. Derived from folded-rank-fullness-dp.cpp.
// Exact folded key sets R_{k,m} = {(b mod 2^(m-2), T^k r mod 2^m) : 0<=r<2^k}, m=3..MMAX, via layered DP.
// Write x_j = T^j(r) = A_j + 3^{b_j} h, h = unconsumed high bits of r (free), b_j = # odd steps so far.
// parity(x_j) = (A_j + h0) mod 2; r<2^k means h=0 after k steps, so T^k r = A_k.
// Only A_j mod 2^(MMAX+k-j) matters (each step halves); states (A_j mod 2^w, b_j) are merged, so the layer
// size is <= min(2^j, 2^(MMAX+k-j)*(j+1)).  Exact, no sampling.  usage: ./a K1 K2 MMAX
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
typedef uint64_t u64;
int main(int argc,char**argv){
  int K1=atoi(argv[1]),K2=atoi(argv[2]),MM=atoi(argv[3]);
  int first[16]={0};
  for(int k=K1;k<=K2;k++){
    std::vector<u64> cur,nxt; cur.push_back(0); // A=0,b=0
    size_t peak=1;
    for(int j=0;j<k;j++){
      int w=MM+k-j; u64 mask=(w>=64)?~0ULL:((1ULL<<w)-1); u64 mask1=(1ULL<<(w-1))-1;
      u64 p3[70]; p3[0]=1; for(int i=1;i<70;i++) p3[i]=p3[i-1]*3;
      nxt.clear(); nxt.reserve(cur.size()*2);
      for(u64 st:cur){
        u64 A=st&((1ULL<<56)-1); int b=st>>56; u64 B=p3[b]&mask;
        for(int h0=0;h0<2;h0++){
          u64 s=(A+(h0?B:0))&mask;
          u64 A2; int b2=b;
          if(s&1){A2=((3*s+1)&mask)>>1;b2++;} else A2=s>>1;
          A2&=mask1;
          nxt.push_back(A2|((u64)b2<<56));
        }
      }
      std::sort(nxt.begin(),nxt.end()); nxt.erase(std::unique(nxt.begin(),nxt.end()),nxt.end());
      cur.swap(nxt); if(cur.size()>peak)peak=cur.size();
    }
    printf("k=%d",k);
    for(int m=3;m<=MM;m++){
      u64 M=1ULL<<m, ord=M>>2, h=M>>1; std::vector<char> seen(ord*M);
      for(u64 st:cur){u64 A=st&((1ULL<<56)-1);int b=st>>56; seen[(b&(ord-1))*M+(A&(M-1))]=1;}
      u64 ordh=ord>>1; std::vector<char> pp(ordh*h,0);
      for(u64 b=0;b<ord;b++)for(u64 t=0;t<h;t++) if(seen[b*M+t]&&seen[b*M+t+h]) pp[(b%ordh)*h+t]=1;
      u64 c=0; for(char x:pp)c+=x;
      if(getenv("MISS")&&m==MM&&c<ordh*h&&c+200>ordh*h){printf("\nMISSING m=%d k=%d (bmod %llu, t mod %llu):",m,k,(unsigned long long)ordh,(unsigned long long)h);for(u64 bb=0;bb<ordh;bb++)for(u64 tt=0;tt<h;tt++)if(!pp[bb*h+tt])printf(" (%llu,%llu)",(unsigned long long)bb,(unsigned long long)tt);printf("\n");}
      printf(" m%d:%llu/%llu",m,(unsigned long long)c,(unsigned long long)(ordh*h));
      if(c==ordh*h&&!first[m])first[m]=k;
    }
    printf(" peak=%zu\n",peak); fflush(stdout);
  }
  for(int m=3;m<=MM;m++)printf("first full k for m=%d (within range): %d\n",m,first[m]);
}
