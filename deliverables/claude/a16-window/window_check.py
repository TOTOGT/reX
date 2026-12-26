# A16: (1) brute-force the existential over t against the canonical-residue window test of A16Window.exists_t_iff on small (n,m,j,w);
# (2) E1 (set of w reached by one-zero words) for several levels via the window test, compared with the note's formula E1={(h_j+1)3^(n-1)-1 mod 2^m}; m=11 negative control (w0 hit).
def window(n,m,j,w):
    Q=2**(n+m); u=pow(3**(n-1),-1,Q)
    X=2**n*(w+1)*u-2**j*3**(n-1-j)*u
    T=X%Q
    return 1<=T<=2**n
def brute(n,m,j,w):
    Q=2**(n+m)
    return any((3**(n-1)*t+2**j*3**(n-1-j)-2**n*(w+1))%Q==0 for t in range(1,2**n+1))
bad=0;cnt=0
for n in range(1,7):
    for m in range(1,5):
        for j in range(n):
            for w in range(2**m):
                cnt+=1; bad+= window(n,m,j,w)!=brute(n,m,j,w)
print("window test vs brute-force over t:",cnt,"cases, mismatches",bad)
def E1_window(m):
    M=2**m; d=M//4; c=0
    while 3**c<2*M: c+=1
    n=d+c; Q=2**(n+m); u=pow(3**(n-1),-1,Q); E=set()
    for j in range(n):
        base=-(2**j*3**(n-1-j)*u)
        for w in range(M):
            X=2**n*(w+1)*u+base
            if 1<=X%Q<=2**n: E.add(w)
    return n,E
def E1_formula(m):
    M=2**m; d=M//4; c=0
    while 3**c<2*M: c+=1
    n=d+c; Q=2**(n+m); inv3=pow(3,-1,Q); E=set()
    for j in range(n):
        v=pow(inv3,j,Q); h=(v>>(n-j))%M   # bits [n-j, n-j+m) of 3^-j mod 2^(n+m)
        E.add(((h+1)*pow(3,n-1,M)-1)%M)
    return n,E
for m in (4,5,6,7,8,9,10,11):
    n,E=E1_window(m); n2,F=E1_formula(m)
    M=2**m; w0=3*((M-1)//3)
    print(f"m={m}: n={n}, |E1|={len(E)}, window test == note formula: {E==F}, w0={w0} in E1: {w0 in E}")
