# m=12, k=1034. For each class c=0..10 (b=c+1024 odd steps, z=10-c zeros) find, for every residue of Z/4096 NOT reached
# by the below-only value set V_c (V_c = {1<=v<3^c, 3 !| v}, exact for c<=16 by threshold-fit/minattain, k_c<=36<<1034; V_0={0}),
# a zero set whose endpoint T^k r has that residue.  Endpoint by the general segment closed form (O(z) big-int ops);
# witnesses are verified separately by check_witnesses.py through direct iteration of T.
import random, sys, json, time
k=1034; Q=4096
p3=[3**i for i in range(k+2)]; p2=[2**i for i in range(k+2)]
def Dseg(zs):
    # zs sorted zero positions; ones weight 3^(ones after)*2^i ; segment [a,e] with za zeros after it
    s=len(zs); bounds=[-1]+list(zs)+[k]; tot=0
    for j in range(s+1):
        a=bounds[j]+1; e=bounds[j+1]-1; L=e-a+1
        if L<=0: continue
        za=s-j; n=k-1-za
        tot+=p2[a]*p3[n-a-L+1]*(p3[L]-p2[L])
    return tot
def endpoint_mod(zs):
    bp=k-len(zs); N3=p3[bp]
    return ((Dseg(zs)*pow(2,-k,N3))%N3)%Q
out={}
random.seed(int(sys.argv[1])); budget=float(sys.argv[2])
for c in range(0,11):
    z=10-c
    V={0} if c==0 else {v%Q for v in range(1,3**c) if v%3}
    need=set(range(Q))-V
    wit={}
    t0=time.time()
    if z==0:
        y=endpoint_mod(()); 
        if y in need: wit[y]=[]
    else:
        tries=0
        while len(wit)<len(need) and time.time()-t0<budget:
            zs=tuple(sorted(random.sample(range(k),z))); tries+=1
            y=endpoint_mod(zs)
            if y in need and y not in wit: wit[y]=list(zs)
    miss=sorted(need-set(wit))
    print(f"class {c}: zeros={z} below-only residues={len(V)} need={len(need)} witnessed={len(wit)} unwitnessed={len(miss)} {miss[:12]} ({time.time()-t0:.0f}s)",flush=True)
    out[c]={"need":len(need),"unwitnessed":miss,"witnesses":{str(r):w for r,w in wit.items()}}
json.dump(out,open("m12_witnesses.json","w"),separators=(",",":"))
