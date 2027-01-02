# Independent (Claude) check of ChatGPT's eventually-periodic integer criterion:
#   x realizes u w^inf  <=>  (A*q) | (U*E - D*q), x=(U*E-D*q)/(A*q), q=2^|w|-3^odd(w).
# Written from the definition T(x)=x/2 (even), (3x+1)/2 (odd); does NOT reuse ChatGPT code.
import random
from fractions import Fraction
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def aff(word):            # compose x -> (3^b x + d)/2^n along parity word; return (n,b,d)
    n=b=0; d=0
    # step: x -> (3x+c)/2 odd (c=1) or x/2 even: maintain 2^n * y = 3^b * x + d
    for c in word:
        if c: d=3*d+2**n; b+=1       # y' = (3y+1)/2 -> 2^(n+1) y' = 3(3^b x+d)+2^n
        else: d=d            # y' = y/2 -> 2^(n+1) y' = 3^b x + d
        n+=1
    return 2**n,3**b,d      # 2^n * T^n(x) = 3^b x + d
# so D=d (checked against ChatGPT convention A x = U y - D)
def crit(u,w):
    U,A,d=aff(u); V,B,e=aff(w); D=d; E=e   # 2^n y = 3^b x + d  =>  A x = U y - D ; B y = V y - E -> q y = E
    q=V-B; num=U*E-D*q; den=A*q
    return num,den,q
def run(x,word):
    for c in word:
        if x%2!=c: return None
        x=T(x)
    return x
# 1. converse on actual integer orbits: every x in range, take true prefix/cycle
tested=0; bad=0
for x in range(-6000,6001):
    seen={}; o=[]; y=x
    while y not in seen: seen[y]=len(o); o.append(y); y=T(y)
    pre=seen[y]; per=len(o)-pre
    u=[v%2 for v in o[:pre]]; w=[v%2 for v in o[pre:]]
    num,den,q=crit(u,w)
    tested+=1
    if num%den!=0 or num//den!=x: bad+=1; print("FAIL",x)
print("actual orbits tested",tested,"failures",bad)
# 2. forward: random (u,w) up to length 11, exact; integrality <=> realization (brute check by replay)
random.seed(5); cnt=integ=0
for _ in range(60000):
    u=[random.randint(0,1) for _ in range(random.randint(0,11))]
    w=[random.randint(0,1) for _ in range(random.randint(1,11))]
    num,den,q=crit(u,w); assert q%2==1 and q!=0
    cnt+=1
    if num%den==0:
        x=num//den; integ+=1
        y=run(x,u); assert y is not None
        assert run(y,w)==y, (u,w)
        # uniqueness: no other integer in a window realizes u w^k (k=3) with period return
        # (checked via the affine map being injective: A*q != 0)
    else:
        # no integer realizes: test by brute force window
        for x in range(-300,301):
            y=run(x,u)
            if y is not None and run(y,w)==y: raise SystemExit(("counterexample",u,w,x))
print("random pairs",cnt,"integral",integ,"no counterexample to 'non-divisible => no integer realization' in |x|<=300")
