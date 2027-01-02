# Re-check of the hypothesis of CutFolded.cutMat_rank_eq_of_full for small (k,m): is every (3^b mod 2^m, t) pair hit by (3^odd(itin k r), T^k r), 0<=r<2^k ?
# T(x)=x/2 (even), (3x+1)/2 (odd). T^k r exact integer. b ranges over residues of 3^b mod 2^m (order of 3 divides 2^(m-2) for m>=3; 2 for m=2).
def tk(r,k):
    x=r;o=0
    for _ in range(k):
        if x%2: x=(3*x+1)//2;o+=1
        else: x//=2
    return x,o
def full(k,m):
    M=2**m;pw=set();p=1
    while p not in pw: pw.add(p);p=p*3%M
    got=set()
    for r in range(2**k):
        x,o=tk(r,k);got.add((pow(3,o,M),x%M))
    return len(got)==len(pw)*M and all((q,t) in got for q in pw for t in range(M))
for m,k in [(2,6),(3,8),(4,9),(5,13)]:
    print(f"m={m}: full at k={k}: {full(k,m)}; at k={k-1}: {full(k-1,m)}")
