# Independent recompute of the stationary law of the fair chain x -> x/2 or (3x+1)/2 on Z/3^a.
# Method differs from ChatGPT's doubling-cycle lift: direct exact Gauss-Jordan over Fractions
# on (P - I) p = 0, sum p = 1 (no use of the lift recurrence).
from fractions import Fraction
from math import lcm
import sys
def solve(a):
    M=3**a; i2=pow(2,-1,M)
    # column-stochastic: p'(y)=1/2 sum over x with A(x)=y or B(x)=y
    rows=[[Fraction(0)]*(M+1) for _ in range(M)]
    for x in range(M):
        for y in ((x*i2)%M, ((3*x+1)*i2)%M):
            rows[y][x]+=Fraction(1,2)
    for y in range(M): rows[y][y]-=1
    rows[M-1]=[Fraction(1)]*M+[Fraction(1)]   # replace one redundant equation by normalization
    # Gauss-Jordan
    n=M
    for c in range(n):
        p=next(r for r in range(c,n) if rows[r][c]!=0)
        rows[c],rows[p]=rows[p],rows[c]
        inv=1/rows[c][c]; rows[c]=[v*inv for v in rows[c]]
        for r in range(n):
            if r!=c and rows[r][c]!=0:
                f=rows[r][c]; rc=rows[c]
                rows[r]=[v-f*w for v,w in zip(rows[r],rc)]
    return [rows[i][n] for i in range(n)]
for a in range(1,int(sys.argv[1])+1):
    M=3**a; p=solve(a); i2=pow(2,-1,M)
    assert sum(p)==1 and all(v>=0 for v in p)
    # verify stationarity directly
    q=[Fraction(0)]*M
    for x in range(M):
        q[(x*i2)%M]+=p[x]/2; q[((3*x+1)*i2)%M]+=p[x]/2
    assert q==p
    supp=[y for y in range(M) if p[y]!=0]
    units=[y for y in range(M) if y%3]
    mx=max(p); arg=[y for y in range(M) if p[y]==mx]
    D=1
    for v in p: D=lcm(D,v.denominator)
    phi=2*3**(a-1)
    print(f"a={a} M={M} stationary=PASS support==units:{supp==units} argmax={arg} c_a(=max*2^a)={float(mx*2**a):.12f} lcm_den==2^(2*3^(a-1))-1:{D==2**(2*3**(a-1))-1} den_bits={D.bit_length()-1 if D&(D-1)==0 else D.bit_length()}")
