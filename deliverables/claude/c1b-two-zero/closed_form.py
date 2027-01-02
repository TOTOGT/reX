# Closed form for an itinerary of length k with exactly two zeros (even steps) at 0-based positions z1<z2, b=k-2 odd steps.
# D(z1,z2) = 3^(k-2-z1)(3^z1-2^z1) + 2^(z1+1) 3^(k-1-z2)(3^(z2-z1-1)-2^(z2-z1-1)) + 2^(z2+1)(3^(k-z2-1)-2^(k-z2-1))
# 2^k * T^k(r) = 3^b r + D  for the residue r in [0,2^k) with that itinerary; r = -D 3^(-b) mod 2^k.
# By Fact A (T^k r <= 3^b-1) the endpoint is the canonical residue: v = D * 2^(-k) mod 3^b.
import sys
def T(x): return x//2 if x%2==0 else (3*x+1)//2
def D(k,z1,z2):
    return (3**(k-2-z1)*(3**z1-2**z1) + 2**(z1+1)*3**(k-1-z2)*(3**(z2-z1-1)-2**(z2-z1-1))
            + 2**(z2+1)*(3**(k-z2-1)-2**(k-z2-1)))
def D_direct(k,zs):
    tot=0
    for i in range(k):
        if i in zs: continue
        ones_after=sum(1 for j in range(i+1,k) if j not in zs)
        tot+=3**ones_after*2**i
    return tot
bad=0;cnt=0
for k in range(3,int(sys.argv[1])+1):
    b=k-2; inv3=pow(3,-b,2**k) if b>0 else 1
    for z1 in range(k):
        for z2 in range(z1+1,k):
            d=D(k,z1,z2); assert d==D_direct(k,{z1,z2}),(k,z1,z2)
            r=(-d*inv3)%(2**k)
            y=r; its=[]
            for _ in range(k):
                its.append(y&1); y=T(y)
            ok_it = [i for i in range(k) if its[i]==0]==[z1,z2]
            v=(d*pow(2,-k,3**b))%(3**b)
            cnt+=1
            if not(ok_it and y==v): bad+=1; print("MISMATCH",k,z1,z2,ok_it,y,v)
print("k<=",sys.argv[1],"cases",cnt,"mismatches",bad)
