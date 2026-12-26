# B4: shrinking-modulus recurrence of ChatGPT generate.cpp/m23.cpp, re-implemented from the hand derivation and tested
# against direct modular inverse powers.  Y_j = 3^(-j) mod 2^(e_j), e_j = k+m-j;  A_j = 2^j Y_j = (2/3)^j mod 2^(k+m).
# Step: Y_{j+1} = (Y_j mod 2^(e-1) + h 2^(e-1)) / 3, h in {0,1,2} with 3 | numerator, h = -(Y mod 3) * (2^(e-1))^(-1) mod 3.
# Proof: numerator N = Y + h 2^(e-1) < 3*2^(e-1), 3|N, 3*(N/3) = N == Y == 3^(-j) (mod 2^(e-1)), so N/3 == 3^(-j-1) (mod 2^(e-1)).
import random
def test(k,m,starts):
    n=k+m; bad=0
    for begin in starts:
        e=n-begin; mod=1<<e; Y=pow(pow(3,-1,mod),begin,mod)
        for j in range(begin,n-1):
            # invariant: Y == 3^-j mod 2^(n-j)
            assert Y==pow(3,-j,1<<(n-j)),(k,m,begin,j)
            A=(Y<<j)%(1<<n)
            assert A==(pow(2,j,1<<n)*pow(3,-j,1<<n))%(1<<n)
            mod>>=1; Y%=mod
            inv=2 if (n-j-1)%2 else 1
            h=(3-((Y%3)*inv)%3)%3
            N=Y+mod*h; assert N%3==0 and N<3*mod
            Y=N//3
    return True
for (k,m) in [(10,4),(37,5),(101,8),(257,9),(1000,12)]:
    test(k,m,[0,1,(k+m)//3,(k+m)//2,k+m-5])
print("recurrence OK for all tested (k,m,begin); invariant Y_j = 3^-j mod 2^(k+m-j) and A_j=(2/3)^j mod 2^(k+m) checked at every step")
