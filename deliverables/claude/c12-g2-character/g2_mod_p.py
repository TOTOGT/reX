# C12 G2 for primes p != 3: single-scalar reduction, checked numerically.
# For p | C_a (p != 3) the chain I_1..I_a is computed mod p (D_(a') invertible mod p for a'<a).
# Claim (hand, see note.md): I_a mod p = c * psi(z), psi(2^i)=2^i, c = I_a(1) mod p, and
#   c * D_(a-1) = sum_{w mod 3^(a-1)} I_(a-1)(w) * psi(1+3w)^(-1)   (mod p).
# G2 fails at (a,p) iff c = 0 mod p.
import sys
def levels_mod_p(A,p):
    I={1:{1:1,2:2}}
    for a in range(2,A+1):
        P=3**a; Pm=3**(a-1); N=2*Pm; Dm=(pow(2,N//3,p)-1)%p; D=(pow(2,N,p)-1)%p; C=((pow(2,N,p)-1)*pow(Dm,-1,p)) % p if a<A else 0
        # at the top level a=A with p|C_a, Dm invertible but C = 0 mod p
        prev=I[a-1]
        iDm=pow(Dm,-1,p)
        # orbit sum for z0=1
        z=1; s=0; pw=pow(2,N-1,p); inv2=pow(2,-1,p)
        for i in range(N):
            if z%3==2: s=(s+pw*prev.get(((2*z-1)//3)%Pm,0))%p
            pw=pw*inv2%p; z=2*z%P
        cur={1:s*iDm%p}; z=1
        for i in range(N-1):
            sub=(C*prev.get(((2*z-1)//3)%Pm,0))%p if z%3==2 else 0
            nz=2*z%P; cur[nz]=(2*cur[z]-sub)%p; z=nz
        I[a]=cur
    return I
def c_formula(I,A,p):
    # psi(z)=2^ind(z) on (Z/3^A)^x ; build log table
    P=3**A; Pm=3**(A-1); N=2*Pm
    ind={}; z=1
    for i in range(N): ind[z]=i; z=2*z%P
    N_=N; Dm=(pow(2,N//3,p)-1)%p
    s=0; prev=I[A-1]
    # psi^(-1)(1+3w)=2^(-ind)
    inv2=pow(2,-1,p)
    for w in range(Pm):
        v=prev.get(w,0)
        if v: s=(s+v*pow(inv2,ind[1+3*w],p))%p
    return s*pow(Dm,-1,p)%p
def primes_for(a,limit_j):
    try:
        from gmpy2 import is_prime as isprime
    except Exception:
        from sympy import isprime
    N=2*3**(a-1); out=[]
    for j in range(1,limit_j):
        p=1+j*3**(a-1)
        if p%2==0 or p==3: continue
        if pow(2,N,p)==1 and pow(2,N//3,p)!=1 and isprime(p): out.append(p)
    return out
if __name__=="__main__":
    a=int(sys.argv[1]); lim=int(sys.argv[2]); maxp=int(sys.argv[3]) if len(sys.argv)>3 else 6
    ps=primes_for(a,lim)[:maxp]
    print("a=%d primes p|C_a found (p=1 mod 3^(a-1), j<%d): %s"%(a,lim,ps),flush=True)
    for p in ps:
        I=levels_mod_p(a,p)
        c=I[a][1]; z0=sum(1 for v in I[a].values() if v==0)
        # character check: I_a(2z)=2 I_a(z)
        ok=all(I[a][2*z%3**a]==2*I[a][z]%p for z in I[a])
        cf=c_formula(I,a,p) if a>=2 else None
        print("  p=%d c=I_a(1) mod p=%d  zeros among units=%d/%d  character-law=%s  formula c=%d match=%s"%(p,c,z0,len(I[a]),ok,cf,cf==c),flush=True)
