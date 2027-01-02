"""Test candidate mechanisms for P' fullness: pairs of itineraries (r, r') of the same length k with the same odd count b
(so the same slope a) and endpoints differing by exactly h=2^(m-1) mod 2^m.
Mechanism A (naive): r' = r + 2^(k-1) c.  Mechanism B: scan, for each realized pair, the 2-adic valuation v of r'-r (where r<r'<2^k)."""
import sys
from collections import defaultdict
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def info(r,k):
    x=r;b=0
    for _ in range(k):
        b+=x&1; x=T(x)
    return b,x
m=int(sys.argv[1]); k=int(sys.argv[2]); Q=1<<m; h=Q>>1
# Mechanism A
okA=0;tot=0;badb=0
for r in range(1<<(k-1)):
    b,x=info(r,k); b2,x2=info(r+(1<<(k-1)),k); tot+=1
    if b2!=b: badb+=1
    elif (x2-x)%Q==h: okA+=1
print(f"A: r'=r+2^(k-1): tested {tot}; odd count differs in {badb}; same b and endpoint diff = h in {okA}")
# Mechanism B: for each fibre (b), group endpoints; find pairs with endpoints differing by h; record v2(r'-r) of the pair of smallest valuation spread
import math
byb=defaultdict(lambda: defaultdict(list))
for r in range(1<<k):
    b,x=info(r,k); byb[b][x%Q].append(r)
stat=defaultdict(int); classes=0; found=0
for b,d in byb.items():
    for t in range(h):
        if t in d and (t+h) in d:
            classes+=1
            best=-1
            for r in d[t][:200]:
                for r2 in d[t+h][:200]:
                    v=(r^r2)  # highest set bit of xor gives the first differing bit from the top; use low valuation:
                    dd=abs(r-r2); lv=(dd&-dd).bit_length()-1
                    best=max(best,lv)
            stat[best]+=1
print(f"B: fibre pairs (b,t),(b,t+h) realized: {classes}; best (max) 2-adic valuation of r-r' among sampled pairs: {dict(sorted(stat.items()))}")
