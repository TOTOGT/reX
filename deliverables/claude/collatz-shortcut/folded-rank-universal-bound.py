# Universal (k-independent) upper bound rank <= (4^m+20)/6 (m>=2) and equality for R = <3> x Z_M; also odd-s bound (4^m+2)/3.
import importlib.util
spec=importlib.util.spec_from_file_location("h","folded-rank-haar.py"); h=importlib.util.module_from_spec(spec); spec.loader.exec_module(h)
bad=0
for m in range(2,10):
    M=2**m; S={pow(3,b,M) for b in range(M)}
    full=h.haar([(s,t) for s in S for t in range(M)],m)
    ok = full==(4**m+20)//6 and (4**m+20)%6==0
    print("m",m,"|<3>|",len(S),"full rank",full,"formula",(4**m+20)//6,"OK" if ok else "FAIL"); bad+=not ok
viol=0;n=0
for k in range(1,13):
    data=[h.info(k,r) for r in range(2**k)]
    for m in range(2,10):
        M=2**m; R=sorted({(pow(3,b,M),t%M) for b,t in data})
        r=h.haar(R,m); n+=1
        if r>(4**m+20)//6: viol+=1; print("VIOLATION",k,m,r)
print("formula failures",bad,"; bound checks",n,"violations",viol)
