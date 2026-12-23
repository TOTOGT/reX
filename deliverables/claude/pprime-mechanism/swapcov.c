// swap coverage: P' classes (b mod oo, t mod h) hit by a pair differing by a 1/0 exchange, endpoints differ by h mod 2^m
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
int main(int c,char**v){int m=atoi(v[1]),k=atoi(v[2]);unsigned Q=1u<<m,h=Q>>1,o=Q>>2,oo=o/2;
 unsigned long N=1ul<<k; unsigned char*E=malloc(N);
 for(unsigned long r=0;r<N;r++){unsigned long long x=r;for(int i=0;i<k;i++)x=(x&1)?(3*x+1)/2:x/2;E[r]=x&(Q-1);}
 char*real=calloc(oo*Q*2,1),*hit=calloc(oo*h,1); // real[b%o][t]
 char*R=calloc(o*Q,1);
 for(unsigned long r=0;r<N;r++)R[(__builtin_popcountl(r)%o)*Q+E[r]]=1;
 int P=0;char*inP=calloc(oo*h,1);
 for(unsigned b=0;b<o;b++)for(unsigned t=0;t<h;t++)if(R[b*Q+t]&&R[b*Q+t+h])inP[(b%oo)*h+t]=1;
 for(unsigned i=0;i<oo*h;i++)P+=inP[i];
 for(unsigned long r=0;r<N;r++){unsigned long z=~r&(N-1),ones=r;
  for(unsigned long a=ones;a;a&=a-1){unsigned long i=a&-a;
   for(unsigned long bb=z;bb;bb&=bb-1){unsigned long j=bb&-bb;unsigned long r2=r^i^j;
    if(((unsigned)(E[r2]-E[r])&(Q-1))==h)hit[(__builtin_popcountl(r)%oo)*h+(E[r]%h)]=1;}}}
 int H=0;for(unsigned i=0;i<oo*h;i++)H+=hit[i]&&inP[i];
 printf("m=%d k=%d: P' classes %d of %u; covered by swap pair %d\n",m,k,P,oo*h,H);}
