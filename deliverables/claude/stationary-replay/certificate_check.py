"""Certificate check: take the integer vector p (any source) and test pi P = pi against the chain DEFINITION
(y -> y/2, y -> (3y+1)/2 mod 3^a), with exact integers; plus uniqueness-free facts: support, total, denominator.
The vector source is ChatGPT's lift (imported); the check code is mine and does not use its q formula."""
import sys; sys.path.insert(0,'/tmp/cg'); sys.dont_write_bytecode=True
from stationary_cycle import lift
def targets(y,M):
    i2=pow(2,-1,M); return (y*i2)%M, ((3*y+1)*i2)%M
p,D=[1],1
for a in range(1,int(sys.argv[1])+1):
    p,D=lift(p,D,a); M=3**a
    inflow=[0]*M
    for y in range(M):
        for z in targets(y,M): inflow[z]+=p[y]
    stat = all(inflow[z]==2*p[z] for z in range(M))
    units = all((v>0)==(y%3!=0) for y,v in enumerate(p))
    den_ok = (D==(1<<(2*3**(a-1)))-1) and sum(p)==D
    mx=max(p); arg=[y for y,v in enumerate(p) if v==mx]
    print(f"a={a} M={M} piP==pi:{stat} support_units:{units} sum==D==2^(2*3^(a-1))-1:{den_ok} unique_max_at_-1:{arg==[M-1]}",flush=True)
