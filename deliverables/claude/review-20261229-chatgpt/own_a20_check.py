# independent: itinerary via explicit Collatz parity, rank via sympy exact (different from Fraction elimination) and mod-p cross-check
import sympy
def trip(k,r):
    b=0;x=r
    for _ in range(k):
        if x%2: x=(3*x+1)//2; b+=1
        else: x//=2
    return b,x
def mrow(M,b,x):
    a=3**b; t=x
    return [1 if (t+a*h)%M==y else 0 for h in range(M) for y in range(M)]
def rk(rows):
    return sympy.Matrix(rows).rank()
def rkp(rows,p=1000003):
    A=[[v%p for v in r] for r in rows]; n=len(A); i=0
    for c in range(len(A[0])):
        pv=next((j for j in range(i,n) if A[j][c]),None)
        if pv is None: continue
        A[i],A[pv]=A[pv],A[i]; inv=pow(A[i][c],-1,p)
        A[i]=[v*inv%p for v in A[i]]
        for j in range(n):
            if j!=i and A[j][c]:
                f=A[j][c]; A[j]=[(x-f*y)%p for x,y in zip(A[j],A[i])]
        i+=1
    return i
for m,k in [(2,5),(3,7),(4,8)]:
    M=2**m
    keys={}
    for r in range(2**k):
        b,x=trip(k,r); keys[(pow(3,b,M),x%M)]=(r,b,x)
    allk={(pow(3,b,M),t) for b in range(M) for t in range(M)}   # b up to ord covers all 3^b mod M
    rows_seen=[mrow(M,keys[z][1],keys[z][2]) for z in sorted(keys)]
    rows_full=[mrow(M,b,t) for (a,t) in sorted(allk) for b in [next(bb for bb in range(M) if pow(3,bb,M)==a)]]
    print(m,k,len(keys),len(allk),rk(rows_seen),rk(rows_full),rkp(rows_seen),rkp(rows_full),(4**m+20)//6, sorted(allk-set(keys)))
# k-profile m=2
M=4
for k in range(8):
    ks={}
    for r in range(2**k):
        b,x=trip(k,r); ks[(pow(3,b,M),x%M)]=(b,x)
    print('k',k,len(ks),rk([mrow(M,*ks[z]) for z in sorted(ks)]))
# determinant of the stated minor
Mi=sympy.Matrix([[1,0,0,0,0,1],[0,1,0,0,0,0],[0,0,1,0,0,0],[0,0,0,1,1,0],[1,0,0,0,0,0],[0,1,0,0,1,0]])
print('det',Mi.det())
# check minor matches actual rows/cols
import itertools
def row4(a,t): return [1 if (t+a*h)%4==y else 0 for h in range(4) for y in range(4)]
ind=[(1,0),(1,1),(1,2),(1,3),(3,0),(3,1)]
print([[row4(*z)[j] for j in range(6)] for z in ind]==Mi.tolist())
print(all(row4(3,3)[i]==row4(1,1)[i]+row4(1,3)[i]-row4(3,1)[i] for i in range(16)))
# example witnesses
for r in (0,2,4,27,22,8,1): print(r,trip(5,r))
