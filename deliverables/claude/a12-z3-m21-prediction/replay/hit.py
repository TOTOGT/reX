import sys,struct,subprocess,os,random
sys.path.insert(0,os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from drive import exact   # exact big-int reference used only as cross-check
F=90
def build(k,m,tg,path):
    N=k+m; K=1<<N; B=k-3
    C=(1-(pow(pow(3,B,K),-1,K)<<k))%K
    t=(2*pow(3,-1,K))%K; a=1; A=[]
    for j in range(k): A.append(a); a=a*t%K
    sh=k-F
    pm=pow(3,B,1<<m)
    with open(path,"wb") as f:
        f.write(struct.pack("<IIII",k,m,pm,tg))
        for v in [C]+A:
            v>>=sh; f.write(struct.pack("<QQ",v&(2**64-1),v>>64))
    return pm,C,A,sh
def fastT(k,m,pm,C,A,sh,a,b,c):
    lo=(C>>sh)+(A[a]>>sh)+3*(A[b]>>sh)+9*(A[c]>>sh)
    q=-((-lo)>>F); q2=-((-(lo+14))>>F)
    return None if q!=q2 else (pm*q)%(1<<m)
if __name__=="__main__":
    k,m,tg=map(int,sys.argv[1:4]); out=sys.argv[4]
    pm,C,A,sh=build(k,m,tg,out)
    random.seed(1); bad=0
    for _ in range(300):
        a,b,c=sorted(random.sample(range(k),3))
        if fastT(k,m,pm,C,A,sh,a,b,c)!=exact(k,m,(a,b,c)): bad+=1
    print("table cross-check vs exact() on 300 random triples, mismatches:",bad)
