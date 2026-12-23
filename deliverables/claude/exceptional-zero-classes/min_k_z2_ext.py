import sys,itertools
from zero_classes import endpoint
m=int(sys.argv[1]);M=1<<m
k=int(sys.argv[2])
while True:
    seen=set()
    for zs in itertools.combinations(range(k),2):
        seen.add(endpoint(zs,k,M))
    if len(seen)==M: print(f"m={m} z=2 min_k={k} d={1<<(m-2)} ratio_to_2^(m/2)={k/2**(m/2):.2f}",flush=True);break
    k+=1
