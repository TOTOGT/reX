// Independent exhaustive check: class s=5 at (k=70,m=8): all r<2^70 with odd count b=5 (b=69 done in python).
// r is determined by odd positions j_0<..<j_(b-1) (itinerary <-> r bijection): D=sum 3^(b-1-i) 2^(j_i), r=-D*3^{-b} mod 2^k, endpoint=(3^b r+D)/2^k.
#include <cstdio>
#include <cstdint>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(){const int k=70,b=5; u128 mod=((u128)1)<<k; u128 p3=1; for(int i=0;i<b;i++)p3*=3;
 // inverse of 3^b mod 2^k by Newton
 u128 inv=1; for(int i=0;i<8;i++) inv=inv*(2-p3*inv); inv&=mod-1;
 static unsigned char seen[256]; u64 count=0;
 for(int a=0;a<k;a++)for(int c=a+1;c<k;c++)for(int d=c+1;d<k;d++)for(int e=d+1;e<k;e++)for(int f=e+1;f<k;f++){
   int j[5]={a,c,d,e,f}; u128 D=0; for(int i=0;i<b;i++){ D=D*3+((u128)1<<j[i]); }
   // D = sum 3^(b-1-i) 2^j_i via Horner: D<-3D+2^j  (matches order i=0 outermost)
   u128 r=((mod-(D&(mod-1)))*inv)&(mod-1); u128 end=(p3*r+D)>>k; seen[(unsigned)(end&255)]=1; count++; }
 int present=0; for(int t=0;t<256;t++) present+=seen[t];
 printf("subsets=%llu present_t=%d absent_t=%d\n",(unsigned long long)count,present,256-present);
 printf("absent:"); for(int t=0;t<256;t++) if(!seen[t]) printf(" %d",t); printf("\n");
}
