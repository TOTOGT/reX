"""Poisson model: each residue hit Poisson(lambda_k=C(k,3)/2^m) independently across residues AND across k (the latter is false: images at k, k+1 are strongly correlated).
Predicted last gap = largest k with P(some gap at k') accumulating; report k where E[#gap residues at k] = 0.5 (median-ish) and the model's expected number of gap k's >= observed last gap."""
import math
obs={6:12,7:17,8:22,9:29,10:40,11:48,12:65,13:84,14:101,15:137,16:166,17:218,18:291,19:361,20:485}
from math import comb
for m,o in obs.items():
    M=1<<m
    e=lambda k: M*math.exp(-comb(k,3)/M)
    kk=next(k for k in range(3,2000) if e(k)<0.5)
    tail=sum(e(k) for k in range(o+1,2000))   # expected number of gap residues at k>observed last gap
    print("m=%2d obs_last_gap=%3d  model: first k with E[gaps]<0.5 is %3d ; E[total gap residues over k>obs]=%.3f ; E[gaps at obs]=%.3f"%(m,o,kk,tail,e(o)))
