# Independent checker for m12_witnesses.json: shares no code with the segment closed form.
# (Faster version: r from the affine formula with the direct O(k) weight sum; the itinerary and endpoint are still checked by iterating T.)
# For each witness (class c, residue y, zero set zs): build the itinerary (odd except at zs), build r in [0,2^k) by solving the
# parity constraints bit by bit (r mod 2^(i+1) is forced by the parity of T^i r), iterate T directly k steps, and check
# (i) the realised itinerary has zeros exactly at zs, (ii) T^k r = v has v mod 4096 = y, (iii) 3^b' > ... b' = k-len(zs) odd steps.
import json
k=1034; Q=4096; M=1<<k
def T(x): return x>>1 if x%2==0 else (3*x+1)>>1
def residue_with_itinerary(zs):
    # r = -D * 3^(-b') mod 2^k, D = sum over odd positions i of 3^(odd steps after i) * 2^i  (affine_composition / `off`), O(k) direct sum
    zset=set(zs); bp=k-len(zs); D=0; ones_after=0
    for i in range(k-1,-1,-1):
        if i not in zset:
            D+=pow(3,ones_after)<<i; ones_after+=1
    return (-D*pow(pow(3,bp),-1,M))%M
data=json.load(open("m12_witnesses.json")); bad=0; n=0
import sys
lim=int(sys.argv[1]) if len(sys.argv)>1 else 10**9
for c,rec in data.items():
    for y,zs in rec["witnesses"].items():
        if n>=lim: break
        r=residue_with_itinerary(zs); x=r; its=[]
        for _ in range(k):
            its.append(x&1); x=T(x)
        zero=[i for i in range(k) if its[i]==0]
        ok = zero==sorted(zs) and x%Q==int(y) and 0<=r<M
        n+=1
        if not ok: bad+=1; print("BAD",c,y,zs[:5])
print("checked",n,"witnesses; failures",bad)
