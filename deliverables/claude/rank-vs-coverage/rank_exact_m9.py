#!/usr/bin/env python3
"""Exact rank(cutMat k 9) for k=134,135: found witness set (all verified by iteration) equals full set minus certified absent keys,
so lower bound (rank of found set) = upper bound (rank of full minus absent). Needs keys_m9_k{k}.json (m9_witness_dump.py k 9 8000 1)
and ../fullness-replay/m9_absent_k134.json (k=134), m9_absence_k135_output.txt (k=135)."""
import json,ast
from recrank import rec_rank, allkeys
K=allkeys(9)
def run(k,absent_by_s):
    found={(pow(3,s,512),y) for s,y in json.load(open(f"keys_m9_k{k}.json"))}
    ab={(pow(3,s,512),y) for s,ys in absent_by_s.items() for y in ys}
    up=[x for x in K if x not in ab]
    print("k",k,"found",len(found),"full-absent",len(up),"same set:",found==set(up),"rank",rec_rank(sorted(found),9),rec_rank(up,9))
a134=json.load(open('../fullness-replay/m9_absent_k134.json')); run(134,{int(s):v for s,v in a134.items()})
a135=ast.literal_eval(open('../fullness-replay/m9_absence_k135_output.txt').read().splitlines()[1])
python_=None
run(135,{6:a135})
