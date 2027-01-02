// corrected: swaps in PARITY-VECTOR space (eps bit i = parity of T^i r), not binary digits of r
#include <stdio.h>
#include <stdlib.h>
int main(int c,char**v){int m=atoi(v[1]),k=atoi(v[2]),mode=atoi(v[3]);unsigned Q=1u<<m,h=Q>>1,o=Q>>2,oo=o/2;
 unsigned long N=1ul<<k; unsigned char*E=malloc(N); // indexed by eps
 for(unsigned long r=0;r<N;r++){unsigned long long x=r;unsigned long e=0;for(int i=0;i<k;i++){if(x&1){e|=1ul<<i;x=(3*x+1)/2;}else x/=2;}E[e]=x&(Q-1);}
 char*R=calloc(o*Q,1);
 for(unsigned long e=0;e<N;e++)R[(__builtin_popcountl(e)%o)*Q+E[e]]=1;
 char*inP=calloc(oo*h,1),*hit=calloc(oo*h,1);int P=0;
 for(unsigned b=0;b<o;b++)for(unsigned t=0;t<h;t++)if(R[b*Q+t]&&R[b*Q+t+h])inP[(b%oo)*h+t]=1;
 for(unsigned i=0;i<oo*h;i++)P+=inP[i];
 for(unsigned long e=0;e<N;e++){unsigned long z=~e&(N-1);
  for(unsigned long a=e;a;a&=a-1){unsigned long i=a&-a; if(mode==1&&(a&(a-1)))continue; if(mode==2&&(e&(i-1)))continue;
   for(unsigned long bb=z;bb;bb&=bb-1){unsigned long j=bb&-bb;unsigned long e2=e^i^j;
    if(((unsigned)(E[e2]-E[e])&(Q-1))==h)hit[(__builtin_popcountl(e)%oo)*h+(E[e]%h)]=1;}}}
 int H=0;for(unsigned i=0;i<oo*h;i++)H+=hit[i]&&inP[i];
 printf("mode=%d m=%d k=%d: |P'|=%d of %u; classes covered by a parity-vector swap pair %d\n",mode,m,k,P,oo*h,H);}
