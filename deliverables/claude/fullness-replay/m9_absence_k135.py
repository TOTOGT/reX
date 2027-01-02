#!/usr/bin/env python3
"""Certify Full(135,9) fails: class s=6 (b in {6,134} only, since 6+256>135).
b=6 y-set: exhaustive (m9_small_b.c, output m9_b6_k135.txt). b=134: exhaustive, 135 subsets (here)."""
import itertools
k=135;K=1<<k
miss=set(map(int,open('m9_b6_k135.txt').read().split("missing:")[1].split()))
got=set()
b=134
for P in itertools.combinations(range(k),b):
    D=sum(3**(b-1-i)<<j for i,j in enumerate(P)); r=(-D*pow(3,-b,K))%K; assert (3**b*r+D)%K==0
    got.add(((3**b*r+D)>>k)%512)
left=sorted(miss-got)
print("b=6 misses",len(miss),"; b=134 covers",len(miss&got),"; certified absent keys (6,y):",len(left)); print(left)
