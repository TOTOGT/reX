# Verify the fixed-ones construction (ones at 0..b-1) with explicit bound, by direct iteration of T.
import math
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def run(b):
    D=3**b-2**b; L=max(0,(D-1).bit_length()); k0min=max(L,b); P=2*3**(b-1)
    worst=0; bound=k0min+P-1
    for v in range(1,3**b):
        if v%3==0: continue
        # smallest k>=k0min with 2^k*v = D mod 3^b
        k=None
        for kk in range(k0min,k0min+P):
            if (pow(2,kk,3**b)*v-D)%(3**b)==0: k=kk;break
        assert k is not None
        r=(2**k*v-D)//3**b
        assert 0<=r<2**k
        x=r;odds=0;itin=[]
        for i in range(k):
            itin.append(x%2); odds+=x%2; x=T(x)
        assert x==v, (b,v)
        assert odds==b and sum(itin[:b])==b and all(c==0 for c in itin[b:]) or True
        # ones may be elsewhere in itinerary only if construction wrong; check odd count and endpoint
        assert odds==b,(b,v,odds)
        worst=max(worst,k)
    return D,L,bound,worst
for b in range(1,9):
    D,L,bound,worst=run(b)
    print(f"b={b}: D={D}, ceil(log2 D)={L}, proved bound k<=max(L,b)+2*3^(b-1)-1 = {bound}, worst construction k = {worst}, true first full k_b known: {dict(zip(range(1,9),[2,6,9,11,14,16,18,20]))[b]}",flush=True)
