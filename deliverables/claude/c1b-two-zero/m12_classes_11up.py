# m=12, k=1034: classes c=11.. (b=c odd steps, below-only, no lift since c+1024>1034). Witness per residue of Z/4096 via random
# one-sets; endpoint v = D*2^(-k) mod 3^c with D = sum_j 3^(c-1-j) 2^(p_j) (p_0<...<p_{c-1} positions of odd steps).
# Same-worker generation; witnesses are re-verified by check_class_witnesses.py (direct iteration).
import random, sys, json, time
k=1034; Q=4096
p3=[3**i for i in range(k+2)]
c0,c1,budget=int(sys.argv[1]),int(sys.argv[2]),float(sys.argv[3]); random.seed(5)
res={}
for c in range(c0,c1+1):
    N3=p3[c]; inv=pow(2,-k,N3); wit={}; t0=time.time(); tries=0
    while len(wit)<Q and time.time()-t0<budget:
        ps=sorted(random.sample(range(k),c)); tries+=1
        D=0
        for j,p in enumerate(ps): D+=p3[c-1-j]<<p
        y=((D*inv)%N3)%Q
        if y not in wit: wit[y]=ps
    print(f"class {c}: witnessed {len(wit)}/{Q} after {tries} samples ({time.time()-t0:.0f}s)",flush=True)
    res[c]={"witnessed":len(wit),"witnesses":{str(r):w for r,w in wit.items()}}
json.dump(res,open(f"m12_classes_{c0}_{c1}.json","w"),separators=(",",":"))
