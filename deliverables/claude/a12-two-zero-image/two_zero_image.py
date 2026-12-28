# A12: image and collision multiplicities of the two-zero endpoint map (z1<z2) -> T^k r mod 2^m, k=k*(m)=2^(m-2)+c+1 and neighbours.
# closed form from c1b-two-zero (D, endpoint = D*2^-k mod 3^b, canonical residue), verified here against direct iteration at small k.
import sys
from collections import Counter
def D(k,z1,z2):
    b=k-2
    return (3**(k-2-z1)*(3**z1-2**z1)+2**(z1+1)*3**(k-1-z2)*(3**(z2-z1-1)-2**(z2-z1-1))+2**(z2+1)*(3**(k-z2-1)-2**(k-z2-1)))
def endpoint(k,z1,z2):
    b=k-2; N=3**b
    return (D(k,z1,z2)*pow(2,-k,N))%N
def direct(k,z1,z2):
    # build r by choosing bits: solve via weight sum; here brute: r from 2^k T^k r = 3^b r + D, r = -D*3^-b mod 2^k
    b=k-2; r=(-D(k,z1,z2)*pow(3,-b,2**k))%(2**k)
    x=r; zs=[]
    for i in range(k):
        if x&1: x=(3*x+1)//2
        else: zs.append(i); x//=2
    return zs,x
for k in (8,12,16):
    for z1 in range(k):
        for z2 in range(z1+1,k):
            zs,x=direct(k,z1,z2)
            assert zs==[z1,z2] and x==endpoint(k,z1,z2),(k,z1,z2)
print("closed form vs direct iteration verified for k=8,12,16 (all pairs)")
def kstar(m):
    M=2**m; c=0;p=1
    while p<2*M: p*=3;c+=1
    return M//4+c+1
if __name__=="__main__":
  for m in range(6,11):
      ks=kstar(m)
      for k in (ks-1,ks):
          N=3**(k-2); M=2**m
          cnt=Counter()
          for z1 in range(k):
              for z2 in range(z1+1,k):
                  cnt[endpoint(k,z1,z2)%M]+=1
          vals=list(cnt.values()); pairs=k*(k-1)//2
          print(f"m={m} k={k}{' (=k*)' if k==ks else ''}: pairs {pairs}, image {len(cnt)}/{M} residues mod 2^m, multiplicity min {min(vals)} max {max(vals)} mean {pairs/M:.2f}",flush=True)
