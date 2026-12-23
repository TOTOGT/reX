#!/usr/bin/env python3
"""usage: dumpkeys k m | recrank_dump.py m   (keys 'b t', b mod 2^(m-2))"""
import sys
from recrank import rec_rank
m=int(sys.argv[1]); Q=1<<m
S=[]
for line in sys.stdin:
    b,t=map(int,line.split()); S.append((pow(3,b,Q),t))
print(f"m={m} keys={len(S)} recursive rank={rec_rank(S,m)}")
