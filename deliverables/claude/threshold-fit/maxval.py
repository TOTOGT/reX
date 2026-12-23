import itertools,sys
def vals(k,b):
    K=1<<k;S=set()
    for P in itertools.combinations(range(k),b):
        D=sum((3**(b-1-i))<<j for i,j in enumerate(P)); r=(-D*pow(3,-b,K))%K
        S.add((3**b*r+D)>>k)
    return S
for k,b in [(19,4),(21,4),(36,5),(24,5),(26,4)]:
    S=vals(k,b);mx=max(S);non3=[v for v in range(1,mx+1) if v%3]
    print(f"k={k} b={b}: values {len(S)}, max {mx}, all multiples-of-3 absent: {all(v%3 for v in S)}, all non-multiples of 3 in [1,{mx}] attained: {set(non3)<=S}, missing non-mult: {sorted(set(non3)-S)[:10]}")
