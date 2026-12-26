# Which keys (s,t) appear last (at k*(m))? and minimal k at which each key (s,t) first appears.
import numpy as np, sys
MM=int(sys.argv[1]); K=int(sys.argv[2])
for m in range(2,MM+1):
    M=2**m; S=sorted({pow(3,i,M) for i in range(M)}); first={}
    for k in range(1,K+1):
        r=np.arange(2**k,dtype=np.int64); x=r.copy(); b=np.zeros_like(r)
        for _ in range(k):
            odd=x&1; b+=odd; x=np.where(odd==1,(3*x+1)//2,x//2)
        s=np.array([pow(3,i,M) for i in range(k+1)])[b]
        for a in np.unique(s*M+(x%M)).tolist():
            first.setdefault((a//M,a%M),k)
        if len(first)==len(S)*M: break
    if len(first)<len(S)*M: print("m",m,"not full by",K,"keys",len(first)); continue
    kstar=max(first.values()); last=[key for key,v in first.items() if v==kstar]
    # per s: max first-appearance
    per={s:max(v for (ss,t),v in first.items() if ss==s) for s in S}
    print("m",m,"k*",kstar,"last keys",last[:6],"per-s max first-k",per)
