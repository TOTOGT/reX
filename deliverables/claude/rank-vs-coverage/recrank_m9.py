#!/usr/bin/env python3
"""Upper bound for rank(cutMat k 9), k<=135: remove the 74 certified-absent keys (class b=6, a=3^6 mod 512)
listed in ../fullness-replay/m9_absence_k135_output.txt from the full key set; rank is monotone in the key set."""
import ast
from recrank import rec_rank, allkeys
lines=open('../fullness-replay/m9_absence_k135_output.txt').read().splitlines()
absent=ast.literal_eval(lines[1]); assert len(absent)==74 and len(set(absent))==74
a6=pow(3,6,512)
K=allkeys(9)
print("full m=9:",len(K),rec_rank(K,9),"target",(4**9+20)//6)
A=set(absent)
S=[k for k in K if not (k[0]==a6 and k[1] in A)]
print("keys present:",len(S),"minus",len(K)-len(S))
print("recursive rank minus 74 absent:",rec_rank(S,9))
