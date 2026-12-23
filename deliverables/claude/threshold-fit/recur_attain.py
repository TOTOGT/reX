# Own implementation: exact endpoint-set recursion E(k+1,b) from E(k,b') via r = a + 2^k e, y = z + 3^b' e, then one T step.
import sys
B=int(sys.argv[1]); K=int(sys.argv[2])
S=[set() for _ in range(B+2)]; S[0]={0}  # k=0: r=0, b=0, endpoint 0
first={}
for k in range(0,K):
    N=[set() for _ in range(B+2)]
    for b in range(0,B+1):
        for z in S[b]:
            for e in (0,1):
                y=z+e*3**b
                if y%2==0: N[b].add(y//2)
                elif b+1<=B: N[b+1].add((3*y+1)//2)
    S=N
    for b in range(1,B+1):
        if b not in first and len(S[b])==2*3**(b-1) and all(v%3 and 1<=v<3**b for v in S[b]): first[b]=k+1
    if len(first)==B: break
print("first full attainment k_b (recursion):",dict(sorted(first.items())))
print("4b-2 bound holds:",all(first[b]<=4*b-2 for b in first),{b:(first[b],4*b-2) for b in first})
