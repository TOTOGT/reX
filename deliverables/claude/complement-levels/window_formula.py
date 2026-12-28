# Closed form for one-zero endpoints at depth n (derived by hand, see note):
#   word with its single even step at position j (0<=j<n):  2^n (x+1) = 3^(n-1) (s+1) + 2^j 3^(n-1-j)
#   x mod 2^m = (h_j + 1) * 3^(n-1) - 1  (mod 2^m),  h_j = bits [n-j, n-j+m) of (3^(-j) mod 2^(n+m)).
import sys
def E1_window(m, n):
    K=n+m; M=1<<m
    g=1  # 3^{-0}
    inv3=pow(3,-1,1<<K)
    E={}
    c3=pow(3,n-1,M)
    for j in range(n):
        N=n-j
        h=(g>>N)&(M-1)
        E.setdefault(((h+1)*c3-1)%M,[]).append(j)
        g=(g*inv3)&((1<<K)-1)
    return E
if __name__=="__main__":
    from w0_test import E1set
    for m in range(4,14):
        Mm,c,n,E=E1set(m)
        W=E1_window(m,n)
        print(m,"match:",W==E, flush=True)
