# A17: exact H <=> L>d+c analysis. Own script, integers only (math.log used nowhere for the equivalence).
import sys
from fractions import Fraction
def cdef(M):
    c=0; p=1
    while p<2*M: p*=3; c+=1
    return c
def L_missed(m):
    M=2**m; c=cdef(M); P=3**(c-1)
    hit=set(v%M for v in range(1,P) if v%3)  # only for small m (brute force cross-check)
    return M-len(hit)
def L_formula(m):
    M=2**m; c=cdef(M); P=3**(c-1)
    if P<=M: return M-2*P//3
    return (M-1)//3+M//3+1-P//3
def H(m):
    M=2**m; d=M//4; c=cdef(M); return 3**(c-1)+3*(c-1)+5<5*d
def favourable(m):
    M=2**m; d=M//4; c=cdef(M); return L_formula(m)>d+c
# (1) brute-force vs formula for m<=20
for m in range(7,21):
    assert L_missed(m)==L_formula(m),m
print("brute-force L = closed form for 7<=m<=20: ok")
# (2) equivalence H <=> L>d+c, 7<=m<=N, with e = 5d-3c-P
N=int(sys.argv[1]) if len(sys.argv)>1 else 6000
bad=[];cnt=0
for m in range(7,N+1):
    M=2**m; d=M//4; c=cdef(M); P=3**(c-1); e=5*d-3*c-P
    assert H(m)==(e>=3)
    if H(m)!=favourable(m): bad.append((m,e))
    cnt+=H(m)
    if m%2==1 and P>M: assert e%3==1
    if m%2==0 and P>M: assert e%3==2
print(f"m=7..{N}: H holds at {cnt}; disagreements H vs L>d+c: {bad}")
# (3) the only possible disagreement: m even, P>M, e=2 i.e. 3^n+3n+5=5*2^(m-2), n=c-1. Search all n<=NN.
NN=int(sys.argv[2]) if len(sys.argv)>2 else 20000
sol=[]
for n in range(1,NN+1):
    v=3**n+3*n+5
    if v%5==0:
        q=v//5
        if q&(q-1)==0: sol.append((n,q.bit_length()-1+2))
print(f"solutions of 3^n+3n+5 = 5*2^(m-2) for 1<=n<={NN}: (n,m) = {sol}")
