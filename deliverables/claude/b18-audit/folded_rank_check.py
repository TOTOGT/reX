# B18: direct rank of foldedMat m (rows (b,t), b<ord_{2^m}(3), t in Z/2^m; cols (c1,c2); entry 1 iff (t+3^b c1) mod 2^m == c2)
# rank over Q computed exactly via fraction-free elimination mod two large primes (rank mod p <= rank over Q; equal values + upper bound (4^m+20)/6 => exact if equal).
import sys
def ordL(m):
    M=2**m;o=1;x=3%M
    while x!=1: x=x*3%M;o+=1
    return o
def rank_mod(rows,ncols,p):
    piv={}; r=0
    for row in rows:
        v=dict(row)
        while v:
            c=min(v)
            if c in piv:
                f=v[c]; pr=piv[c]
                for k,a in pr.items():
                    nv=(v.get(k,0)-f*a)%p
                    if nv: v[k]=nv
                    else: v.pop(k,None)
            else:
                inv=pow(v[c],-1,p); piv[c]={k:a*inv%p for k,a in v.items()}; r+=1; break
    return r
for m in range(2,8):
    M=2**m; o=ordL(m); rows=[]
    for b in range(o):
        g=pow(3,b,M)
        for t in range(M):
            rows.append({c1*M+(t+g*c1)%M:1 for c1 in range(M)})
    rk=[rank_mod(rows,M*M,p) for p in (1000003,998244353)]
    print(f"m={m} ord={o} rows={len(rows)} rank_mod_p={rk} formula={(4**m+20)//6} match={rk[0]==rk[1]==(4**m+20)//6}")
