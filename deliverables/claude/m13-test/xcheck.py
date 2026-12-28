from m13lib import *
import random
def direct(k,zs):
    zset=set(zs);c=0;D=0
    for n in range(k-1,-1,-1):
        if n in zset: continue
        D+=(3**c)<<n;c+=1
    K=1<<k;r=(-D*pow(3**c,-1,K))%K;return (3**c*r+D)>>k,r,c
rng=random.Random(5);bad=0
for _ in range(300):
    k=rng.choice([40,200,1034]);zs=rng.sample(range(k),rng.randint(0,12))
    if endpoint(k,zs)!=direct(k,zs): bad+=1
print("run-decomposition vs direct D: mismatches",bad,"of 300")
