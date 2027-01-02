# Exact test: is R_{k,m} = {(3^b mod M, T^k r mod M)} nested in k, and is fullness (R = <3> x Z_M) monotone in k?
import numpy as np, sys
K=int(sys.argv[1]); MM=int(sys.argv[2])
prev={}; full_k={m:[] for m in range(2,MM+1)}; nested_viol=[]
for k in range(1,K+1):
    r=np.arange(2**k,dtype=np.int64); x=r.copy(); b=np.zeros_like(r)
    for _ in range(k):
        odd=x&1; b+=odd; x=np.where(odd==1,(3*x+1)//2,x//2)
    for m in range(2,MM+1):
        M=2**m; S=sorted({pow(3,i,M) for i in range(M)})
        s=np.array([pow(3,i,M) for i in range(k+1)])[b]
        keys=set(np.unique(s*M+(x%M)).tolist())
        if m in prev and not prev[m]<=keys: nested_viol.append((k,m,len(prev[m]-keys)))
        prev[m]=keys
        full_k[m].append(len(keys)==len(S)*M)
    print("k",k,{m:len(prev[m]) for m in prev},flush=True)
print("nesting violations (k,m,#lost keys):",nested_viol[:20],len(nested_viol))
for m,v in full_k.items():
    first=next((i+1 for i,f in enumerate(v) if f),None)
    mono = first is None or all(v[first-1:])
    print("m",m,"first full k",first,"monotone after first:",mono)
