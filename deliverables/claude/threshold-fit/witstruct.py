import itertools
def run(b,k):
    K=1<<k;inv=pow(3,-b,K);W={}
    for P in itertools.combinations(range(k),b):
        D=sum((3**(b-1-i))<<j for i,j in enumerate(P)); r=(-D*inv)%K
        v=(3**b*r+D)>>k; W.setdefault(v,[]).append(P)
    return W
for b,k in ((5,14),(6,16)):
    W=run(b,k); full=[v for v in range(1,3**b) if v%3]
    cnt=sorted((len(W[v]),v) for v in full)
    print(f"b={b} k={k}: min witnesses {cnt[:6]}, max {cnt[-3:]}, mean {sum(c for c,_ in cnt)/len(cnt):.1f}")
    # which v have witness with ones touching top position k-1 / bottom 0
    for c,v in cnt[:3]:
        print("  v",v,"witnesses",W[v][:6])
    # fraction of v with a witness that avoids position k-1 (i.e. attained at k-1)
    print("  v attained already at k-1 via ones<k-1:",sum(1 for v in full if any(P[-1]<k-1 for P in W[v])),"of",len(full))
