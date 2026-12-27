#!/usr/bin/env python3
"""Independent exact check of the stationary law at a=6 (M=729) by modular linear algebra + CRT (no doubling-cycle lift).
For each ~31-bit prime q: solve (P^T - I) pi = 0, sum pi = 1 over GF(q); record nullity of (P^T - I) (uniqueness over Q: rank over Q >= rank mod q, so nullity over Q <= nullity mod q).
CRT the vectors pi*D mod q (D = 2^(2*3^(a-1)) - 1), recover integers N(z) in [0,D), then check EXACTLY with Python integers: 2N(z)=sum_{y->z} N(y) for all z, sum N = D.
usage: stationary_a6_modular.py a"""
import sys, numpy as np
a=int(sys.argv[1]); M=3**a; D=(1<<(2*3**(a-1)))-1
i2=pow(2,-1,M)
tg=[((y*i2)%M, ((3*y+1)*i2)%M) for y in range(M)]
def primes(start,n):
    out=[];x=start
    while len(out)<n:
        x-=1
        if all(x%d for d in range(2,int(x**.5)+1)): out.append(x)
    return out
need=(D.bit_length()+30)//30+2
Q=primes(2**31,need)
def solve(q):
    A=np.zeros((M,M),dtype=np.int64); inv2=pow(2,-1,q)
    for y in range(M):
        for z in tg[y]: A[z,y]=(A[z,y]+inv2)%q
    for z in range(M): A[z,z]=(A[z,z]-1)%q
    # nullity of A
    B=A.copy(); r=0; piv=[]
    for c in range(M):
        nz=np.nonzero(B[r:,c])[0]
        if len(nz)==0: continue
        k=r+nz[0]; B[[r,k]]=B[[k,r]]
        B[r]=B[r]*pow(int(B[r,c]),-1,q)%q
        for rr in np.nonzero(B[:,c])[0]:
            if rr!=r: B[rr]=(B[rr]-B[rr,c]*B[r])%q
        piv.append(c); r+=1
        if r==M: break
    free=[c for c in range(M) if c not in set(piv)]
    nullity=M-r
    assert nullity==1,(q,nullity)
    f=free[0]; v=np.zeros(M,dtype=np.int64); v[f]=1
    for i,c in enumerate(piv): v[c]=(-B[i,f])%q
    s=int(v.sum())%q; v=v*pow(s,-1,q)%q
    return nullity,[int(x)*D%q for x in v]
res=[];mods=[]
for q in Q:
    nul,v=solve(q); res.append(v); mods.append(q)
# CRT
from functools import reduce
Mprod=reduce(lambda x,y:x*y,mods)
N=[]
for z in range(M):
    x=0
    for q,v in zip(mods,res):
        m=Mprod//q; x+=v[z]*m*pow(m,-1,q)
    N.append(x%Mprod)
assert max(N)<D
ok=all(2*N[z]==sum(N[y]*tg[y].count(z) for y in range(M)) for z in range(M)) and sum(N)==D
mx=max(N); arg=[z for z in range(M) if N[z]==mx]
units=all((N[z]>0)==(z%3!=0) for z in range(M))
print(f"a={a} M={M} primes={len(mods)} nullity_mod_q=1 for all primes; exact stationarity (integers)={ok}; sum=D:{sum(N)==D}; support=units:{units}; argmax={arg}; M*max/D={M*mx/D:.12f}; 2^a*max/D={(2**a)*mx/D:.12f}")
