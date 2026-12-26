# Check of the G1 proof ingredients: chi: (Z/3^(a-1))^x -> (Z/D_{a-1})^x, chi(2^k)=2^(-k); T = sum_w chi(B(w)) I_{a-1}(w) = 0 mod D_{a-1}
import c12
A=7; I=c12.levels(A)
for a in range(2,A+1):
    Pm=3**(a-1); n=2*3**(a-2); Dm=2**n-1
    dlog={}; x=1
    for k in range(n): dlog[x]=k; x=2*x%Pm
    assert len(dlog)==n and x==1          # 2 is a primitive root mod 3^(a-1)
    inv2=pow(2,-1,Pm)
    T=0
    for w,v in I[a-1].items():
        b=(3*w+1)*inv2%Pm; assert b%3==2
        T+=pow(2,-dlog[b],Dm)*v   # 2^(-k) in Z/Dm, valid since 2^n = 1 mod Dm
    T%=Dm
    # also: the orbit-sum S(z0=1) is a unit multiple of T mod Dm
    N=2*3**(a-1); P=3**a; z=1; S=0
    for i in range(N):
        if z%3==2: S+=(1<<(N-1-i))*I[a-1].get(((2*z-1)//3)%Pm,0)
        z=2*z%P
    assert (T%Dm)==0 and S%Dm==0
    print("a=%d: T = sum_w chi(B(w)) I_(a-1)(w) = %d mod D_(a-1); orbit sum S = 0 mod D_(a-1) as well"%(a,T))
