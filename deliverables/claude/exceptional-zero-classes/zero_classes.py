#!/usr/bin/env python3
"""For k=d+c+1 and each zero count z, do words of length k with exactly z zeros hit every residue mod 2^m?
Endpoint of itinerary word w (w_i=1 odd): D=sum_{w_i=1} 3^(ones after i) 2^i ; r=(-D*3^-b) mod 2^k ; T^k r=(3^b r+D)>>k.
Exact enumeration of zero positions when C(k,z) <= LIMIT, else random sampling (reported as sampled)."""
import sys, itertools, random
from math import comb, log
def cval(m):
    c=0;P=1
    while P<2**(m+1): P*=3;c+=1
    return c
KATT={1:2,2:6,3:9,4:11,5:14,6:16,7:18,8:20,9:22,10:25,11:27,12:29}
def endpoint(zs,k,M):
    zset=set(zs); b=k-len(zs)
    D=0; ones_after=0
    for i in range(k-1,-1,-1):
        if i not in zset:
            D+=pow(3,ones_after)*(1<<i); ones_after+=1
    inv=pow(3,-b,1<<k)
    r=(-D*inv)%(1<<k)
    return ((pow(3,b)*r+D)>>k)%M
def run(m,limit=300000,budget=2*10**6):
    M=1<<m; d=M//4; c=cval(m); k=d+c+1; a=KATT.get(c)
    zmax=a-c-1
    print(f"m={m} d={d} c={c} k={k} a=k_c={a} exceptional z range [2,{zmax}]")
    for z in range(2,zmax+3):
        n=comb(k,z); seen=set()
        if n<=limit:
            it=itertools.combinations(range(k),z); mode="exact"
        else:
            rng=random.Random(m*100+z)
            it=(tuple(sorted(rng.sample(range(k),z))) for _ in range(limit)); mode="sampled"
        cnt=0
        for zs in it:
            seen.add(endpoint(zs,k,M)); cnt+=1
            if len(seen)==M: break
        print(f"  z={z:2d} words={n if n<10**12 else '>1e12'} tried={cnt} {mode} residues={len(seen)}/{M} {'FULL' if len(seen)==M else ''}")
if __name__=="__main__":
    for m in map(int,sys.argv[1:]): run(m)
