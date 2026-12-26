# B13: inverse chain y -> x=(4y-1)/3 (needs y=1 mod 3), for which g(x)=max(1/2,g(y)) (x=1 mod 4 is then automatic). Verify g by exact big-int iteration.
def g2(x):  # 2*g(x) = max over L of (2*odd_L - L), orbit run to 1 then cycle contributes at most +1 more
    s=0;best=0;L=0;ext=0
    while True:
        if x==1:
            if ext==2: break
            ext+=1
        o=x&1; s+=2*o-1; best=max(best,s)
        x=(3*x+1)//2 if o else x//2
    return best
roots=[13371194527,31694683323,75128138247,133561134663]
for r in roots:
    y=r; print("root",r,"bits",r.bit_length(),"g",g2(r)/2)
    while y%3==1:
        x=(4*y-1)//3
        assert x%4==1 and (3*x+1)//4==y
        print("  ->",x,"bits",x.bit_length(),"g",g2(x)/2)
        y=x
        if y.bit_length()>40: break
    else:
        print("  chain stops: next y =",y,"mod 3 =",y%3)
