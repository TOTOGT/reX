import random, sympy, itertools
def A(m):
    N=2**m; s=set(); x=1
    while x not in s: s.add(x); x=x*3%N
    return sorted(s)
def row(m,a,t):
    N=2**m; return [1 if (a*h+t)%N==y else 0 for h in range(N) for y in range(N)]
def rank(m,K):
    if not K: return 0
    return sympy.Matrix([row(m,a,t) for a,t in sorted(K)]).rank()
def pred(m,K):
    if m==0: return 1 if K else 0
    N=2**m;H=N//2
    C=set();E=set()
    for a in A(m):
        for u in range(H):
            p=[(a,u) in K,(a,u+H) in K]
            if any(p): C.add((a,u))
            if all(p): E.add((a%H if m>1 else 0, u))
    if m==1: E={(0,u) for (_,u) in E}  # U_0: single element
    if m==1: return len(C)+(1 if E else 0)
    return len(C)+pred(m-1,E)
random.seed(1); bad=0; n=0
for m in (1,2,3,4):
    U=[(a,t) for a in A(m) for t in range(2**m)]
    for trial in range(300 if m<4 else 120):
        p=random.choice([0.2,0.5,0.8,0.95])
        K={z for z in U if random.random()<p}
        r=rank(m,K); q=pred(m,K); n+=1
        if r!=q: bad+=1; print('MISMATCH',m,sorted(K),r,q)
print('tests',n,'mismatches',bad)
