import sys,struct,subprocess,os,tempfile
# own table construction: A_j = (2/3)^j mod 2^N, C = 1-3^-(k-3) 2^k mod 2^N, N=k+m; entries >> (k-F)
def build(k,m,F):
    N=k+m; K=1<<N; sh=k-F; S_=(lambda v:v>>sh) if sh>=0 else (lambda v:v<<-sh)
    A=[]; a=1; r=(2*pow(3,-1,K))%K
    for j in range(k): A.append(S_(a)); a=a*r%K
    B=k-3; C=(1-(pow(3,-B,K)<<k))%K
    return pow(3,B,1<<m),S_(C),A
def exact(k,m,z):  # exact end residue of the odd-step map for zero set z (definition re-derived)
    B=k-3; S=sum((1<<i)*3**sum(1 for j in range(i+1,k) if j not in z) for i in z)
    K=1<<k; y=(-S*pow(3,-B,K))%K or K
    return ((3**B*y+S)//K-1)%(1<<m)
def main(k,m,F=90):
    pm,C,A=build(k,m,F); d=tempfile.mkdtemp(); p=d+"/t.bin"
    with open(p,"wb") as f:
        f.write(struct.pack("<IIII",k,m,pm,F))
        for v in [C]+A: f.write(struct.pack("<QQ",v&(2**64-1),v>>64))
    out=subprocess.run([os.path.dirname(os.path.abspath(__file__))+"/rescan",p],capture_output=True,text=True).stdout.split("\n")
    miss={int(l.split()[1]) for l in out if l.startswith("MISS")}
    amb=[tuple(map(int,l.split()[1:])) for l in out if l.startswith("AMB")]
    summ=[l for l in out if l.startswith("m=")][0]
    hits=0
    for z in amb:
        t=exact(k,m,set(z))
        if t in miss: miss.discard(t); hits+=1
    print(summ,"ambiguous_resolved_hits=%d"%hits,"MISSING=%s"%sorted(miss),flush=True)
if __name__=="__main__": main(int(sys.argv[1]),int(sys.argv[2]))
