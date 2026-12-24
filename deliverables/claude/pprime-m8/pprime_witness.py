#!/usr/bin/env python3
"""Random witness search + direct verification for P' classes (any K, MM).  For each real b in a list, sample random itineraries with
exactly b odd steps (positions chosen uniformly), build r from u = -sum_j 3^{-j} 2^{n_j} mod 2^(K+MM), r = u mod 2^K, and keep r only after
re-simulating T^K r directly (parity pattern, odd count, endpoint).  A class (b, t mod 2^(MM-1)) is covered when both t and t+2^(MM-1) were
verified in that fibre.  Output: per label (b mod 2^(MM-3)) the number of covered classes in the union of its real fibres.
usage: pprime_witness.py K MM SAMPLES b1,b2,...  (ranges a-b allowed)"""
import sys, random
from multiprocessing import Pool
K=int(sys.argv[1]); MM=int(sys.argv[2]); N=int(sys.argv[3])
bs=[]
for part in sys.argv[4].split(','):
    if '-' in part: a,b=part.split('-'); bs+=list(range(int(a),int(b)+1))
    else: bs.append(int(part))
W=K+MM; MOD=1<<W; inv3=pow(3,-1,MOD); IP=[pow(inv3,j,MOD) for j in range(K+2)]
M=1<<MM; H=M>>1; LAB=1<<(MM-3)
def fibre(b):
    rnd=random.Random(1000003*b+K); have={}
    p3b=pow(3,b,M)
    for _ in range(N):
        pos=sorted(rnd.sample(range(K),b))
        u=0
        for j,n in enumerate(pos,1): u+=IP[j]<<n
        u=(-u)%MOD; r=u%(1<<K); t=(-p3b*(u>>K))%M
        if t in have: continue
        have[t]=pos
    # verify by direct trajectory
    ok={}
    for t,pos in have.items():
        u=(-sum(IP[j]<<n for j,n in enumerate(pos,1)))%MOD; r=u%(1<<K); x=r; odd=[]
        for i in range(K):
            if x&1: odd.append(i); x=(3*x+1)//2
            else: x//=2
        if odd==pos and x%M==t: ok[t]=1
    cls=set(t for t in range(H) if t in ok and t+H in ok)
    return b,cls
if __name__=="__main__":
    with Pool(2) as p: res=p.map(fibre,bs,chunksize=1)
    lab={}
    for b,cls in res: lab.setdefault(b%LAB,set()).update(cls)
    for l in sorted(lab): print("label",l,"covered",len(lab[l]),"/",H,"(real fibres sampled:",[b for b,_ in res if b%LAB==l],")")
