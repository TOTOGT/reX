import math, importlib.util
spec=importlib.util.spec_from_file_location("h","folded-rank-haar.py"); h=importlib.util.module_from_spec(spec); spec.loader.exec_module(h)
tot=bad=0
for k in range(9,13):
    data=[h.info(k,r) for r in range(2**k)]
    for m in range(1,10):
        M=2**m
        R=sorted({(pow(3,b,M),t%M) for b,t in data})
        a=h.brute(R,m); b=h.haar(R,m); tot+=1; bad+=(a!=b)
        print(k,m,len(R),a,b,"OK" if a==b else "MISMATCH",flush=True)
print("cases",tot,"mismatches",bad)
