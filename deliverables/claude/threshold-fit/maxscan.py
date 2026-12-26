import itertools
def vals(k,b):
    K=1<<k;S=set();inv=pow(3,-b,K)
    for P in itertools.combinations(range(k),b):
        D=sum((3**(b-1-i))<<j for i,j in enumerate(P)); r=(-D*inv)%K
        S.add((3**b*r+D)>>k)
    return S
for b,ks in [(1,[1,2,3,5,8,20]),(2,[2,3,4,6,10,30]),(3,[3,4,5,6,8,12,20,40,64]),(4,[4,5,6,8,12,20,30,40]),(5,[5,6,7,8,10,14,20,30]),(6,[6,7,8,10,14,20])]:
    for k in ks:
        S=vals(k,b);full=set(v for v in range(1,3**b) if v%3)
        print(f"b={b} k={k}: |values|={len(S)} max={max(S)} (3^b-1={3**b-1}) any multiple of 3: {any(v%3==0 for v in S)} subset-of-full-set: {S<=full} equals: {S==full}")
