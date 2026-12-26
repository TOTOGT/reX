# Independent spot check of ChatGPT m=24 witnesses with MY OWN formula (ZeroSum identity), not their code.
# Itinerary: length k word over {1 (odd step), 0 (even step)}, zeros at positions zs (0-indexed), start x in [0,2^k).
# Identity (Lean ZeroSum.endpoint_zsum): 2^k (x_k+1) = 3^B (x+1) + sum_{i in zs} 2^i 3^(#ones after i), B = k - |zs|.
# x+1 is determined mod 2^k by integrality; x_k mod M must equal the claimed target t.
import sys, glob, random, gmpy2  # stratified: first, middle, last witness of every exceptional-class sample file, plus one random (seed 1)
from gmpy2 import mpz
m=24; M=1<<m; d=M//4; c=16; k=d+c+1
def check(t, zs):
    zs=sorted(zs); z=len(zs); B=k-z
    big=mpz(1)<<(k+m); mod=mpz(1)<<k
    zsum=mpz(0)
    for idx,i in enumerate(zs):
        ones_after=(k-1-i)-(z-1-idx)
        zsum+=(mpz(1)<<i)*gmpy2.powmod(3,ones_after,big)
    zsum%=big
    p3=gmpy2.powmod(3,B,mod)
    y=((-zsum)*gmpy2.invert(p3,mod))%mod
    if y==0: y=mod
    num=(gmpy2.powmod(3,B,big)*y+zsum)%big
    assert num%mod==0
    return (((num>>k)-1)%M)==t
random.seed(1); n=ok=0
files=sorted(glob.glob(sys.argv[1]+'/m24_sample_*.txt'))
for f in files:
    lines=[l for l in open(f).read().split('\n') if l.strip()]
    picks=sorted({0,len(lines)//2,len(lines)-1}) if lines else []
    for l in [lines[i] for i in picks]+random.sample(lines,min(1,len(lines))):
        v=list(map(int,l.split())); r=check(v[0],v[1:]); n+=1; ok+=r
        if not r: print("FAIL",f,l[:80])
print(f"independent identity check: {ok}/{n} sampled witnesses from {len(files)} files agree")
