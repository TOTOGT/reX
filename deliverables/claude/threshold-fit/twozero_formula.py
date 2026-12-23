# Closed form for D and the endpoint of the itinerary with ones everywhere in [0,k) except zeros z1<z2.
from fractions import Fraction
import itertools,sys
sys.path.insert(0,'.')
def Dclosed(k,z1,z2):
    # D = sum_{ones n} 3^{c(n)} 2^n, c(n)=#ones above n; geometric blocks
    # block sum_{n=a}^{b} 3^{c0-n} 2^n = 3^{c0+1-a}2^a - 3^{c0-b}2^{b+1}
    def blk(c0,a,b):
        if a>b: return 0
        return Fraction(3)**(c0+1-a)*2**a - Fraction(3)**(c0-b)*2**(b+1)
    D=blk(k-1,z2+1,k-1)+blk(k-2,z1+1,z2-1)+blk(k-3,0,z1-1)
    return D
def Ddirect(k,z):
    ones=[n for n in range(k) if n not in z]; b=len(ones)
    return sum(3**(b-1-i)*(1<<n) for i,n in enumerate(ones))
def endpoint_exact(k,z):
    ones=[n for n in range(k) if n not in z]; b=len(ones); D=Ddirect(k,z); K=1<<k
    r=(-D*pow(3,-b,K))%K; num=3**b*r+D; assert num%K==0; return num//K,r
def endpoint_closed(k,z1,z2,m):
    b=k-2; D=Dclosed(k,z1,z2); assert D.denominator==1; D=int(D); K=1<<k
    r=(-D*pow(3,-b,K))%K; return ((3**b*r+D)>>k)%(1<<m)
bad=0;tot=0
for m,k in ((5,13),(6,22),(7,39),(8,71)):
    for z1,z2 in itertools.combinations(range(k),2):
        tot+=1
        assert Dclosed(k,z1,z2)==Ddirect(k,(z1,z2))
        v,_=endpoint_exact(k,(z1,z2))
        if v%(1<<m)!=endpoint_closed(k,z1,z2,m): bad+=1
print("pairs tested",tot,"mismatches",bad)
