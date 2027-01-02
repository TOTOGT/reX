# Rigorous counting lower bound for the P' threshold K(m): largest k such that some label l has
# sum over real b=l mod 2^(m-3)... of min(pairclasses_range(b), C(k,b)//2) < 2^(m-1)  (then P' not full at k).
# Only valid when k < 2^(m-2) (real b = b mod 2^(m-2)); stops there.
from math import comb
import sys
def pair_range(b,m):
    M=1<<m;H=M>>1
    if b==0: return 1   # all-even itinerary: v=0, single endpoint
    vmax=3**b+(3**b)//(2**b) +1  # safe: v < 3^b+(3/2)^b, use ceil bound
    if vmax>=10*M: return H   # no information
    ok=[v%M for v in range(vmax+1) if v%3]
    S=set(ok); return sum(1 for t in range(H) if t in S and (t+H) in S)
def notfull(k,m):
    H=1<<(m-1); L=1<<(m-3); best=None
    for l in range(L):
        tot=0;b=l
        while b<=k:
            tot+=min(pair_range(b,m) if b<60 else H, comb(k,b)//2 if b<=k else 0, H)
            b+=L
        if tot<H: return l,tot
    return None
for m in range(4,int(sys.argv[1])+1):
    kmax=(1<<(m-2))-1; last=0
    for k in range(1,kmax+1):
        if notfull(k,m): last=k
    print("m",m,"counting shows P' not full for k <=",last,"so K(m) >=",last+1, "(valid range k<",kmax+1,")",flush=True)
