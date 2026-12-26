"""Check: for itinerary eps (bits eps_i = parity of T^i r), with ones at positions n_1<...<n_b,
u = -sum_j 3^{-j} 2^{n_j} mod 2^{k+m};  T^k r = -3^b * floor(u/2^k)  (mod 2^m)  and r = u mod 2^k."""
import sys
def T(x): return x//2 if x%2==0 else (3*x+1)//2
m=int(sys.argv[1]);k=int(sys.argv[2]);Q=1<<m;M=1<<(k+m);bad=0
for r in range(1<<k):
    x=r;pos=[]
    for i in range(k):
        if x&1: pos.append(i)
        x=T(x)
    b=len(pos)
    u=(-sum(pow(3,-(j+1),M)*(1<<n) for j,n in enumerate(pos)))%M
    t=(-pow(3,b,Q)*(u>>k))%Q
    if (u%(1<<k))!=r or t!=x%Q: bad+=1
print(f"m={m} k={k}: {1<<k} itineraries, mismatches {bad}")
