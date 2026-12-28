// emit one witness r for every key (b mod 2^(m-2), t) at (k,m); same DP as folded-rank-fullness-dp.cpp but carrying r
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
typedef uint64_t u64;
struct S{u64 key,r;};
int main(int argc,char**argv){
  int k=atoi(argv[1]),MM=atoi(argv[2]);
  std::vector<S> cur,nxt; cur.push_back({0,0});
  u64 p3[70]; p3[0]=1; for(int i=1;i<70;i++) p3[i]=p3[i-1]*3;
  for(int j=0;j<k;j++){
    int w=MM+k-j; u64 mask=(1ULL<<w)-1, mask1=(1ULL<<(w-1))-1;
    nxt.clear();
    for(auto&st:cur){
      u64 A=st.key&((1ULL<<56)-1); int b=st.key>>56; u64 B=p3[b]&mask;
      for(int h0=0;h0<2;h0++){
        u64 s=(A+(h0?B:0))&mask; u64 A2; int b2=b;
        if(s&1){A2=((3*s+1)&mask)>>1;b2++;} else A2=s>>1;
        A2&=mask1; nxt.push_back({A2|((u64)b2<<56), st.r|((u64)h0<<j)});
      }
    }
    std::sort(nxt.begin(),nxt.end(),[](const S&a,const S&b){return a.key<b.key;});
    cur.clear(); for(auto&s:nxt) if(cur.empty()||cur.back().key!=s.key) cur.push_back(s);
  }
  u64 M=1ULL<<MM, ord=M>>2; std::vector<long long> W(ord*M,-1);
  for(auto&st:cur){u64 A=st.key&((1ULL<<56)-1);int b=st.key>>56; long long &x=W[(b&(ord-1))*M+(A&(M-1))]; if(x<0)x=st.r;}
  for(u64 i=0;i<ord*M;i++){ if(W[i]<0){fprintf(stderr,"MISSING %llu\n",(unsigned long long)i);return 1;} printf("%lld\n",W[i]); }
}
