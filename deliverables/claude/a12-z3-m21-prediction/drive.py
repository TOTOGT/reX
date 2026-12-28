import sys,struct,subprocess,os,tempfile
def table(k,m):
    N=k+m; K=1<<N; i3=pow(3,-1,K)
    sh=k-64
    sc=(lambda v:v>>sh) if sh>=0 else (lambda v:v<<(-sh))
    B=k-3; inv=pow(pow(3,B,K),-1,K)
    C=(1-(inv<<k))%K
    A=[]; y=1; a=1
    # A_j=(2/3)^j mod 2^N, iteratively
    t=(2*i3)%K
    a=1
    for j in range(k):
        A.append(a); a=(a*t)%K
    pm=pow(3,B,1<<m)
    return pm,sc(C),[sc(x) for x in A]
def exact(k,m,z):
    zs=set(z); B=k-3; S=0; odd_after=0
    for i in range(k-1,-1,-1):
        if i in zs: S+=(2**i)*(3**odd_after)
        else: odd_after+=1
    K=1<<k; y=(-S*pow(3,-B,K))%K
    if y==0: y=K
    return (((3**B)*y+S)//K-1)%(1<<m)
def run(k,m,exe,d):
    pm,C,A=table(k,m)
    p=os.path.join(d,"t.bin")
    with open(p,"wb") as f:
        f.write(struct.pack("<III",k,m,pm))
        for v in [C]+A: f.write(struct.pack("<QQ",v&(2**64-1),v>>64))
    out=subprocess.run([exe,p],capture_output=True,text=True).stdout.split("\n")
    miss={int(l.split()[1]) for l in out if l.startswith("MISS")}
    amb=[tuple(map(int,l.split()[1:])) for l in out if l.startswith("AMB")]
    summ=[l for l in out if l.startswith("m=")][0]
    resolved=0
    for z in amb:
        t=exact(k,m,z)
        if t in miss: miss.discard(t); resolved+=1
    nm=int(summ.split("missing3=")[1].split()[0])
    return summ+" resolved_ambiguous_hits=%d missing3_exact=%d"%(resolved,nm-resolved)+(" MISSING="+str(sorted(miss)) if miss and len(miss)<=5 else "")
if __name__=="__main__":
    m,lo,hi=map(int,sys.argv[1:4]); exe=os.path.join(os.path.dirname(os.path.abspath(__file__)),"scan")
    d=tempfile.mkdtemp()
    for k in range(lo,hi): print(run(k,m,exe,d),flush=True)
