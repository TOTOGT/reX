import numpy as np, math, sys
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def info(k,r):
    x=r;b=0
    for _ in range(k):
        if x%2: b+=1
        x=T(x)
    return b,x
def rank_mod(rows, p=2147483629):
    # rows: list of dict col->1 ; exact rank over GF(p) via dense on touched cols
    cols={}
    for rw in rows:
        for c in rw: cols.setdefault(c,len(cols))
    A=np.zeros((len(rows),len(cols)),dtype=np.int64)
    for i,rw in enumerate(rows):
        for c in rw: A[i,cols[c]]=1
    # float rank (entries 0/1, small) and modular rank
    rf=np.linalg.matrix_rank(A.astype(float))
    # modular gaussian elimination
    A=A%p; rk=0; n,mm=A.shape
    for c in range(mm):
        piv=None
        for i in range(rk,n):
            if A[i,c]: piv=i;break
        if piv is None: continue
        A[[rk,piv]]=A[[piv,rk]]
        inv=pow(int(A[rk,c]),p-2,p)
        A[rk]=(A[rk]*inv)%p
        for i in range(n):
            if i!=rk and A[i,c]:
                A[i]=(A[i]-A[i,c]*A[rk])%p
        rk+=1
        if rk==n: break
    return rf,rk
res=[]
for k in range(1,9):
    data=[info(k,r) for r in range(2**k)]
    mmax=min(12,math.ceil(k*math.log2(3))+1)
    for m in range(1,mmax+1):
        M=2**m;H=M//2
        rows=[]
        for (b,t) in data:
            s=pow(3,b)
            rows.append({(h,(t+s*h)%M):1 for h in range(M)})
        rf,rk=rank_mod(rows)
        pairs=len(set(data))
        kM=len({(pow(3,b,M),t%M) for b,t in data})
        kH=len({(pow(3,b,M),t%H) for b,t in data})
        kHb=len({(pow(3,b,M),b,t%H) for b,t in data})
        print(f"k={k} m={m} long={3**k<=M} rank={rf}/{rk} pairs={pairs} key(s,t mod M)={kM} key(s,t mod H)={kH}",flush=True)
