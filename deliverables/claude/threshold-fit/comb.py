import sys,itertools,subprocess
m=int(sys.argv[1]);b=int(sys.argv[2]);ks=range(int(sys.argv[3]),int(sys.argv[4])+1);o=1<<(m-2);Q=1<<m
def keys_big(k,B):
    M=1<<(k+m);inv=pow(3,-1,M);pw=[pow(inv,j,M) for j in range(B+2)];S=set()
    for P in itertools.combinations(range(k),B):
        u=(-sum(pw[j+1]<<n for j,n in enumerate(P)))%M
        S.add((-pow(3,B,Q)*(u>>k))%Q)
    return S
for k in ks:
    out=subprocess.run(['./bg',str(k),str(b),str(m)],capture_output=True,text=True).stdout
    S1=set(range(Q))-set(map(int,out.split("missing:")[1].split()))
    S2=keys_big(k,b+o) if b+o<=k else set()
    print(f"m={m} class b={b} k={k}: b reaches {len(S1)}, b+{o} reaches {len(S2)}, union {len(S1|S2)} of {Q}",flush=True)
