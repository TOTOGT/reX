import sys
k=136;m=9;M=1<<(k+m);bad=0;keys=set();n=0
def T(x): return x//2 if x%2==0 else (3*x+1)//2
inv3=pow(3,-1,M);pw=[1]
for j in range(1,140): pw.append(pw[-1]*inv3%M)
for line in __import__('gzip').open('wit136.txt.gz','rt'):
    f=list(map(int,line.split()));b,t,b2=f[0],f[1],f[2];P=f[3:]
    assert b==b2==len(P)
    u=(-sum(pw[j+1]<<n_ for j,n_ in enumerate(P)))%M
    r=u%(1<<k)
    x=r;ones=[]
    for i in range(k):
        if x&1: ones.append(i)
        x=T(x)
    n+=1
    if ones!=P or x%512!=t or not (0<=r<(1<<k)): bad+=1
    keys.add((b%128,t))
print(f"witnesses {n}, distinct keys (b mod 128, t) {len(keys)}, failed direct simulation {bad}")
