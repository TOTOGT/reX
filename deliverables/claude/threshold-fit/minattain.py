import itertools
def vals(k,b):
    K=1<<k;S=set();inv=pow(3,-b,K)
    for P in itertools.combinations(range(k),b):
        D=sum((3**(b-1-i))<<j for i,j in enumerate(P)); r=(-D*inv)%K
        S.add((3**b*r+D)>>k)
    return S
for b in range(1,7):
    full=set(v for v in range(1,3**b) if v%3)
    for k in range(b,40):
        if b>=6 and k>30: break
        S=vals(k,b)
        if S==full: print(f"b={b}: V_b first fully attained at k={k} (|V_b|={len(full)}, C(k,b)={__import__('math').comb(k,b)})",flush=True);break
    else: print(f"b={b}: not attained up to scan limit")
