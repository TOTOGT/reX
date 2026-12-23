import pickle,sys,time
k=32781;M=1<<17
B=int(sys.argv[1]); S=pickle.load(open(f's17_{B}.pkl','rb'))
def run(zs):
    zset=set(zs);v=0;p=1;o=0
    for j in range(k):
        odd=0 if j in zset else 1
        e=(odd-v)&1
        if e: v+=p
        if odd: v=(3*v+1)//2;p*=3;o+=1
        else: v//=2
    return v,o
t0=time.time();bad=0
for t,zs in S:
    v,o=run(zs)
    if o!=B or v%M!=t: bad+=1
print(B,'checked',len(S),'bad',bad,round(time.time()-t0),'s')
