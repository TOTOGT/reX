# claude, 26 Dec 2026: numeric check of the prefix identities used in ChatGPT REVIEW.md R2/R4 (H=2g, g(x)=sup_L(o_L(x)-L/2)).
# H(x)=max(0, s(x)+H(Tx)), s=+1 odd,-1 even; plus R2 reductions. Exact integers; H via orbit to 1 then 1,2 tail (score +1 at the first odd step from 1).
import sys
N=int(sys.argv[1])
from functools import lru_cache
sys.setrecursionlimit(10000)
H={1:1}   # from 1: odd step gives +1 then 2 gives -1 : sup = 1 (H=2g, g=1/2)
H[2]=0
def Hf(x):
    stack=[]
    while x not in H:
        stack.append(x); x=(3*x+1)//2 if x&1 else x//2
    for y in reversed(stack):
        t=(3*y+1)//2 if y&1 else y//2
        H[y]=max(0,(1 if y&1 else -1)+H[t])
    return H[stack[0]] if stack else H[x]
bad=0
for x in range(1,N):
    Hf(x)
# note H[2]=0 base is consistent: H(2)=max(0,-1+H(1))=0
assert H[2]==max(0,-1+H[1])
for x in range(3,N):
    t=(3*x+1)//2 if x&1 else x//2
    if H[x]!=max(0,(1 if x&1 else -1)+H[t]): bad+=1
    if x%2==0 and H[x]!=max(0,H[x//2]-1): bad+=1          # g(x)=max(0,g(x/2)-1/2)
    if x%3==2 and x%2==1 and False: pass
    if x%3==2:
        p=(2*x-1)//3
        if p%2==1 and p>0 and H[p]!=H[x]+1 and H[x]+1>0: bad+=1  # g(p)=g(x)+1/2 (p odd, Tp=x)
    if x%4==1 and x>1:
        y=(3*x+1)//4
        if H[x]!=max(1,H[y]): bad+=1                          # g(x)=max(1/2,g(y))
print("checked x<",N,"violations:",bad)
