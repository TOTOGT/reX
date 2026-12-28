# m=12, k=1034, b'=1032: EXHAUSTIVE image of all C(1034,2)=534061 two-zero itineraries via the closed form
#   v = D(z1,z2) * 2^(-k) mod 3^b'   (D given in closed_form.py, verified there for k<=22),
# then key = v mod 2^12.  Cross-check of the closed form against direct iteration of T on a random sample.
import random, sys
k=1034; bp=k-2; Q=4096; N3=3**bp
p3=[3**i for i in range(k+2)]; p2=[2**i for i in range(k+2)]
inv2k=pow(2,-k,N3)
def D(z1,z2):
    return (p3[k-2-z1]*(p3[z1]-p2[z1]) + p2[z1+1]*p3[k-1-z2]*(p3[z2-z1-1]-p2[z2-z1-1])
            + p2[z2+1]*(p3[k-z2-1]-p2[k-z2-1]))
def T(x): return x>>1 if x%2==0 else (3*x+1)>>1
# sample cross-check by direct iteration
M=1<<k; inv=pow(p3[bp],-1,M); random.seed(7); bad=0
for _ in range(300):
    z1=random.randrange(k-1); z2=random.randrange(z1+1,k)
    r=(-D(z1,z2)*inv)%M; y=r; zs=[]
    for i in range(k):
        if not y&1: zs.append(i)
        y=T(y)
    if zs!=[z1,z2] or y!=(D(z1,z2)*inv2k)%N3: bad+=1
print("direct cross-check sample 300: mismatches",bad)
cnt=[0]*Q
for z1 in range(k-1):
    for z2 in range(z1+1,k):
        cnt[((D(z1,z2)*inv2k)%N3)%Q]+=1
miss=[i for i in range(Q) if cnt[i]==0]
print("pairs",sum(cnt),"distinct residues mod 4096 reached by two zeros:",Q-len(miss),"missing:",len(miss),miss[:20])
print("min multiplicity",min(c for c in cnt if c), "max",max(cnt), "mean %.1f"%(sum(cnt)/Q))
