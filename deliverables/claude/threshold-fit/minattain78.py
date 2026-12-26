import itertools,math,sys
def vals(k,b):
    K=1<<k;S=set();inv=pow(3,-b,K)
    for P in itertools.combinations(range(k),b):
        D=sum((3**(b-1-i))<<j for i,j in enumerate(P)); r=(-D*inv)%K
        S.add((3**b*r+D)>>k)
    return S
for b,k0 in ((7,17),(8,19)):
    full=set(v for v in range(1,3**b) if v%3)
    for k in range(k0,30):
        S=vals(k,b)
        print(f"b={b} k={k}: reached {len(S)}/{len(full)} (all in V_b: {S<=full})",flush=True)
        if S==full: print(f"b={b}: first full attainment k={k}",flush=True);break
