# A17: H(m) := 3^(c-1)+3(c-1)+5 < 5*2^(m-2) (T42 closed form, m>=7), c=min{j: 3^j >= 2^(m+1)}.
# Idealised: I(m) := 3^c < (15/8) 2^(m+1)  [= 3^(c-1) < 5*2^(m-2)]. Compare exactly, m<=6000; compare density to log_3(15/8).
import math
Hc=0; Ic=0; diff=[]
N=6000
for m in range(7,N+1):
    c=0; p=1
    while p<2**(m+1): p*=3; c+=1
    H = 3**(c-1)+3*(c-1)+5 < 5*2**(m-2)
    I = 3**(c-1) < 5*2**(m-2)
    Hc+=H; Ic+=I
    if H!=I: diff.append(m)
print("m=7..%d: #H=%d (%.4f), #I=%d (%.4f), log_3(15/8)=%.4f; m where H != I: %s"%(N,Hc,Hc/(N-6),Ic,Ic/(N-6),math.log(15/8,3),diff))
# running density at checkpoints
c_=0
for X in (100,300,1000,3000,6000):
    cnt=0
    for m in range(7,X+1):
        c=0;p=1
        while p<2**(m+1): p*=3;c+=1
        cnt+= 3**(c-1)+3*(c-1)+5 < 5*2**(m-2)
    print(X,cnt/(X-6))
