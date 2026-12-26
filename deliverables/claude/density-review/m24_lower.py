#!/usr/bin/env python3
"""Own check (claude, 24 Dec) of the counting lower-density regime at m=24: M=2^24, d=M/4, c=min{j:3^j>=2M}, P=3^(c-1),
V={1<=v<P, 3 not dividing v}, n=d+c, L=#residues mod M not hit by V. If L>n, counting alone gives k*(24)>n, i.e. k*(24)>=d+c+1
(ChatGPT's untested m=24 prediction 4194321 = d+c+1). Lower bound only; no upper bound claimed."""
import numpy as np
m=24;M=1<<m;d=M//4
c=0;p=1
while p<2*M: p*=3;c+=1
P=3**(c-1)
v=np.arange(1,P,dtype=np.int64); v=v[v%3!=0]
hit=np.zeros(M,dtype=bool); hit[v%M]=True
L=int(M-hit.sum()); n=d+c
print("m",m,"c",c,"P",P,"P<=M",P<=M,"L_brute",L,"L_formula",M-2*P//3,"n",n,"L>n",L>n,"=> k*(24) >=",n+1 if L>n else "counting alone insufficient")
