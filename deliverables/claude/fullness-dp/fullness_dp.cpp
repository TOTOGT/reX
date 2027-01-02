// Exact first-full k for Full(k,m): every (b mod 2^(m-2), t mod 2^m) equals (odd count of first k steps of r, T^k r mod 2^m)
// for some 0<=r<2^k. Uses T^{k+1}(a+2^k e)=T(T^k a + 3^b e), e in {0,1}, a<2^k, b=odd(itin k a).
// State (z mod 2^{M_k}, b), M_k = m+K-k (precision shrinks by one bit per step), b exact. Sets deduplicated by sort.
// Usage: fullness_dp m K   (valid for k<=K; reports count of (b mod 2^(m-2), t mod 2^m) keys hit at each k)
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
typedef uint64_t u64;
int main(int c,char**v){int m=atoi(v[1]),K=atoi(v[2]);
 int bm=(m>=3)?m-2:1; // b modulus exponent; m=2: use b mod 2 (order of 3 mod 4)
 u64 nb=1ULL<<bm, nt=1ULL<<m;
 std::vector<u64> cur,nxt; cur.push_back(0); // key = z<<8 | b
 for(int k=0;k<=K;k++){
  int M=m+K-k; u64 mask=(M>=64)?~0ULL:((1ULL<<M)-1);
  // coverage
  std::vector<char> seen(nb*nt,0); u64 cnt=0;
  for(u64 s:cur){u64 z=s>>8,b=s&255; u64 key=(b&(nb-1))*nt+(z&(nt-1)); if(!seen[key]){seen[key]=1;cnt++;}}
  printf("k=%d states=%zu keys=%llu/%llu\n",k,cur.size(),(unsigned long long)cnt,(unsigned long long)(nb*nt));fflush(stdout);
  if(k==K)break;
  u64 p3[300];p3[0]=1;for(int i=1;i<300;i++)p3[i]=p3[i-1]*3;
  nxt.clear();nxt.reserve(cur.size()*2);
  for(u64 s:cur){u64 z=s>>8,b=s&255;
   for(int e=0;e<2;e++){u64 y=(z+(e?p3[b]:0))&mask;
    if(y&1){u64 w=((3*y+1)&mask)>>1;nxt.push_back((w<<8)|(b+1));}
    else nxt.push_back(((y>>1)<<8)|b);}}
  std::sort(nxt.begin(),nxt.end());nxt.erase(std::unique(nxt.begin(),nxt.end()),nxt.end());
  cur.swap(nxt);
 }
}
