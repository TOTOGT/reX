import sys,random,math
from zero_classes import endpoint
random.seed(1)
def run(m,z,k,cap_factor=6):
    M=1<<m;seen=set();n=0;cap=int(cap_factor*M*math.log(M))
    while len(seen)<M and n<cap:
        zs=tuple(sorted(random.sample(range(k),z)));seen.add(endpoint(zs,k,M));n+=1
    return n,len(seen)==M
for m in (9,10,11):
    d=1<<(m-2);c=math.ceil(math.log2(3)**-1*(m+1));k=d+c+1
    for z in (2,3,4,5,8,16):
        n,ok=run(m,z,k)
        print(f"m={m} k={k} z={z} samples={n} M ln M={int((1<<m)*m*math.log(2))} full={ok}",flush=True)
