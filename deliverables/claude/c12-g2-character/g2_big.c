// C12 G2 big-level c: c = I_A(1) mod p, same recursion as g2_chain.c, but level A-1 is written in orbit order
// (val[i] = I_{A-1}(2^i mod 3^(A-1))) to a file and the top-level sum reads it in w-range buckets. No dlog needed.
// usage: g2_big A p nbuckets filepath
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 p;
static u64 mm(u64 a,u64 b){return (u128)a*b%p;}
static u64 pw(u64 b,u64 e){u64 r=1;b%=p;while(e){if(e&1)r=mm(r,b);b=mm(b,b);e>>=1;}return r;}
static u64 inv(u64 a){return pw(a,p-2);}
// s-sum for level a given prev (direct array, modulus Pm)
static u64 ssum(u64*prev,u64 Pm,u64 N,u64 P){
  u64 z=1,s=0,pwr=pw(2,N-1),inv2=inv(2);
  for(u64 i=0;i<N;i++){ if(z%3==2) s=(s+mm(pwr,prev[((2*z-1)/3)%Pm]))%p; pwr=mm(pwr,inv2); z=2*z%P;}
  return s;
}
int main(int argc,char**argv){
  int A=atoi(argv[1]); p=strtoull(argv[2],0,10); int NB=atoi(argv[3]); const char*fn=argv[4];
  u64 *prev=calloc(3,8); prev[1]=1; prev[2]=2%p; u64 Pm=3;
  for(int a=2;a<=A-2;a++){ // direct full levels
    u64 P=Pm*3,N=2*Pm; u64 Dm=(pw(2,N/3)+p-1)%p; if(!Dm){fprintf(stderr,"Dm=0 a=%d\n",a);return 2;}
    u64 iDm=inv(Dm), C=mm((pw(2,N)+p-1)%p,iDm);
    u64 *cur=calloc(P,8); cur[1]=mm(ssum(prev,Pm,N,P),iDm); u64 z=1;
    for(u64 i=0;i+1<N;i++){ u64 sub=(z%3==2)?mm(C,prev[((2*z-1)/3)%Pm]):0; u64 nz=2*z%P; cur[nz]=(2*cur[z]%p+p-sub)%p; z=nz;}
    free(prev); prev=cur; Pm=P;
  }
  // level A-1 to file in orbit order
  u64 P1=Pm*3, N1=2*Pm; // level A-1 modulus P1=3^(A-1)
  {
    u64 Dm=(pw(2,N1/3)+p-1)%p; if(!Dm){fprintf(stderr,"Dm=0 lvl A-1\n");return 2;}
    u64 iDm=inv(Dm), C=mm((pw(2,N1)+p-1)%p,iDm);
    FILE*f=fopen(fn,"wb"); u64 *buf=malloc(8<<20); size_t bn=0;
    u64 v=mm(ssum(prev,Pm,N1,P1),iDm), z=1;
    for(u64 i=0;i<N1;i++){
      buf[bn++]=v; if(bn==(8<<20)/8){fwrite(buf,8,bn,f);bn=0;}
      if(i+1<N1){u64 sub=(z%3==2)?mm(C,prev[((2*z-1)/3)%Pm]):0; z=2*z%P1; v=(2*v%p+p-sub)%p;}
    }
    fwrite(buf,8,bn,f); fclose(f); free(buf); free(prev);
  }
  fprintf(stderr,"level %d written\n",A-1);
  // top level c-only, bucketed by w in [0,P1)
  u64 P=P1*3, N=2*P1; u64 Dm=(pw(2,N/3)+p-1)%p; if(!Dm){fprintf(stderr,"Dm=0 top\n");return 2;} u64 iDm=inv(Dm);
  u64 R=(P1+NB-1)/NB; u64 *arr=malloc(R*8); u64 inv2=inv(2); u64 s0=0; u64 *buf=malloc(8<<20);
  for(int b=0;b<NB;b++){
    u64 lo=(u64)b*R, hi=lo+R; if(hi>P1)hi=P1;
    for(u64 k=0;k<hi-lo;k++)arr[k]=0;
    FILE*f=fopen(fn,"rb"); u64 z=1,i=0;
    while(i<N1){ size_t want=(N1-i<(8<<20)/8)?(N1-i):(8<<20)/8; size_t got=fread(buf,8,want,f); if(got!=want){fprintf(stderr,"short read\n");return 3;}
      for(size_t k=0;k<got;k++){ if(z>=lo&&z<hi)arr[z-lo]=buf[k]; z=2*z%P1; } i+=got; }
    fclose(f);
    u64 zz=1,pwr=pw(2,N-1);
    for(u64 i2=0;i2<N;i2++){
      if(zz%3==2){ u64 w=((2*zz-1)/3)%P1; if(w>=lo&&w<hi){ u64 x=arr[w-lo]; if(x) s0=(s0+mm(pwr,x))%p; } }
      pwr=mm(pwr,inv2); zz=2*zz%P;
    }
    fprintf(stderr,"bucket %d done\n",b);
  }
  printf("A=%d p=%llu c=I_A(1)=%llu (bucketed c-only; zeros/charlaw not checked)\n",A,(unsigned long long)p,(unsigned long long)mm(s0,iDm));
  return 0;
}
