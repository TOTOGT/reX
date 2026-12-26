# Counting lower bound for k*(m): class b below-only values v in [1, V], V=floor(3^b+(3/2)^b), 3 does not divide v,
# folded mod 2^m, plus C(k, b+j*2^(m-2)) itineraries of lifted classes (j>=1, b+j*2^(m-2)<=k).
# If total < 2^m then Full(k,m) fails (keys (b mod 2^(m-2), y) are fewer than 2^m).
# Uses: SharpLower bound T^k r < 3^b+(3/2)^b (Lean, SharpLower.lean) and Mod3Lemma (3 does not divide T^k r if b>=1).
import sys
from math import comb
def allowed_y(b,m):
    Q=1<<m; V=3**b+int((1.5)**b)+1  # safe upper bound (rounded up)
    ys=set()
    for v in range(1,V+1):
        if v%3: ys.add(v%Q)
    return len(ys)   # y=0 reachable only via v multiple of Q (not div by 3) handled by loop
def bstar(m):
    Q=1<<m; need=Q+3*((Q-1)//3)+1
    b=1
    while 3**b>=need: b-=1
    b=0
    while 3**(b+1)<need: b+=1
    return b+1 if False else b
def run(m):
    Q=1<<m; step=1<<(m-2)
    need=Q+3*((Q-1)//3)+1
    b=max(bb for bb in range(1,60) if 3**bb<need)
    a=allowed_y(b,m) if 3**b<10**7 else None
    res=[]
    for k in range(b+step-2,b+step+4):
        lifted=sum(comb(k,b+j*step) for j in range(1,(k-b)//step+1))
        tot=a+lifted
        res.append((k,a,lifted,tot,tot<Q))
    return b,res
for m in map(int,sys.argv[1:]):
    b,res=run(m); print("m=%d class b*=%d (largest b with 3^b < 2^m+3*floor((2^m-1)/3)+1)"%(m,b))
    for k,a,l,t,ok in res: print("  k=%d allowed_y=%d lifted_itins=%d total<=%d  2^m=%d  %s"%(k,a,l,t,1<<m,"NOT Full (bound proves)" if ok else "bound inconclusive"))
