# B12/B13 numerics. T = shortcut map. H(x)=sup_L (2*odd_L - L) over orbit prefixes, computed by running orbit to 1
# and adding the exact tail along the 1,2 cycle (score +1 on 1->2 then -1 on 2->1, so max over tail = score at 1 + 1).
import sys
def Hdirect(x):
    s=0; best=0
    while x!=1:
        if x&1: s+=1; x=(3*x+1)//2
        else: s-=1; x//=2
        best=max(best,s)
    return max(best,s+1)   # step 1->2 (odd): +1
N=1<<int(sys.argv[1])
H=[0]*(N+1)
bad=0
for x in range(1,N+1): H[x]=Hdirect(x)
# identity H(x)=max(0, s(x)+H(Tx)) for x>=2 (x=1 is on the cycle: T(1)=2, H(2)=? check too)
for x in range(1,N+1):
    t=(3*x+1)//2 if x&1 else x//2
    s=1 if x&1 else -1
    Ht=H[t] if t<=N else Hdirect(t)
    if H[x]!=max(0,s+Ht): bad+=1
print("x<=%d: identity violations:"%N,bad)
# R2 reductions: x even => H(x)=max(0,H(x/2)-1); x=1 mod 4 => H(x)=max(1,H((3x+1)/2... ) with y=(3x+1)/4 : two steps
v=0
for x in range(2,N+1):
    if x%2==0 and H[x]!=max(0,H[x//2]-1): v+=1
print("even-reduction violations:",v)
v=0;n=0
for x in range(5,N+1,4):  # x=1 mod 4: T(x)=(3x+1)/2 odd? (3x+1)/2 with x=1 mod 4 is even -> T^2 x=(3x+1)/4
    y=(3*x+1)//4
    n+=1
    # score path: +1 then -1, so partial max 1, then tail: H(x)=max(1, 0+H(y))
    if H[x]!=max(1,H[y]): v+=1
print("x=1 mod 4 two-step reduction H(x)=max(1,H((3x+1)/4)): checked",n,"violations",v)
print("max H over x<=N:",max(H[1:]),"at",H.index(max(H[1:])))
