from fractions import Fraction
def profile(x, cap=10000):
    s=x; score=0; highest=0; first=0; L=0
    while L<cap:
        if s==1:
            # Score can increase by one on the first odd step in 1,2 cycle.
            if score+1>highest: highest,first=score+1,L+1
            return highest,first,L
        odd=s%2
        score+=2*odd-1
        L+=1
        if score>highest: highest,first=score,L
        s=(3*s+1)//2 if odd else s//2
    raise RuntimeError((x,cap))
witnesses=[(13371194527,168,716),(31694683323,168,722),(35656518739,167,719),(75128138247,168,728),(133561134663,168,732),(142626074959,165,721),(150256276495,167,729),(277625049031,174,760),(296467764763,171,749)]
for x,expected,claimed_at in witnesses:
    g,j,t=profile(x)
    assert g==expected
    # verify score at claimed L, allowing ties
    y=x; p=0
    for _ in range(claimed_at):
        p+=2*(y%2)-1
        y=(3*y+1)//2 if y%2 else y//2
    assert p==expected
    print(f'x={x} bits={x.bit_length()} g={Fraction(g,2)} first_peak={j} claimed_peak={claimed_at} at_1={t}')
# a=1 exact stationarity
p=[Fraction(0),Fraction(1,3),Fraction(2,3)]
mu=[Fraction(0)]*3
for i in range(3):
    mu[(i*2)%3]+=p[i]/2
    mu[2]+=p[i]/2
assert mu==p
tv=lambda x,y:sum(abs(a-b) for a,b in zip(x,y))/2
print('a=1 stationary=',p,'TV(cycle law,stationary)=',tv([0,Fraction(1,2),Fraction(1,2)],p))
