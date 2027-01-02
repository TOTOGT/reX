import sys,itertools
def T(x): return x//2 if x%2==0 else (3*x+1)//2
k=int(sys.argv[1]);b=int(sys.argv[2]);S=set()
for r in range(1<<k):
    x=r;c=0
    for _ in range(k): c+=x&1; x=T(x)
    if c==b: S.add(x%512)
print(f"k={k} b={b} reached {len(S)} of 512; missing:",*[i for i in range(512) if i not in S])
