import numpy as np
def S(m,k):
    N=1<<m
    x=np.arange(1<<k,dtype=np.uint64); a=np.ones(1<<k,dtype=np.int64)
    for _ in range(k):
        o=(x&1)==1
        x=np.where(o,(3*x+1)//2,x//2); a=np.where(o,3*a%N,a)
    return set(zip(a.tolist(),(x%N).astype(int).tolist()))
def Pp(Sset,m):
    h=1<<(m-1); return {(a%h,t) for (a,t) in Sset if t<h and (a,t+h) in Sset}
def U(m):
    N=1<<m; a=1%N; s=set()
    while True:
        s|={(a,t) for t in range(N)}; a=3*a%N
        if a==1%N: break
    return s
def top(Sset,m):
    h=1<<(m-1); return {(a,t%h) for a,t in Sset}=={(a,t%h) for a,t in U(m)}
for m,k in [(2,4),(3,6)]:
    s=S(m,k);p=Pp(s,m);print(m,k,"top",top(s,m),"Pfull",p==U(m-1),sorted(p))
for m in (2,3,4,5):
    k=1
    while not top(S(m,k),m): k+=1
    print("m",m,"first top-coverage k",k,"Pfull there",Pp(S(m,k),m)==U(m-1), "Pfull at k+1..", )
for m,k in ((4,8),(5,13),(6,15),(7,23)):
    print(m,k,"Pfull",Pp(S(m,k),m)==U(m-1))
