# check: c*D_(a-1) = sum_{k<3^(a-1)} I_(a-1)(((4^k-1)/3) mod 3^(a-1)) * 4^(-k)  (mod p), p | C_a, p != 3
import sys; sys.path.insert(0,'.')
import g2_mod_p as g
tot=bad=0
for a in range(2,10):
    for p in g.primes_for(a,3000000)[:6]:
        I=g.levels_mod_p(a,p); Pm=3**(a-1); P=3**a
        Dm=(pow(2,2*Pm//3,p)-1)%p
        i4=pow(4,-1,p); s=0; x=1; q=1
        for k in range(Pm):
            s=(s+I[a-1].get(((x-1)//3)%Pm,0)*q)%p
            x=x*4%P; q=q*i4%p
        assert x==1
        ok=(s==I[a][1]*Dm%p); tot+=1; bad+=(not ok)
        print(a,p,ok,flush=True)
print("pairs",tot,"mismatches",bad)
