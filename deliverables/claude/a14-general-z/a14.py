# A14: exact weighted/translated pair map for general z. Own code, python ints.
import itertools, random, collections, sys
def zsum_set(k, Z):
    Zs=set(Z); s=0; odd_after=0
    for i in range(k-1,-1,-1):
        if i in Zs: s+=2**i*3**odd_after
        else: odd_after+=1
    return s
def formula(k, F, p, q):
    # A(F;p,q) + 2^p 3^(k-2-p-phi(p)) + 2^q 3^(k-1-q-phi(q)), phi(x)=#F in (x,k)
    Fs=sorted(F); phi=lambda x: sum(1 for f in Fs if f>x)
    A=sum(2**f*3**(k-1-f-phi(f)-(f<p)-(f<q)) for f in Fs)
    return A+2**p*3**(k-2-p-phi(p))+2**q*3**(k-1-q-phi(q))
def endpoint_direct(k,Z):
    Zs=set(Z); b=k-len(Zs)
    off=0; c=0
    for i in range(k-1,-1,-1):
        if i not in Zs: off+=2**i*3**c; c+=1
    r=(-off*pow(3,-b,2**k))%2**k
    x=r
    for i in range(k):
        assert (x&1)==(0 if i in Zs else 1)
        x=(3*x+1)//2 if x&1 else x//2
    assert 2**k*(x+1)==3**b*(r+1)+zsum_set(k,Z)
    return x
def endpoint_formula(k,Z):
    b=k-len(Z); M=3**b
    y=(zsum_set(k,Z)*pow(2,-k,M))%M
    return (y-1)%M  # y=0 means y=M (endpoint M-1), same residue
# 1. identity checks
n=0
for k in range(4,13):
    for z in range(2,6):
        if z>=k: continue
        for Z in itertools.combinations(range(k),z):
            assert endpoint_direct(k,Z)==endpoint_formula(k,Z),(k,Z)
            for q_i in range(z):
              for p_i in range(q_i):
                p,q=Z[p_i],Z[q_i]; F=[x for x in Z if x not in (p,q)]
                assert formula(k,F,p,q)==zsum_set(k,Z),(k,Z,p,q); n+=1
print("identity checks passed:",n,"(F,p,q) triples, k=4..12, z=2..5; endpoint formula vs direct iteration on every zero set")
# 2. transfer test
def kstar(m):
    M=2**m; d=M//4; c=0
    while 3**c<2*M: c+=1
    return d+c+1
def image(k,F,M,prange=None):
    z=len(F)+2; b=k-z; MM=3**b; inv=pow(2,-k,MM)
    out=set(); Fs=set(F)
    pos=[i for i in range(k) if i not in Fs]
    for a in range(len(pos)):
        for c in range(a+1,len(pos)):
            Zs=sorted(F+[pos[a],pos[c]])
            e=(zsum_set(k,Zs)*inv-1)%MM
            out.add(e%M)
    return out
res=[]
for m in (5,6,7):
    M=2**m; k0=kstar(m)
    for k in (k0-1,k0,k0+4):
        base=len(image(k,[],M))
        covs=[]
        for f in range(k):
            covs.append(len(image(k,[f],M)))
        print("m=%d k=%d%s: z=2 image %d/%d ; z=3 image over all single fixed zero f: min %d max %d, #f with cover<M: %d of %d (f where z=3 image<z=2 image: %d)"%(m,k,"=k*" if k==k0 else "",base,M,min(covs),max(covs),sum(c<M for c in covs),k,sum(c<base for c in covs)),flush=True)
