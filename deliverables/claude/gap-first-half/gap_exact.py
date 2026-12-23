# Exact: does class b=c-1 at k=d+c (odd counts b and d+b; the latter has exactly one zero) leave residues uncovered mod M?
import sys
def run(m):
    M=2**m; d=2**(m-2); c=1
    while 3**c<2*M: c+=1
    b=c-1; k=d+c; bp=d+b   # one zero: k-1 = bp ones
    assert bp==k-1
    low={v%M for v in range(1,3**b) if v%3}
    P=3**bp; K=1<<k; inv=pow(P,-1,K); img=set()
    for z in range(k):
        D=(3**z-2**z)*3**(bp-z)+(1<<(z+1))*(3**(bp-z)-2**(bp-z))   # ones at 0..z-1 and z+1..k-1 (derived: run decomposition)
        r=(-D*inv)%K; num=P*r+D; assert num%K==0
        img.add((num>>k)%M)
    miss=M-len(low|img)
    return m,c,b,k,len(low),len(img),miss
for m in map(int,sys.argv[1:]):
    print("m=%d c=%d b=%d k=d+c=%d |V_b mod M|=%d one-zero image=%d uncovered=%d"%run(m),flush=True)
