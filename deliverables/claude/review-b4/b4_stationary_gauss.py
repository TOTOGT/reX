# Independent recompute (claude, 26 Dec 2026): stationary law of the fair affine chain mod 3^a
# x -> x/2 or (3x+1)/2 (each prob 1/2, arithmetic mod M=3^a, 1/2 = (M+1)/2), solved by exact
# rational Gaussian elimination (Fractions), NOT by the doubling-cycle recurrence.
from fractions import Fraction
from math import gcd
import sys
def solve(a):
    M=3**a; h=(M+1)//2
    # pi P = pi ; build columns: unknown pi[0..M-1]; equation for each y: pi[y] = sum_x pi[x]*P(x,y)
    P=[[0]*M for _ in range(M)]  # P[y][x] coefficient (as integer count, prob = count/2)
    for x in range(M):
        P[(x*h)%M][x]+=1
        P[((3*x+1)*h)%M][x]+=1
    # equations: 2*pi[y] - sum_x P[y][x] pi[x] = 0 ; replace last by sum pi = 1
    A=[[Fraction(0)]*(M+1) for _ in range(M)]
    for y in range(M):
        for x in range(M): A[y][x]=Fraction(-P[y][x])
        A[y][y]+=2
    A[M-1]=[Fraction(1)]*M+[Fraction(1)]
    n=M
    for c in range(n):
        piv=next(r for r in range(c,n) if A[r][c]!=0)
        A[c],A[piv]=A[piv],A[c]
        inv=1/A[c][c]; A[c]=[v*inv for v in A[c]]
        for r in range(n):
            if r!=c and A[r][c]!=0:
                f=A[r][c]; A[r]=[vr-f*vc for vr,vc in zip(A[r],A[c])]
    return [A[i][n] for i in range(n)]
for a in range(1,int(sys.argv[1])+1):
    M=3**a; pi=solve(a)
    den=1
    for p in pi: den=den*p.denominator//gcd(den,p.denominator)
    D=2**(2*3**(a-1))-1
    mx=max(pi); arg=[i for i,p in enumerate(pi) if p==mx]
    zero3=all(pi[i]==0 for i in range(0,M,3)); unitpos=all(pi[i]>0 for i in range(M) if i%3)
    coarse=None
    if a>1:
        prev=solve(a-1); m=3**(a-1)
        coarse=all(sum(pi[i] for i in range(M) if i%m==j)==prev[j] for j in range(m))
    print(f"a={a} M={M} sum=1:{sum(pi)==1} common_denominator==2^(2*3^(a-1))-1:{den==D} (den bits {den.bit_length()}) argmax={arg} c=M*max={float(M*mx):.12f} zero_on_multiples_of_3:{zero3} all_units_positive:{unitpos} marginal_consistent:{coarse}")
