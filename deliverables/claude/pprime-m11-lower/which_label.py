import sys
sys.argv=['x','3']
exec(open('count_lower_all.py').read().split("for m in range(4")[0])
for m,k in ((11,264),(12,521),(13,1033)):
    H=1<<(m-1);L=1<<(m-3)
    out=[]
    for l in range(L):
        tot=0;parts=[];b=l
        while b<=k:
            v=min(pair_range(b,m) if b<60 else H, comb(k,b)//2, H); parts.append((b,v)); tot+=v; b+=L
        if tot<H: out.append((l,tot,parts))
    print(m,k,"missing-capable labels:",[(l,t) for l,t,_ in out][:6]); print(out[0][2] if out else None)
