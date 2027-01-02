#!/usr/bin/env python3
"""Independent recomputation of ChatGPT's m22-density-certificate lower-density.md (own code; arithmetic and density only).
Definitions taken from the note: M=2^m, d=M/4, c=min{j: 3^j>=2M}, P=3^(c-1), V={1<=v<P: 3 does not divide v}, n=d+c,
L(m)=#residues mod M not hit by V.  Claim: L>n for a set of m of natural density log_3(15/8)."""
from mpmath import mp, mpf, log, floor
mp.prec=200
def c_of(M):
    j=0;p=1
    while p<2*M: p*=3;j+=1
    return j
# (1) brute force L(m) for m=4..22, compared with the closed forms of the note and with the real formulas
def L_brute(m):
    M=1<<m;c=c_of(M);P=3**(c-1)
    hit=bytearray(M)
    for v in range(1,P):
        if v%3: hit[v%M]=1
    return M-sum(hit),c,P
def L_formula(m):
    M=1<<m;c=c_of(M);P=3**(c-1)
    if P<=M: return M-2*P//3
    return (M-1)//3+M//3-P//3+1
bad=0
for m in range(4,23):
    Lb,c,P=L_brute(m);Lf=L_formula(m)
    n=(1<<m)//4+c
    print(f"m={m} c={c} P/M={P/(1<<m):.4f} L_brute={Lb} L_formula={Lf} n={n} L>n={Lb>n}")
    bad+= (Lb!=Lf)
print("brute vs formula mismatches m=4..22:",bad)
Lb,c,P=L_brute(22); print("m=22: L-n =",Lb-((1<<22)//4+c))
# (2) count favourable m in 4..10000 with exact integers (own incremental c)
hits=0;N=0;mism=0
alpha=log(2,3)
thr=log(mpf(8)/5,3)           # f_m > thr  <=> P/M < 5/4
hits_f=0
for m in range(4,10001):
    M=1<<m;c=c_of(M) if m<200 else None
    if c is None:
        # c-1 = floor((m+1) log_3 2) by the note; verify exactly: 3^(c-1) < 2M <= 3^c
        c=int(floor((m+1)*alpha))+1
        assert 3**(c-1)<2*M<=3**c, m
    P=3**(c-1)
    L=M-2*P//3 if P<=M else (M-1)//3+M//3-P//3+1
    fav=L>M//4+c
    hits+=fav;N+=1
    f=(m+1)*alpha-floor((m+1)*alpha)
    hits_f+= (f>thr)
    mism+= (fav!=(f>thr))
print("favourable m in 4..10000:",hits,"of",N,hits/N,"; log_3(15/8) =",float(1-thr))
print("count with frac((m+1)alpha)>log_3(8/5):",hits_f,"; indices where L>n and the rotation test disagree:",mism)
