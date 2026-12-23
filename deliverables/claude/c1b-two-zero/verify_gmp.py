# Independent verifier (gmpy2): for each witness (class c, residue y, odd positions ps) build r = -D*3^-c mod 2^k, iterate
# T(x)=x/2 or (3x+1)/2 for k=1034 steps directly, require odd steps exactly at ps, len(ps)=c, T^k r = y mod 4096.
import json,sys
from gmpy2 import mpz, invert
k=1034; Q=4096; M=mpz(1)<<k
bad=0;n=0
for fn in sys.argv[1:]:
    for c,rec in json.load(open(fn)).items():
        c=int(c); i3=invert(mpz(3)**c,M)
        for y,ps in rec["witnesses"].items():
            D=mpz(0)
            for j,p in enumerate(ps): D+=(mpz(3)**(c-1-j))<<p
            x=(-D*i3)%M; ok=len(ps)==c and ps==sorted(set(ps)) and len(rec["witnesses"])==Q; pi=0
            for i in range(k):
                if x&1:
                    if pi>=c or ps[pi]!=i: ok=False;break
                    pi+=1; x=(3*x+1)>>1
                else:
                    if pi<c and ps[pi]==i: ok=False;break
                    x>>=1
            n+=1
            if not ok or pi!=c or int(x%Q)!=int(y): bad+=1; print("BAD",c,y,flush=True)
print("checked",n,"witnesses; failures",bad)
