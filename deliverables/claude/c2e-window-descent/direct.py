# Direct iteration (no formula) of the shortcut map T for L steps from every x in [2^L, 2^(L+1)).
# Compare: descent x_L < x  vs  3^b < 2^L (b = odd steps seen). Also count vs exact binomial P(L).
from math import comb
def run(L):
    lo=1<<L; bad_up=0; bad_dn=0; desc=0; smallest=None
    for x in range(lo,2*lo):
        y=x;b=0
        for _ in range(L):
            if y&1: y=(3*y+1)>>1;b+=1
            else: y>>=1
        d = y<x
        pred = 3**b < lo
        desc+=d
        if d!=pred:
            if smallest is None: smallest=(x,b,d,pred)
            if pred: bad_dn+=1
            else: bad_up+=1
    # exact binomial count: itineraries with 3^b<2^L, each occurs for exactly one x in the interval
    P=sum(comb(L,b) for b in range(L+1) if 3**b<lo)
    return desc,P,bad_up,bad_dn,smallest
for L in range(2,25):
    desc,P,bu,bd,sm=run(L)
    print(f"L={L} descents={desc} binomial_count={P} equal={desc==P} mismatches={bu+bd} first_mismatch={sm}",flush=True)
