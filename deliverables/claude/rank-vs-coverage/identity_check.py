"""My own independent test of the recursive identity rank_m(S) = c(S) + rank_{m-1}(P'(S)) on REAL key sets
S = {(3^odd(r) mod 2^m, T^k r mod 2^m)}. rank via Gram matrix mod p = 2^31-1 (own numpy elimination), level m-1 set P' built from the definition."""
import numpy as np, sys
P=2147483647
def keys_of(k,m):
    Q=1<<m; N=1<<k
    x=np.arange(N,dtype=np.int64); b=np.zeros(N,dtype=np.int64)
    mask=(1<<(m+k+2))-1  # not needed: values grow; use python ints via object? k<=17 so 3^k*2^17 < 2^80 -> overflow; reduce mod 2^(m+k-j) each step
    xs=x.copy()
    for j in range(k):
        w=m+k-j+1
        o=xs&1; b+=o
        xs=np.where(o==1,(3*xs+1)>>1,xs>>1)&((1<<w)-1)   # keep only bits that still matter
    t=xs&(Q-1)
    a=np.array([pow(3,int(bb),Q) for bb in range(k+1)],dtype=np.int64)[b]
    return set(zip(a.tolist(),t.tolist()))
def rank_set(S,Q):
    K=sorted(S); n=len(K)
    if n==0: return 0
    a=np.array([x[0] for x in K],dtype=np.int64); t=np.array([x[1] for x in K],dtype=np.int64)
    xs=np.arange(Q,dtype=np.int64)
    # Gram[i,j] = #{x: (a_i-a_j)x + (t_i-t_j) = 0 mod Q}
    G=np.zeros((n,n),dtype=np.int64)
    for x in range(Q):
        v=(a*x+t)%Q               # y-value of each row at column x
        G+= (v[:,None]==v[None,:])
    G%=P
    r=0
    for c in range(n):
        piv=None
        nz=np.nonzero(G[r:,c])[0]
        if len(nz)==0: continue
        piv=r+nz[0]
        if piv!=r: G[[r,piv]]=G[[piv,r]]
        inv=pow(int(G[r,c]),P-2,P)
        G[r]=(G[r]*inv)%P
        rows=np.nonzero(G[:,c])[0]; rows=rows[rows!=r]
        if len(rows): G[rows]=(G[rows]-(G[rows,c][:,None]*G[r][None,:])%P)%P
        r+=1
        if r==n: break
    return r
def level_down(S,Q):
    h=Q//2
    cls=set((a%h,t%h) for a,t in S)
    c=len(set((a,t%h) for a,t in S))
    Pp=set((a%h,t%h) for (a,t) in S if t<h and (a,t+h) in S)
    return c,Pp
bad=0; total=0
for m in range(2,7):
    Q=1<<m
    for k in range(1,{2:14,3:14,4:15,5:15,6:15}[m]+1):
        S=keys_of(k,m); r=rank_set(S,Q)
        c,Pp=level_down(S,Q); r2=c+(rank_set(Pp,Q//2) if m>1 else 0)
        total+=1; ok=(r==r2); bad+= (not ok)
        print(f"m={m} k={k} keys={len(S)} rank={r} c={c} |P'|={len(Pp)} c+rank(P')={r2} {'OK' if ok else 'MISMATCH'}",flush=True)
print("total",total,"mismatches",bad)
