import sys,random,itertools,re
sys.path.insert(0,'.')
from recrank import rec_rank, allkeys
k=263;K=1<<k
def endpoint(P):
    b=len(P);D=sum(3**(b-1-i)<<j for i,j in enumerate(P)); r=(-D*pow(3,-b,K))%K
    assert (3**b*r+D)%K==0
    return ((3**b*r+D)>>k)%1024, r
def direct(r):
    x=r;odd=0
    for _ in range(k):
        if x&1: x=(3*x+1)//2;odd+=1
        else: x//=2
    return x%1024,odd
seen=set()
for f in ('a','b'):
    t=open(f'./m10_k263_b6_part_{f}.txt').read()
    seen|=set(map(int,t.split('SEEN:')[1].split()))
# validation: random 6-subsets, iterate T directly
random.seed(7);bad=0
for _ in range(300):
    P=sorted(random.sample(range(k),6));y,r=endpoint(P);yd,od=direct(r)
    if yd!=y or od!=6 or y not in seen: bad+=1
print('validation bad:',bad)
b=262;got=set()
for P in itertools.combinations(range(k),b):
    y,_=endpoint(P);got.add(y)
allseen=seen|got
A={y for y in range(1024) if y not in allseen}
print('b=6 distinct y:',len(seen),'b=262 distinct:',len(got),'union:',len(allseen),'absent (6,y):',len(A),sorted(A)[:20])
a6=pow(3,6,1024)
Kf=allkeys(10);S=[x for x in Kf if not (x[0]==a6 and x[1] in A)]
print('rank full',rec_rank(Kf,10),'rank minus absent',rec_rank(S,10),'target',(4**10+20)//6)
