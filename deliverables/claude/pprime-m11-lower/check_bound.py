# sanity: for all r<2^k (k=14..20) with b=7 odd steps, T^k r <=2203 and 3 does not divide it
mx=0;bad=0;n=0
for k in (14,18,20):
    for r in range(1<<k):
        x=r;b=0
        for _ in range(k):
            if x&1: x=(3*x+1)//2;b+=1
            else: x//=2
        if b==7:
            n+=1; mx=max(mx,x); bad+= (x>2203 or x%3==0)
print("itineraries with b=7:",n,"max endpoint",mx,"violations",bad)
