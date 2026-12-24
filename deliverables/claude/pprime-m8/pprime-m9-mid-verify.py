#!/usr/bin/env python3
"""Independent verifier for pprime-m9-mid-witnesses.txt: lines 'b t maskhi masklo'.
Reconstructs r from the odd-position mask (closed form), then simulates T^K directly (T(x)=x/2 or (3x+1)/2), and checks:
 (i) r < 2^K, (ii) the parity vector of the real orbit has odd steps exactly at the mask positions, (iii) odd count == b, (iv) T^K r == t mod 512.
Then checks that for every b in [BLO,BHI] all 256 classes (t mod 256) have both t and t+256 verified.  usage: verify.py K BLO BHI file"""
import sys
K,BLO,BHI=int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]); fn=sys.argv[4]
m=9; W=K+m; MOD=1<<W; inv3=pow(3,-1,MOD)
got={}; n=0
for line in open(fn):
    b,t,hi,lo=map(int,line.split()); mask=(hi<<64)|lo
    pos=[i for i in range(K) if mask>>i&1]; assert len(pos)==b
    u=(-sum(pow(inv3,j+1,MOD)*(1<<pos[j]) for j in range(b)))%MOD
    r=u%(1<<K); assert r<(1<<K)
    x=r; odd=[]
    for i in range(K):
        if x&1: odd.append(i); x=(3*x+1)//2
        else: x//=2
    assert odd==pos,(b,t)
    assert x%512==t,(b,t,x%512)
    got.setdefault(b,set()).add(t); n+=1
bad=[b for b in range(BLO,BHI+1) if not all((t in got.get(b,()) and t+256 in got.get(b,())) for t in range(256))]
print("verified",n,"witnesses by direct trajectory; fibres b in",BLO,"..",BHI,"with all 256 pair classes:",(BHI-BLO+1)-len(bad),"of",BHI-BLO+1,"; incomplete:",bad)
