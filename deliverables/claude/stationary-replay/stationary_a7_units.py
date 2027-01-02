#!/usr/bin/env python3
"""Exact stationary law a=7 (M=2187) by GF(q) elimination on the 1458 units + CRT + EXACT integer check on the full chain.
Reduction (hand): y unit -> y/2 and (3y+1)/2 are units (the latter is 2 mod 3); for nonunit z the only predecessor is 2z (nonunit, via A),
so pi(z)=pi(2z)/2 around the doubling cycle forces pi=0 on nonunits. Uniqueness: nullity of (P_U^T - I) mod q is 1 => nullity over Q <= 1.
Final check is on the full 2187-state chain with integers (N=0 on nonunits). usage: a7 a nproc"""
import sys, numpy as np
from multiprocessing import Pool
a=int(sys.argv[1]); NP=int(sys.argv[2]); M=3**a; D=(1<<(2*3**(a-1)))-1
i2=pow(2,-1,M)
tg=[((y*i2)%M, ((3*y+1)*i2)%M) for y in range(M)]
U=[y for y in range(M) if y%3]; ix={y:i for i,y in enumerate(U)}; n=len(U)
def primes(start,k):
    out=[];x=start
    while len(out)<k:
        x-=1
        if all(x%d for d in range(2,int(x**.5)+1)): out.append(x)
    return out
need=(D.bit_length()+30)//30+2
Q=primes(2**31,need)
def solve(q):
    A=np.zeros((n,n),dtype=np.int64); inv2=pow(2,-1,q)
    for y in U:
        for z in tg[y]: A[ix[z],ix[y]]=(A[ix[z],ix[y]]+inv2)%q
    for i in range(n): A[i,i]=(A[i,i]-1)%q
    B=A; r=0; piv=[]
    for c in range(n):
        nz=np.nonzero(B[r:,c])[0]
        if len(nz)==0: continue
        k=r+nz[0]
        if k!=r: B[[r,k]]=B[[k,r]]
        B[r]=B[r]*pow(int(B[r,c]),-1,q)%q
        rows=np.nonzero(B[:,c])[0]; rows=rows[rows!=r]
        if len(rows): B[rows]=(B[rows]-np.outer(B[rows,c],B[r]))%q
        piv.append(c); r+=1
        if r==n: break
    assert n-r==1,(q,n-r)
    ps=set(piv); f=[c for c in range(n) if c not in ps][0]
    v=np.zeros(n,dtype=np.int64); v[f]=1
    for i,c in enumerate(piv): v[c]=(-B[i,f])%q
    s=int(v.sum())%q; v=v*pow(s,-1,q)%q
    return q,[int(x)*D%q for x in v]
if __name__=="__main__":
    with Pool(NP) as p: out=p.map(solve,Q,chunksize=1)
    mods=[o[0] for o in out]; res=[o[1] for o in out]
    from functools import reduce
    P=reduce(lambda x,y:x*y,mods); co=[(P//q)*pow(P//q,-1,q) for q in mods]
    N=[0]*M
    for i,z in enumerate(U): N[z]=sum(v[i]*c for v,c in zip(res,co))%P
    assert max(N)<D
    ok=all(2*N[z]==sum(N[y]*tg[y].count(z) for y in range(M)) for z in range(M)) and sum(N)==D
    mx=max(N); arg=[z for z in range(M) if N[z]==mx]
    from math import gcd
    g=0
    for x in N: g=gcd(g,x)
    print(f"a={a} M={M} primes={len(mods)} nullity_units_mod_q=1 all primes; exact stationarity on full chain (integers)={ok}; sum=D:{sum(N)==D}; support=units:{all((N[z]>0)==(z%3!=0) for z in range(M))}; argmax={arg}; M*max/D={M*mx/D:.12f}; 2^a*max/D={(2**a)*mx/D:.12f}; gcd(N)={g}; max(N)={mx}")
