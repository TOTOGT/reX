# Search 3^n + 3n + 5 = 5*2^(m-2), m even, m>=7, n = c-1 (so 2^m < 3^n < 2^(m+1)... actually M<P<2M is required: check below).
# For each even m up to MMAX the candidates n are the integers near log_3(5*2^(m-2)); test mod three 61-bit primes, exact check on any hit.
import math,sys
MMAX=int(sys.argv[1])
ps=[(1<<61)-1, 2305843009213693921, 4611686018427387847]
ps=[p for p in ps]  # moduli need not be prime; equality mod each is only a filter
L3=math.log(3); L2=math.log(2); L5=math.log(5)
hits=[]
for m in range(8,MMAX+1,2):
    k=m-2
    n0=int((k*L2+L5)/L3)
    for n in (n0-1,n0,n0+1):
        if n<1: continue
        if all((pow(3,n,p)+3*n+5-5*pow(2,k,p))%p==0 for p in ps):
            ok=(3**n+3*n+5==5*2**k) if m<2000000 else None
            hits.append((m,n,ok))
print(f"even m in [8,{MMAX}]: modular candidates (m,n,exact_check) = {hits}")
