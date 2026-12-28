# For each L, over ALL x in [1,2^L): x with 3^b<2^L (b odd steps in the L-window) but x_L >= x ("fails to descend despite a descending itinerary").
# Direct iteration. Reports the count, the smallest and the largest such x, and largest/2^L.
for L in range(2,23):
    lo=1<<L; cnt=0; first=None; last=None
    for x in range(1,lo):
        y=x;b=0
        for _ in range(L):
            if y&1: y=(3*y+1)>>1;b+=1
            else: y>>=1
        if 3**b<lo and y>=x:
            cnt+=1; last=(x,b,y)
            if first is None: first=(x,b,y)
    print(f"L={L} count={cnt} first={first} last={last}",flush=True)
