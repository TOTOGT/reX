import json,sys
from recrank import rec_rank
for k in map(int,sys.argv[1:]):
    S=[(pow(3,s,512),y) for s,y in json.load(open(f"keys_m9_k{k}.json"))]
    print("k",k,"found keys",len(S),"rank of found set (lower bound for rank(cutMat k 9)):",rec_rank(S,9),"saturation",(4**9+20)//6,flush=True)
