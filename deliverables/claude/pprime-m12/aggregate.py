#!/usr/bin/env python3
"""Aggregate witness file 'b t pos...' (only after pprime_wit_verify.py asserted every line): per label b mod 2^(MM-3), count classes t mod 2^(MM-1) with (t,t+H) both present in a single real fibre b. usage: aggregate.py MM file..."""
import sys
MM=int(sys.argv[1]); H=1<<(MM-1); LAB=1<<(MM-3); got={}
for fn in sys.argv[2:]:
    for line in open(fn):
        p=line.split(None,2); got.setdefault(int(p[0]),set()).add(int(p[1]))
lab={}
for b,ts in got.items(): lab.setdefault(b%LAB,set()).update(t for t in range(H) if t in ts and t+H in ts)
short=sorted((l,len(lab.get(l,()))) for l in range(LAB) if len(lab.get(l,()))<H)
print("labels full:",LAB-len(short),"of",LAB,"; short:",short[:30])
