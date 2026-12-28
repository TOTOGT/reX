# independent g(x)=sup_L (odd_L - L/2) recompute, in doubled units H=2*odd-L
W=[13371194527,31694683323,35656518739,75128138247,133561134663,142626074959,150256276495,277625049031,296467764763]
for x in W:
    s=0;best=0;first=0;L=0;y=x
    while True:
        if y==1: 
            # tail 1->2->1: score alternates +1,-1 ; sup adds at most +1 at next step
            if s+1>best: best,first=s+1,L+1
            break
        o=y&1; s+=1 if o else -1; L+=1
        if s>best: best,first=s,L
        y=(3*y+1)//2 if o else y//2
    print(x,"H=",best,"g=",best/2,"first_peak_L=",first,"reaches1_at",L)
