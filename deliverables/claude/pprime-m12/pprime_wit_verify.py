#!/usr/bin/env python3
"""Verify witnesses 'b t pos...' (odd-step positions) from pprime-wit-big.cpp: rebuild r from the closed form, simulate the real orbit T^K r,
check parity pattern == positions, endpoint == t mod 2^MM, then report per label (b mod 2^(MM-3)) the number of classes t mod 2^(MM-1) that have
a verified pair (t, t+2^(MM-1)) in a single real fibre (union over the label's fibres).  usage: verify.py K MM file"""
import sys
K,MM=int(sys.argv[1]),int(sys.argv[2]); W=K+MM; MOD=1<<W; inv3=pow(3,-1,MOD); M=1<<MM; H=M>>1; LAB=1<<(MM-3)
IP=[pow(inv3,j,MOD) for j in range(K+2)]
got={}; n=0
for line in open(sys.argv[3]):
    v=list(map(int,line.split())); b,t,pos=v[0],v[1],v[2:]; assert len(pos)==b and pos==sorted(pos)
    u=(-sum(IP[j]<<p for j,p in enumerate(pos,1)))%MOD; x=u%(1<<K); odd=[]
    for i in range(K):
        if x&1: odd.append(i); x=(3*x+1)//2
        else: x//=2
    assert odd==pos and x%M==t,(b,t)
    got.setdefault(b,set()).add(t); n+=1
lab={}
for b,ts in got.items():
    lab.setdefault(b%LAB,set()).update(t for t in range(H) if t in ts and t+H in ts)
full=[l for l in lab if len(lab[l])==H]
print("K=%d MM=%d verified %d witnesses; labels with all %d classes: %d of %d labels present; labels short:"%(K,MM,n,H,len(full),len(lab)),sorted((l,len(lab[l])) for l in lab if len(lab[l])<H)[:20], "missing labels:",[l for l in range(LAB) if l not in lab][:20])
