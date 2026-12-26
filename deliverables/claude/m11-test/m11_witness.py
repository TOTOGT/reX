#!/usr/bin/env python3
"""Coverage test Full(k,m): keys (b mod 2^(m-2), T^k r mod 2^m), r<2^k, T = shortcut Collatz map.
Witness = odd-step positions j_0<..<j_{b-1} in [0,k); D=sum 3^(b-1-i) 2^(j_i); r=-D*3^-b mod 2^k.
Sampling = random restarts plus random 'slide' moves (one position moved between its neighbours, O(1) update of D).
Every recorded key is re-verified at the end by iterating T k times from r.
usage: m11_witness.py k m restarts moves seed [bmin bmax]"""
import sys, random, math, itertools, pickle
from multiprocessing import Pool
k,m,R,MV,seed=map(int,sys.argv[1:6])
BMIN=int(sys.argv[6]) if len(sys.argv)>6 else 0
BMAX=int(sys.argv[7]) if len(sys.argv)>7 else k
EXTRA=int(sys.argv[8]) if len(sys.argv)>8 else 150000
M=1<<m; ordm=1<<(m-2); K=1<<k; MK=K-1
p3=[3**i for i in range(k+2)]
def run(b):
    rnd=random.Random(seed*100003+b)
    inv=pow(p3[b],-1,K) if b else 0
    found={}
    if b==0: return b,{0:0}
    pb=p3[b]
    def rec(P):
        D=0;e=b-1
        for j in P:
            D+=p3[e]<<j;e-=1
        r=(-D*inv)&MK
        y=((pb*r+D)>>k)&(M-1)
        if y not in found: found[y]=r
    ext=min(b,k-b)
    if ext<=12:
        if math.comb(k,ext)<=400000:
            for Q in itertools.combinations(range(k),ext):
                if ext==b: rec(Q)
                else:
                    S=set(Q); rec([j for j in range(k) if j not in S])
        else:
            for _ in range(EXTRA):
                Q=rnd.sample(range(k),ext)
                if ext==b: rec(sorted(Q))
                else:
                    S=set(Q); rec([j for j in range(k) if j not in S])
    for _ in range(R):
        P=sorted(rnd.sample(range(k),b))
        D=0;e=b-1
        for j in P:
            D+=p3[e]<<j;e-=1
        for t in range(MV):
            r=(-D*inv)&MK
            y=((pb*r+D)>>k)&(M-1)
            if y not in found: found[y]=r
            i=rnd.randrange(b)
            lo=P[i-1]+1 if i else 0
            hi=P[i+1] if i+1<b else k
            if hi-lo<2: continue
            nj=rnd.randrange(lo,hi)
            D+=p3[b-1-i]*((1<<nj)-(1<<P[i]))
            P[i]=nj
    return b,found
def verify(item):
    (s,y),(b,r)=item
    x=r;c=0
    for _ in range(k):
        if x&1: x=(3*x+1)//2;c+=1
        else: x>>=1
    return not(c==b and x%M==y and b%ordm==s)
if __name__=="__main__":
    seen={}
    with Pool(2) as pool:
        for b,found in pool.imap_unordered(run,range(BMIN,min(BMAX,k)+1)):
            for y,r in found.items():
                seen.setdefault((b%ordm,y),(b,r))
    tot=ordm*M
    pickle.dump(seen,open(f"seen_k{k}_m{m}_seed{seed}.pkl","wb"))
    print(f"k={k} m={m} keys={len(seen)}/{tot} (before verify)",flush=True)
    with Pool(2) as pool:
        bad=sum(pool.imap_unordered(verify,seen.items(),chunksize=2000))
    print(f"verify_mismatch={bad}")
    from collections import Counter
    miss=Counter(s for s in range(ordm) for y in range(M) if (s,y) not in seen)
    print("missing by class:",sorted(miss.items())[:80])
