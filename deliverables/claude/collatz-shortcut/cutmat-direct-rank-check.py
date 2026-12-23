def T(x): return x//2 if x%2==0 else (3*x+1)//2
def itin(k,x):
    w=[]
    for _ in range(k):
        w.append(x%2); x=T(x)
    return tuple(w)
def rank_mod(rows,p=2147483629):
    rows=[r[:] for r in rows]; rk=0; n=len(rows[0]) if rows else 0
    for c in range(n):
        piv=None
        for i in range(rk,len(rows)):
            if rows[i][c]%p: piv=i;break
        if piv is None: continue
        rows[rk],rows[piv]=rows[piv],rows[rk]
        inv=pow(rows[rk][c],p-2,p)
        rows[rk]=[v*inv%p for v in rows[rk]]
        for i in range(len(rows)):
            if i!=rk and rows[i][c]%p:
                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[rk])]
        rk+=1
    return rk
for m in (2,3,4):
  for k in range(1,9):
    words=[tuple((i>>j)&1 for j in range(m)) for i in range(2**m)]
    ci={(h,q):i for i,(h,q) in enumerate((h,q) for h in range(2**m) for q in words)}
    rows=[]
    for r in range(2**k):
        p=itin(k,r); row=[0]*len(ci)
        for h in range(2**m):
            full=itin(k+m,r+2**k*h)
            if full[:k]==p: row[ci[(h,full[k:])]]=1
        rows.append(row)
    rc=rank_mod(rows)
    cols=[(h,y) for h in range(2**m) for y in range(2**m)]
    frows=[]
    for r in range(2**k):
        b=sum(itin(k,r)); t=r
        for _ in range(k): t=T(t)
        frows.append([1 if (t+3**b*h)%2**m==y else 0 for (h,y) in cols])
    fr=rank_mod(frows)
    print(m,k,rc,fr,(4**m+20)//6, "OK" if rc==fr<=(4**m+20)//6 else "MISMATCH")
