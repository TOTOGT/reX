# m=12,k=1034: do lifted-class (b'=1032, two zeros) itineraries cover every key y of class 8 outside A?
# (A = {v mod 4096 : 1<=v<=3^8+25, 3 !| v}; coverage of A itself by class 8 is ASSUMED = value-set claim, verified only b<=7.)
import itertools, random, sys
sys.path.insert(0,'.')
m,b,k=12,8,1034; Q=1<<m; bp=1032; M=1<<k
V=3**b+int(1.5**b)+1
A={v%Q for v in range(1,V+1) if v%3}
need=set(range(Q))-A
inv=pow(pow(3,bp,M),-1,M)
pw3=[3**i for i in range(bp+1)]
def key(zs):
    D=0;i=0
    for p in range(k):
        if p not in zs:
            D+=pw3[bp-1-i]<<p; i+=1
    r=(-D*inv)%M; x=r; odd=0
    for _ in range(k):
        if x&1: x=(3*x+1)//2; odd+=1
        else: x>>=1
    assert odd==bp
    return x%Q
allz=list(itertools.combinations(range(k),2)); random.seed(1); random.shuffle(allz)
got=set(); tried=0
for zs in allz:
    tried+=1; y=key(set(zs))
    if y in need: got.add(y)
    if len(got)==len(need) or tried>=int(sys.argv[1]): break
print("need=%d (keys outside A), covered=%d after %d of %d two-zero itineraries; uncovered=%s"%(len(need),len(got),tried,len(allz),sorted(need-got)[:20]))
