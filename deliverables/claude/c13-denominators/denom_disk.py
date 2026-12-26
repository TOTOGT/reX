# C13 streaming version: level T-1 table on disk, level T streamed. Same recurrence as denom_gcd.py (see denom-gcd-note.md).
# usage: python3 denom_disk.py T   (T>=4). Levels 1..T-2 in memory, level T-1 written to disk in doubling-orbit order.
import sys, math, mmap, os
T=int(sys.argv[1]); path=sys.argv[2] if len(sys.argv)>2 else "/tmp/claude-0/lev.bin"
prev={1:1,2:2}; Dprev=3
def level(a,prev,Dprev,store):
    M=3**a; M1=3**(a-1); N=2*M1; D=(1<<N)-1; C=D//Dprev
    w=lambda z:((2*z-1)//3)%M1
    seed=0; z=1
    for i in range(N):
        if z%3==2: seed+=(C*prev.get(w(z),0))<<(N-i-1)
        z=(2*z)%M
    assert seed%D==0; seed//=D
    return M,N,D,C,w,seed
for a in range(2,T-1):
    M,N,D,C,w,seed=level(a,prev,Dprev,None)
    cur={}; z=1; n=seed; tot=0
    for i in range(N):
        cur[z]=n; tot+=n
        n=2*n-(C*prev.get(w(z),0) if z%3==2 else 0); z=(2*z)%M
    assert z==1 and n==seed and tot==D
    prev=cur; Dprev=D
# level T-1 -> disk (orbit order), prev holds level T-2 (if T-1>=3)
a=T-1
M,N,D,C,w,seed=level(a,prev,Dprev,None)
REC=(N+7)//8+8; idx={}
f=open(path,"wb"); z=1; n=seed; tot=0
for i in range(N):
    f.write(n.to_bytes(REC,"little")); idx[z]=i; tot+=n
    n=2*n-(C*prev.get(w(z),0) if z%3==2 else 0); z=(2*z)%M
f.close(); assert z==1 and n==seed and tot==D; del prev
print("level",a,"written to disk, closed, sum=D ok; REC",REC,flush=True)
mm=mmap.mmap(os.open(path,os.O_RDONLY),0,access=mmap.ACCESS_READ)
def lookup(k):
    i=idx.get(k)
    if i is None: return 0
    return int.from_bytes(mm[i*REC:(i+1)*REC],"little")
Dp=D; a=T; M=3**a; M1=3**(a-1); N=2*M1; D=(1<<N)-1; C=D//Dp
w=lambda z:((2*z-1)//3)%M1
S=0; z=1
for i in range(N):
    if z%3==2:
        v=lookup(w(z))
        if v: S+=v<<(N-i-1)
    z=(2*z)%M
assert S%Dp==0; seed=S//Dp   # = (C*S)/D since C/D = 1/Dp
print("seed computed",flush=True)
z=1; n=seed; tot=0
for i in range(N):
    tot+=n
    if z%3==2:
        v=lookup(w(z))
        if v: n=2*n-C*v
        else: n=2*n
    else: n=2*n
    z=(2*z)%M
assert z==1 and n==seed, "cycle did not close"
assert tot==D, "sum != D"
print("level",a,"N=%d cycle closed, sum n = D ok"%N,flush=True)
g=math.gcd(D,seed)
print("gcd(D_%d, n_%d(1)) ="%(a,a), g if g.bit_length()<80 else "(%d bits)"%g.bit_length(), "=> lcm of denominators = D_%d EXACTLY"%a if g==1 else "=> inconclusive from z=1")
