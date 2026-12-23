import gzip,sys
k=264;m=10;Q=1<<m;ORD=1<<(m-2);M=1<<(k+m);bad=0;keys=set();n=0
def T(x): return x//2 if x%2==0 else (3*x+1)//2
inv3=pow(3,-1,M);pw=[1]
for j in range(1,k+2): pw.append(pw[-1]*inv3%M)
fn=sys.argv[1] if len(sys.argv)>1 else 'wit264.txt.gz'
for line in gzip.open(fn,'rt'):
    f=list(map(int,line.split()));b,t=f[0],f[1];P=f[2:]
    if len(P)!=b: bad+=1;continue
    u=(-sum(pw[j+1]<<n_ for j,n_ in enumerate(P)))%M
    r=u%(1<<k)
    x=r;ones=[]
    for i in range(k):
        if x&1: ones.append(i)
        x=T(x)
    n+=1
    if ones!=P or x%Q!=t: bad+=1
    keys.add((b%ORD,t))
print(f"witnesses {n}, distinct keys (b mod {ORD}, t mod {Q}) {len(keys)} of {ORD*Q}, failed direct simulation {bad}")
