# C1-B: last class b*, lifted itineraries with b'=b*+2^(m-2) ones and exactly two zeros at k=2^(m-2)+b*+2.
import itertools,sys
def bstar(m):
    t=2**m+3*((2**m-1)//3)+1; b=0
    while 3**(b+1)<t: b+=1
    return b
def endpoint(m,k,zeros):
    ones=[n for n in range(k) if n not in zeros]; b=len(ones); M=k+m; mod=1<<M
    # u = -sum 3^-j 2^{n_j}  (j=1..b, ones in increasing order)
    inv3=pow(3,-1,mod); s=0; p=1
    for n in ones:
        p=p*inv3%mod; s=(s+p*(1<<n))%mod
    u=(-s)%mod
    return (-(pow(3,b,1<<m))*(u>>k))%(1<<m)
for m in range(int(sys.argv[2]) if len(sys.argv)>2 else 5,int(sys.argv[1])+1):
    bs=bstar(m); k=2**(m-2)+bs+2; bp=bs+2**(m-2)
    V={v%(1<<m) for v in range(1,3**bs) if v%3}
    missing=set(range(1<<m))-V
    img=set(); coll=0
    for z in itertools.combinations(range(k),2):
        e=endpoint(m,k,set(z)); 
        if e in img: coll+=1
        img.add(e)
    unc=missing-img
    print(f"m={m} b*={bs} k={k} b'={bp}: |V mod 2^m|={len(V)}, missing {len(missing)}, two-zero image {len(img)} (pairs {k*(k-1)//2}, repeats {coll}), image covers {len(missing&img)} of missing, uncovered {len(unc)}, image outside missing {len(img-missing)}",flush=True)
