#!/usr/bin/env python3
"""z=3 only variant of three_zero.py (same endpoint code, imported). Usage: three_only.py m lo hi"""
import sys, itertools
from three_zero import endpoint
m,lo,hi=map(int,sys.argv[1:4]); M=1<<m
for k in range(lo,hi):
    S=set()
    for zs in itertools.combinations(range(k),3): S.add(endpoint(k,zs)[0]%M)
    print("m=%d k=%d missing3=%d"%(m,k,M-len(S)),flush=True)
