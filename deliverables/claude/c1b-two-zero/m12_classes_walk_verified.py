# m=12, k=1034: classes c (b=c odd steps, b<=1034, no lift for c>=11). Witness per residue of Z/4096 by a random walk over
# odd-position sets (move one odd position by +-1 into a free slot: O(1) update of v = D*2^-k mod 3^c).
# v = sum_j 3^(c-1-j) 2^(p_j-k) mod 3^c ; y = v mod 4096 = T^k r mod 4096. Witnesses are re-verified by verify_gmp.py (direct T iteration).
import random, sys, json, time, hashlib
from gmpy2 import mpz, invert, powmod
k=1034; Q=4096
cs=[int(x) for x in sys.argv[1].split(",")]; out=sys.argv[2]; random.seed(int(sys.argv[3]))
res={}
for c in cs:
    N=mpz(3)**c; inv2=invert(mpz(2),N); t0=time.time()
    ps=sorted(random.sample(range(k),c))
    occ=[False]*k
    for p in ps: occ[p]=True
    w3=[powmod(3,c-1-j,N) for j in range(c)]           # weight of rank j
    p2=[powmod(inv2,k-p,N) for p in range(k)]          # 2^(p-k)
    v=sum(w3[j]*p2[ps[j]] for j in range(c))%N
    wit={}; steps=0; w3full=[mpz(3)**(c-1-j) for j in range(c)]
    def rec():
        y=int(v%Q)
        if y not in wit: wit[y]=list(ps)
    rec()
    while len(wit)<Q and time.time()-t0<600:
        j=random.randrange(c); d=random.choice((-1,1)); q=ps[j]+d; steps+=1
        if 0<=q<k and not occ[q]:
            v=(v+w3[j]*(p2[q]-p2[ps[j]]))%N
            occ[ps[j]]=False; occ[q]=True; ps[j]=q
            if steps%3==0: rec()
        if steps%50000==0 and c>1000: pass
    print(f"class {c}: witnessed {len(wit)}/{Q} after {steps} steps ({time.time()-t0:.0f}s)",flush=True)
    # inline independent verification by direct iteration of T
    M=mpz(1)<<k; i3=invert(mpz(3)**c,M); bad=0; h=hashlib.sha256()
    for y in sorted(wit):
        pl=wit[y]; D=mpz(0)
        for j,p in enumerate(pl): D+=w3full[j]<<p
        x=(-D*i3)%M; pi=0; ok=len(pl)==c and len(set(pl))==c
        for i in range(k):
            if x&1:
                if pi>=c or pl[pi]!=i: ok=False;break
                pi+=1; x=(3*x+1)>>1
            else:
                if pi<c and pl[pi]==i: ok=False;break
                x>>=1
        if not ok or pi!=c or int(x%Q)!=y: bad+=1
        h.update(("%d:%s;"%(y,",".join(map(str,pl)))).encode())
    print(f"  class {c} verified {len(wit)} failures {bad} sha256 {h.hexdigest()}",flush=True)
    res[c]={"witnessed":len(wit),"failures":bad,"sha256":h.hexdigest()}
    del wit
json.dump(res,open(out,"w"),separators=(",",":"))
