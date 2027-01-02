#!/usr/bin/env python3
"""Smallest k such that length-k words with exactly z zeros hit every residue mod 2^m (exact enumeration)."""
import sys, itertools
from zero_classes import endpoint
def covers(k,z,m):
    M=1<<m; seen=set()
    for zs in itertools.combinations(range(k),z):
        seen.add(endpoint(zs,k,M))
        if len(seen)==M: return True
    return False
for m in range(4,int(sys.argv[1])+1):
    for z in (2,3):
        k=z+1
        while not covers(k,z,m): k+=1
        d=1<<(m-2)
        print(f"m={m} z={z} min_k={k}  (d={d}, sqrt(2M)={(2<<m)**0.5:.1f})",flush=True)
