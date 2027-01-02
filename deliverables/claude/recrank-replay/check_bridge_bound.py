# Numeric sanity check of CutFolded.rank_cutMat_le_classes (Lean, RecRankBridge.lean) on m=3,4,5, many k.
# rank of the ACTUAL matrix rows (r) x columns (h,y), y = (T^k r + 3^odd h) mod 2^m (float rank) <= #classes + (4^j+20)/6, j=m-1.
import numpy as np
def T(x): return (3*x+1)//2 if x&1 else x//2
def endpoint(r,k):
    x=r;o=0
    for _ in range(k):
        if x&1:o+=1
        x=T(x)
    return x,o
def keys(k,m):
    Q=2**m
    return {(pow(3,endpoint(r,k)[1],Q),endpoint(r,k)[0]%Q) for r in range(2**k)}
def rank_cut(k,m):
    Q=2**m; rows=[]
    for r in range(2**k):
        x,o=endpoint(r,k); v=np.zeros(Q*Q)
        for h in range(Q): v[h*Q+((x+pow(3,o,Q)*h)%Q)]=1
        rows.append(v)
    return np.linalg.matrix_rank(np.array(rows))
bad=0;n=0
for m in (3,4,5):
    j=m-1;h=2**j
    for k in range(2,12 if m<5 else 11):
        c=len({(a,t%h) for a,t in keys(k,m)}); r=rank_cut(k,m); b=c+(4**j+20)//6; n+=1
        bad+= r>b
        print(m,k,"rank",r,"classes",c,"bound",b)
print("cases",n,"violations",bad)
