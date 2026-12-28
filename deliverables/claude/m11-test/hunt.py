import sys,pickle,random,math
from multiprocessing import Pool
k,m,seed=521,11,int(sys.argv[1]); N=int(sys.argv[2])
seen=pickle.load(open("seen_k521_m11_seed2.pkl","rb"))
M=1<<m; ordm=1<<(m-2); K=1<<k; MK=K-1
miss=[(s,y) for s in range(ordm) for y in range(M) if (s,y) not in seen]
print("missing",miss,flush=True)
(s,y0),=miss; b=s  # b=508
p3=[3**i for i in range(k+2)]; inv=pow(p3[b],-1,K); pb=p3[b]
def work(sd):
    rnd=random.Random(sd); ext=k-b
    for _ in range(N):
        Q=set(rnd.sample(range(k),ext)); D=0;e=b-1
        for j in range(k):
            if j not in Q: D+=p3[e]<<j; e-=1
        r=(-D*inv)&MK; y=((pb*r+D)>>k)&(M-1)
        if y==y0: return r
    return None
if __name__=="__main__":
    with Pool(2) as p:
        for r in p.imap_unordered(work,[seed*10+i for i in range(2)]):
            if r is not None:
                x=r;c=0
                for _ in range(k):
                    if x&1: x=(3*x+1)//2;c+=1
                    else: x>>=1
                print("found r",r,"odd steps",c,"T^k r mod M",x%M, "ok",c==b and x%M==y0); sys.exit()
    print("not found")
