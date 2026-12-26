"""Independent check of the witness tables in CutMatWit5/6/7.lean (my own Python, plain integers).
For (k,m): table w[b][t] for b<ordL m, t<2^m must satisfy 0<=w<2^k, T^k(w) = t mod 2^m, 3^(odd count) = 3^b mod 2^m."""
import re,sys
CASES=[(13,5,"CutMatWit5.lean"),(22,6,"CutMatWit6.lean"),(39,7,"CutMatWit7.lean"),(71,8,"CutMatWit8.lean")]
def ordL(L): return 2**(L-2) if L>=3 else L
def T(x): return x//2 if x%2==0 else (3*x+1)//2
for k,m,f in CASES:
    s=open(f).read()
    lists=re.findall(r'def (\w+) : List ℤ := \[([^\]]*)\]',s)
    print(f,"lists:",[(n,len(v.split(','))) for n,v in lists][:6],"... total",len(lists))
    ents=[]
    for n,v in lists: ents.append([int(x) for x in v.replace('\n',' ').split(',') if x.strip()])
    # layout: either one list of ordL*2^m (b-major) or one list per b
    flat=[x for e in ents for x in e]
    M=2**m; R=ordL(m)
    assert len(flat)==R*M, (len(flat),R*M)
    bad=0
    for b in range(R):
        for t in range(M):
            r=flat[b*M+t]; x=r; odd=0
            for _ in range(k):
                if x&1: odd+=1
                x=T(x)
            if not(0<=r<2**k and x%M==t and pow(3,odd,M)==pow(3,b,M)): bad+=1
    print(f"  k={k} m={m} entries={len(flat)} bad={bad}")
