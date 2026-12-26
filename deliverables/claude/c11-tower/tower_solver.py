#!/usr/bin/env python3
"""C11: independent exact solver for the stationary law pi_a of the fair chain on Z/3^a
(y -> y/2, y -> (3y+1)/2, each prob 1/2, arithmetic mod 3^a).
Method (different from dense Gaussian elimination in stationary-replay/):
B(y)=(3y+1)/2 mod 3^a depends only on y mod 3^(a-1), so pi_a(z)=1/2*pi_a(2z)+r_a(z),
r_a(z)=1/2*[z=2 mod 3]*pi_{a-1}((2z-1)/3 mod 3^(a-1)) (uses projection of pi_a to level a-1 = pi_{a-1}, which is
checked, not assumed). On each orbit of z->2z, iterating N=ord times: pi(z)(1-2^-N)=sum_{i<N}2^-i r(2^i z).
Every result is then re-verified directly: pi P = pi, sum=1, projection = pi_{a-1}, pi>=0.
Exact Fractions only."""
from fractions import Fraction
import sys
AMAX=int(sys.argv[1]) if len(sys.argv)>1 else 8
def v3(n):
    k=0
    while n%3==0: n//=3;k+=1
    return k
def solve(a,prev):
    M=3**a; Mp=3**(a-1)
    r=[Fraction(0)]*M
    for z in range(M):
        if z%3==2:
            w=((2*z-1)//3)%Mp   # (2z-1) divisible by 3
            r[z]=Fraction(1,2)*(prev[w] if prev else (Fraction(1) if a==1 else 0))
    pi=[None]*M
    for z in range(M):
        if pi[z] is not None: continue
        orb=[];y=z
        while True:
            orb.append(y);y=(2*y)%M
            if y==z:break
        N=len(orb)
        # pi(orb[j])(1-2^-N)=sum_i 2^-i r(orb[(j+i)%N]); compute all j via pi(o_j)=1/2 pi(o_{j+1})+r(o_j) backward from j=0
        p0=sum(Fraction(1,2**i)*r[orb[i]] for i in range(N))/(1-Fraction(1,2**N))
        cur=p0
        pi[orb[0]]=p0
        # pi(o_{j+1}) = 2*(pi(o_j)-r(o_j))
        for j in range(N-1):
            cur=2*(cur-r[orb[j]]); pi[orb[j+1]]=cur
        assert pi[orb[0]]==2*(cur-r[orb[N-1]]) 
    return pi
def verify(pi,a,prev):
    M=3**a;i2=pow(2,-1,M);out=[Fraction(0)]*M
    for y in range(M):
        out[(y*i2)%M]+=pi[y]/2; out[((3*y+1)*i2)%M]+=pi[y]/2
    assert out==pi,"not stationary"
    assert sum(pi)==1 and min(pi)>=0
    if prev:
        Mp=3**(a-1);m=[Fraction(0)]*Mp
        for y in range(M): m[y%Mp]+=pi[y]
        assert m==prev,"projection mismatch"
prev=None
for a in range(1,AMAX+1):
    pi=solve(a,prev);verify(pi,a,prev)
    from math import lcm
    D=1
    for x in pi: D=lcm(D,x.denominator)
    N=2*3**(a-1);Da=2**N-1
    mx=max(pi);arg=[i for i,x in enumerate(pi) if x==mx]
    sup=sum(1 for x in pi if x!=0)
    cyc=Fraction(0)
    print(f"a={a} M={3**a} stationary+projection OK; support={sup} (=2*3^(a-1)={2*3**(a-1)}: {sup==2*3**(a-1)}); "
          f"lcm denominators divides D_a=2^{N}-1: {Da%D==0}; D==D_a: {D==Da}; v3(D_a)={v3(Da)}, v3(lcm den)={v3(D)}; "
          f"max at {arg} value ~{float(mx):.12f} ; c_a=M*max ~{float(mx*3**a):.12f}")
    prev=pi
