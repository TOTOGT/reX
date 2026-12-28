# Independent check: k=1033, slope class 8 (odd counts b=8 or 1032 only), conservative superset V_8 for b=8.
M=4096;k=1033;b=1032
pow3=[3**i for i in range(k+5)]
low={v%M for v in range(1,3**8) if v%3}
img=set()
K=1<<k
for z in range(k):
    D=0;c=0
    for n in range(k-1,-1,-1):
        if n==z: continue
        D+=pow3[c]<<n;c+=1
    assert c==b
    r=(-D*pow(pow3[b],-1,K))%K
    x=r;cnt=0
    for _ in range(k):
        if x&1:cnt+=1;x=(3*x+1)//2
        else:x//=2
    assert cnt==b and 0<=r<K
    img.add(x%M)
miss=sorted(set(range(M))-low-img)
print(f"|V_8 mod 4096|={len(low)}, one-zero image (direct iteration) {len(img)}, missing {len(miss)}, first {miss[:8]}")
# class-8 odd counts at k=1033: b=8+1024j<=1033 -> j=0,1 only
print("odd counts in class 8 at k=1033:",[8+1024*j for j in range(3) if 8+1024*j<=k])
