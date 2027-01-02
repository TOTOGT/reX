"""Independent check of steps 4-5 of the U7 proof (own code): for N=3^b1, a=N-1, y=-a/N in Z_2:
 (i) the 2-adic window of y at positions n..n+m-1 equals floor(2^m * frac(2^p a/N)) with p=(L-n-m) mod L, L=2*3^(b1-1);
 (ii) -2^p mod N for p in [0,L) is exactly the set of residues not divisible by 3, so every interval of length >=2 has a hit.
Then full replay: for each (m,b1,t) with 3^b1>=2^(m+1) build r by the proof and simulate T^k(r)."""
import sys
bad=0; cnt=0
for b1 in range(1,9):
    N=3**b1; a=N-1; L=2*3**(b1-1)
    # (ii)
    S={(-pow(2,p,N))%N for p in range(L)}
    assert S=={x for x in range(N) if x%3} , ("(ii) fails",b1)
    for m in range(1,8):
        for n in range(0,L):
            y=(-a*pow(N,-1,1<<(n+m)))%(1<<(n+m))
            w=(y>>n)&((1<<m)-1)
            p=(L-n-m)%L
            w2=((pow(2,p,N)*a%N)<<m)//N
            cnt+=1
            if w!=w2: bad+=1
print("window identity (i): cases",cnt,"mismatches",bad); print("(ii) holds for b1=1..8")
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def build(m,b1,t):
    N=3**b1; L=2*3**(b1-1); M=1<<m
    H=(-t*pow(3,-b1,M))%M
    z=(-1)%N; p=None
    for q in range(L):
        if H*N<=z*M<(H+1)*N: p=q;break
        z=z*2%N
    n=(L-p-m)%L
    s=(-(N-1)*pow(N,-1,1<<n))%(1<<n) if n else 0
    return n,(1<<b1)-1+(s<<b1),b1+n
fails=0;tested=0;maxk=0
for m in (2,3,4,5,6,7):
    for b1 in range(1,9):
        if 3**b1<2**(m+1): continue
        for t in range(1<<m):
            n,r,k=build(m,b1,t); x=r;o=0
            for _ in range(k):
                if x&1: o+=1
                x=T(x)
            tested+=1; maxk=max(maxk,k)
            if o!=b1 or x%(1<<m)!=t or not (0<=r<(1<<k)): fails+=1
print("construction replay: tested",tested,"fails",fails,"max k",maxk)
