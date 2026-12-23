#!/usr/bin/env python3
"""Certified absent keys of Full(134,9). Classes b mod 128 = 5 (b in {5,133}) and 6 (b in {6,134}); for k=134 these are the only
classes with a missing key found by m9_witness (65171/65536). Small b exhaustive in C (m9_small_b), large b exhaustive here.
Writes the certified-absent key list (s,y) and cross-checks it against the witness search missing set."""
import itertools, json, sys
k=134;K=1<<k
def ysets_big(b):
    got=set()
    for P in itertools.combinations(range(k),b):
        D=sum(3**(b-1-i)<<j for i,j in enumerate(P)); r=(-D*pow(3,-b,K))%K; assert (3**b*r+D)%K==0
        got.add(((3**b*r+D)>>k)%512)
    return got
def miss(f): return set(map(int,open(f).read().split("missing:")[1].split()))
absent={}
for s,small,big,f in ((5,5,133,'m9_b5_k134.txt'),(6,6,134,'m9_b6_k134.txt')):
    left=sorted(miss(f)-ysets_big(big)); absent[s]=left; print("class",s,"absent",len(left))
json.dump({str(s):v for s,v in absent.items()},open('m9_absent_k134.json','w'))
