# Checker for m12_classes_*.json: for each witness (class c, residue y, odd positions ps) builds r = -D 3^(-c) mod 2^k from the
# direct weight sum over odd positions, iterates T for k=1034 steps, and verifies: odd steps are exactly at ps, and T^k r = y (mod 4096).
import json,sys
k=1034; Q=4096; M=1<<k
def T(x): return x>>1 if x%2==0 else (3*x+1)>>1
bad=0;n=0
for fn in sys.argv[1:]:
    for c,rec in json.load(open(fn)).items():
        c=int(c)
        for y,ps in rec["witnesses"].items():
            D=0; pset=set(ps); ones_after=0
            for i in range(k-1,-1,-1):
                if i in pset: D+=pow(3,ones_after)<<i; ones_after+=1
            r=(-D*pow(pow(3,c),-1,M))%M; x=r; odd=[]
            for i in range(k):
                if x&1: odd.append(i)
                x=T(x)
            n+=1
            if odd!=sorted(ps) or x%Q!=int(y) or len(ps)!=c: bad+=1; print("BAD",c,y)
print("checked",n,"witnesses; failures",bad)
