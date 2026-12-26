# C12: integer recurrence for I_a(z) = D_a * pi_a(z), D_a = 2^(2*3^(a-1)) - 1, chain y -> y/2 or (3y+1)/2 on Z/3^a (prob 1/2 each).
# Hand lemma (see note.md): with C_a = D_a/D_{a-1} (an integer), N = 2*3^(a-1):
#   I_a(2z) = 2 I_a(z) - C_a * [z = 2 mod 3] * I_{a-1}(((2z-1)/3) mod 3^(a-1))        (z unit mod 3^a)
#   I_a(z0) = (sum_{i<N} 2^(N-1-i) [2^i z0 = 2 mod 3] I_{a-1}(w_i)) / D_{a-1}   (orbit-sum; the division is exact -- checked, NOT proved)
# No rational solve, no float. Everything is checked afterwards by direct stationarity and projection in integers.
import sys, math
from math import gcd
def levels(A):
    I={1:{1:1,2:2}}  # a=1: pi_1=(0,1/3,2/3), D_1=3
    for a in range(2,A+1):
        P=3**a; Pm=3**(a-1); N=2*3**(a-1); D=2**N-1; Dm=2**(N//3)-1; C=D//Dm; assert C*Dm==D
        prev=I[a-1]
        def w(z): # ((2z-1)/3) mod 3^(a-1), z = 2 mod 3
            return ((2*z-1)//3)%Pm
        z0=1; s=0; z=z0
        for i in range(N):
            if z%3==2: s+=(1<<(N-1-i))*prev.get(w(z),0)
            z=2*z%P
        assert z==z0
        assert s%Dm==0,'orbit sum not divisible by D_{a-1}'
        cur={z0:s//Dm}; z=z0
        for i in range(N-1):
            nz=2*z%P
            sub=C*prev.get(w(z),0) if z%3==2 else 0
            cur[nz]=2*cur[z]-sub
            z=nz
        # closure: stepping once more must return I(z0)
        sub=C*prev.get(w(z),0) if z%3==2 else 0
        assert 2*cur[z]-sub==cur[z0],"orbit does not close"
        assert len(cur)==N
        I[a]=cur
    return I
def check(a,I):
    P=3**a; D=2**(2*3**(a-1))-1; cur=I[a]
    assert all(v>=0 for v in cur.values()) and sum(cur.values())==D
    assert all(z%3!=0 for z in cur)
    # stationarity in integers: 2 I(z) = I(2z) + sum over y with (3y+1)/2 = z of I(y)   [y odd: (3y+1)/2 mod P]
    inc={}
    for y,v in cur.items():
        t=(3*y+1)*pow(2,-1,P)%P   # (3y+1)/2 mod 3^a
        inc[t]=inc.get(t,0)+v
    for z in range(P):
        lhs=2*cur.get(z,0); rhs=cur.get(2*z%P,0)+inc.get(z,0)
        assert lhs==rhs,(a,z)
    # three-lift sum identity: sum_{y'=y mod 3^(a-1)} I_a(y') = C_a I_{a-1}(y)
    if a>=2:
        Pm=3**(a-1); C=D//(2**(2*3**(a-2))-1); S={}
        for y,v in cur.items(): S[y%Pm]=S.get(y%Pm,0)+v
        for y in range(Pm): assert S.get(y,0)==C*I[a-1].get(y,0),(a,y)
    g=0
    for v in cur.values(): g=gcd(g,v)
    g=gcd(g,D)
    return D,g
if __name__=="__main__":
    A=int(sys.argv[1]); I=levels(A)
    for a in range(1,A+1):
        D,g=check(a,I)
        v3=0; x=D
        while x%3==0: x//=3; v3+=1
        gg=g; v3g=0
        while gg%3==0 and gg>0: gg//=3; v3g+=1
        print("a=%d: D_a has %d bits, v3(D_a)=%d; stationarity+projection verified in integers; gcd(D_a, all I_a(z)) = %s -> lcm of reduced denominators = D_a/gcd = %s D_a"%(a,D.bit_length(),v3,g if g<10**6 else "huge", "1*" if g==1 else "NOT"),flush=True)
