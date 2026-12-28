#!/usr/bin/env python3
"""B11: exact stationary law of the equal-weight chain A(x)=x/2, B(x)=(3x+1)/2 on Z/3^a (division by 2 = multiplication by inverse of 2).
Checks: B not injective mod 3^a (a>=1); stationary law unique, nonuniform; TV of the x=1 cycle against pi_a. Exact Fractions."""
from fractions import Fraction as F
def law(a):
    M=3**a; inv2=pow(2,-1,M)
    A=lambda x:(x*inv2)%M
    B=lambda x:((3*x+1)*inv2)%M
    # solve pi = (1/2)(pi A + pi B), sum=1, by Gaussian elimination over Fractions
    P=[[F(0)]*M for _ in range(M)]
    for x in range(M):
        P[x][A(x)]+=F(1,2); P[x][B(x)]+=F(1,2)
    # (P^T - I) pi = 0 with last row replaced by sum=1
    Mat=[[P[j][i]-(1 if i==j else 0) for j in range(M)]+[F(0)] for i in range(M)]
    Mat[-1]=[F(1)]*M+[F(1)]
    n=M
    for c in range(n):
        p=next(r for r in range(c,n) if Mat[r][c]!=0); Mat[c],Mat[p]=Mat[p],Mat[c]
        pv=Mat[c][c]; Mat[c]=[v/pv for v in Mat[c]]
        for r in range(n):
            if r!=c and Mat[r][c]!=0:
                f=Mat[r][c]; Mat[r]=[u-f*v for u,v in zip(Mat[r],Mat[c])]
    pi=[Mat[i][n] for i in range(n)]
    # verify stationarity
    for y in range(M):
        assert sum(pi[x]*P[x][y] for x in range(M))==pi[y]
    imgB=len({B(x) for x in range(M)})
    # x=1 cycle {1,2} empirical law on T-orbit residues mod 3^a
    emp=[F(0)]*M; emp[1%M]+=F(1,2); emp[2%M]+=F(1,2)
    tv=sum(abs(e-p) for e,p in zip(emp,pi))/2
    tvu=sum(abs(e-F(1,M)) for e in emp)/2
    return pi,imgB,tv,tvu
for a in (1,2,3):
    pi,imgB,tv,tvu=law(a); M=3**a
    print(f"a={a}: |B(Z/{M})|={imgB} (<{M} => not bijective); pi uniform? {len(set(pi))==1}; support size {sum(1 for p in pi if p)}; "
          f"sum of pi on multiples of 3 = {sum(pi[x] for x in range(0,M,3))}; TV(cycle,pi)={tv}; TV(cycle,uniform)={tvu}")
    if a==1: print("   pi_1 =",[str(p) for p in pi])
