def bstar(m):
    t=2**m+3*((2**m-1)//3)+1; b=0
    while 3**(b+1)<t: b+=1
    return b
def end(m,k,z1,z2):
    D=3**(k-2)-2**k+2**z1*3**(k-2-z1)+2**z2*3**(k-1-z2); K=1<<k
    r=(-D*pow(3,-(k-2),K))%K; return ((3**(k-2)*r+D)>>k)%(1<<m)
for m in range(5,10):
    bs=bstar(m);k=2**(m-2)+bs+2;V={v%(1<<m) for v in range(1,3**bs) if v%3};miss=set(range(1<<m))-V
    def cov(pairs):
        img={end(m,k,a,b) for a,b in pairs}; return len(img),len(miss&img)
    res={
     "all pairs":cov((a,b) for a in range(k) for b in range(a+1,k)),
     "z2=k-1":cov((a,k-1) for a in range(k-1)),
     "z1=0":cov((0,b) for b in range(1,k)),
     "adjacent z2=z1+1":cov((a,a+1) for a in range(k-1)),
     "z1 in {0,1,2}":cov((a,b) for a in range(3) for b in range(a+1,k)),
    }
    print(f"m={m} k={k} |miss|={len(miss)}: "+"; ".join(f"{n}: image {i}, covers {c}/{len(miss)}" for n,(i,c) in res.items()),flush=True)
