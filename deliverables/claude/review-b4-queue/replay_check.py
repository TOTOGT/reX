# Independent recomputation of ChatGPT's replay_orbit.txt witnesses (queue 2026-12-25): H(x)=2g(x), own code (orbit to 1 + exact 1,2 tail).
from fractions import Fraction
def H(x):
    s=0;best=0
    while x!=1:
        if x&1: s+=1; x=(3*x+1)//2
        else: s-=1; x//=2
        best=max(best,s)
    return max(best,s+1)
claimed={13371194527:Fraction(84),31694683323:Fraction(84),35656518739:Fraction(167,2),75128138247:Fraction(84),133561134663:Fraction(84),142626074959:Fraction(165,2),150256276495:Fraction(167,2),277625049031:Fraction(87),296467764763:Fraction(171,2)}
ok=True
for x,g in claimed.items():
    mine=Fraction(H(x),2); print(x,x.bit_length(),"mine",mine,"claimed",g,"OK" if mine==g else "MISMATCH"); ok&=(mine==g)
print("all agree:",ok)
# a=1 stationary law and TV
p=[Fraction(0),Fraction(1,3),Fraction(2,3)]
mu=[sum(p[i]*(Fraction(1,2)*(((i*2)%3)==j)+Fraction(1,2)*(j==2)) for i in range(3)) for j in range(3)]
print("a=1 stationary:",mu==p,"TV(cycle(0,1/2,1/2), pi_1) =",sum(abs(a-b) for a,b in zip([0,Fraction(1,2),Fraction(1,2)],p))/2)
