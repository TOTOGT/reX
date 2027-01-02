# Complement levels (L<=n) with smallest L and smallest L/M, exact integers, m=4..MAXM.
import sys, math
MAXM=int(sys.argv[1])
res=[]
for m in range(4,MAXM+1):
    M=1<<m; d=M>>2
    # c=min{j:3^j>=2M}
    c=int(math.log(2*M,3))-2
    c=max(c,1)
    while 3**c<2*M: c+=1
    n=d+c; P=3**(c-1)
    L = M-2*P//3 if P<=M else (M-1)//3+M//3-P//3+1
    if L<=n: res.append((m,L,L/M if m<1000 else float(L*10**6//M)/1e6))
print("complement levels:",len(res),"of",MAXM-3)
print("smallest L:",sorted(res,key=lambda r:r[1])[:8])
print("smallest L/M:",sorted(res,key=lambda r:r[2])[:8])
