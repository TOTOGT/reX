from m13lib import *
m=13;M=1<<m;k=2057;b=2056
low={v%M for v in range(1,3**8) if v%3}
img=set()
for z in range(k):
    t,r,bb=endpoint(k,[z]); assert bb==b
    if z%50==0: assert verify(r,k,b,t)   # direct iteration on a sample of positions
    img.add(t%M)
miss=sorted(set(range(M))-low-img)
print(f"m=13 k=2057 class 8 (odd counts {[8+2048*j for j in range(2) if 8+2048*j<=k]}): |V_8 mod 8192|={len(low)}, one-zero image {len(img)}, missing {len(miss)}, first {miss[:8]}")
