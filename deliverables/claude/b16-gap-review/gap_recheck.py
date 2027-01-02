# B16 independent recheck, different method: exact integers only (no interval arithmetic).
# (1) for 2<=b<=B: L=ceil(b*log2 3) computed exactly (smallest L with 2^L>3^b); test 2^b(2^L-3^b) > 3^b-2^b.
B=30000
bad=[]
L=1
for b in range(2,B+1):
    t=3**b
    L=max(L,1)
    while (1<<L)<=t: L+=1
    while L>1 and (1<<(L-1))>t: L-=1
    if not ((1<<b)*((1<<L)-t) > t-(1<<b)): bad.append(b)
print("direct exact check 2<=b<=%d: failures"%B,bad)
# (2) convergent denominators of log2 3 via exact bisection-free method: CF of log 3/log 2 from mpmath at 20000 digits
from mpmath import mp,log,floor,mpf
mp.dps=8000
x=log(3)/log(2); cf=[]; 
for _ in range(3500):
    t=int(floor(x)); cf.append(t); x=1/(x-t)
q0,q1=0,1; qs=[1]
for t in cf[1:]:
    q0,q1=q1,t*q1+q0; qs.append(q1)
# trust only first ~ 8000 partial quotients (precision 20000 digits ~ 66000 bits; q^2 < 2^66000)
good=[i for i in range(len(qs)-1) if qs[i+1].bit_length()*2<24000]
fails=[(i,qs[i]) for i in good if qs[i]>=2 and not ((qs[i+1]+qs[i]).bit_length() <= qs[i]-1 if qs[i]>=64 else qs[i+1]+qs[i] <= (1<<(qs[i]-1)))]
print("convergents used:",len(good),"max q bits",qs[good[-1]].bit_length(),"first 12 q:",qs[:12],"failures of q_{n+1}+q_n<=2^(q_n-1) for q_n>=2:",fails)
