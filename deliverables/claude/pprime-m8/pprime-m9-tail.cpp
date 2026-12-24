// Partial test at m=9 (NOT the full P' count): exact DP restricted to itineraries with b<=BL odd steps or at most EL even steps
// (the tail fibres, which the m=6,7,8 data show are the last to fill).  For each real b with a restricted fibre it reports how many
// of the 256 classes (b mod 64, t mod 256) are realised by a pair (b,t),(b,t+256) in that fibre ALONE, and the union per label b mod 64.
// usage: ./a K BL EL [MM=9]
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <map>
typedef uint64_t u64;
int main(int argc,char**argv){
  int k=atoi(argv[1]),BL=atoi(argv[2]),EL=atoi(argv[3]); const int MM=argc>4?atoi(argv[4]):9;
  std::vector<u64> cur,nxt; cur.push_back(0);
  u64 p3[100]; p3[0]=1; for(int i=1;i<100;i++) p3[i]=p3[i-1]*3; // wraps mod 2^64, fine (only low bits used)
  size_t peak=1;
  for(int j=0;j<k;j++){
    int w=MM+k-j; u64 mask=(w>=64)?~0ULL:((1ULL<<w)-1); u64 mask1=(1ULL<<(w-1))-1;
    nxt.clear(); nxt.reserve(cur.size()*2);
    for(u64 st:cur){
      u64 A=st&((1ULL<<56)-1); int b=st>>56; u64 B=p3[b]&mask;
      for(int h0=0;h0<2;h0++){
        u64 s=(A+(h0?B:0))&mask; u64 A2; int b2=b;
        if(s&1){A2=((3*s+1)&mask)>>1;b2++;} else A2=s>>1;
        if(!(b2<=BL || (j+1-b2)<=EL)) continue;
        A2&=mask1; nxt.push_back(A2|((u64)b2<<56));
      }
    }
    std::sort(nxt.begin(),nxt.end()); nxt.erase(std::unique(nxt.begin(),nxt.end()),nxt.end());
    cur.swap(nxt); if(cur.size()>peak)peak=cur.size();
  }
  const u64 M=1ULL<<MM,h=M/2; const int LAB=1<<(MM-3); std::map<int,std::vector<char>> seen;
  for(u64 st:cur){u64 A=st&((1ULL<<56)-1);int b=st>>56; auto&v=seen[b]; if(v.empty())v.assign(M,0); v[A&(M-1)]=1;}
  std::map<int,std::vector<char>> lab;
  printf("k=%d BL=%d EL=%d peak=%zu\n",k,BL,EL,peak);
  for(auto&kv:seen){int b=kv.first; auto&v=kv.second; auto&L=lab[b%LAB]; if(L.empty())L.assign(h,0);
    int c=0; for(u64 t=0;t<h;t++) if(v[t]&&v[t+h]){c++;L[t]=1;}
    printf(" b=%d pairs=%d/%d\n",b,c,(int)h);}
  for(auto&kv:lab){int c=0;for(char x:kv.second)c+=x;printf(" label %d (real b in fibre set): union %d/%d\n",kv.first,c,(int)h);}
}
