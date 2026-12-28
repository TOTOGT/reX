# Independent check straight from the Lean definition of cutMat (rows (r,prefix word), cols (h, suffix word)).
from fractions import Fraction
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def itin(n,x):
    w=[]
    for _ in range(n): w.append(x%2); x=T(x)
    return tuple(w)
def rank_sparse(rows):
    basis={}
    for row in rows:
        row={j:Fraction(v) for j,v in row.items()}
        while row:
            i=min(row)
            if i not in basis:
                a=row[i]; basis[i]={j:v/a for j,v in row.items()}; break
            a=row[i]
            for j,v in basis[i].items():
                n=row.get(j,0)-a*v
                if n: row[j]=n
                else: row.pop(j,None)
    return len(basis)
def Tn(k,x):
    for _ in range(k): x=T(x)
    return x
bad=0; strict=[]; n=0
for k in range(0,8):
    for m in range(0,9):
        if 2**k*2**m*2**m>600000: continue
        M=2**m
        # rows: for every (r,w) with w in words k: entry 1 iff itin(k+m)(r+2^k h)==w++w'. Nonactive rows are zero.
        rows=[]
        for r in range(2**k):
            row={}
            for h in range(M):
                it=itin(k+m,r+2**k*h)
                assert it[:k]==itin(k,r)
                row[(h,it[k:])]=1
            rows.append(row)
        rk=rank_sparse(rows)
        pairs=set()
        b=lambda r: sum(itin(k,r))
        for r in range(2**k): pairs.add((b(r),Tn(k,r)))
        H=M//2
        folded=len({(pow(3,b(r),M),Tn(k,r)%H) for r in range(2**k)}) if m>=1 else 1
        long_=3**k<=M
        n+=1
        if m>=1 and rk<folded: bad+=1; print("LOWER BOUND FAIL",k,m,rk,folded)
        if long_ and rk!=len(pairs): bad+=1; print("LONG EXACT FAIL",k,m,rk,len(pairs))
        if long_ and m>=1 and folded!=len(pairs): bad+=1; print("FOLDED!=PAIRS",k,m)
        if m>=1 and rk>folded: strict.append((k,m,rk,folded))
        if long_ and len(pairs)*2**k<3**k: bad+=1; print("3/2 bound FAIL",k)
print("cases",n,"defects",bad); print("strict short-suffix (rank>folded):",strict[:6],len(strict))
