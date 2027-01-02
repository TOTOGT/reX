# Complement-level check: at depth n=d+c, key class beta=c-1 is attained by words with c-1 odd steps
# (endpoints in V={1<=v<P,3∤v}, P=3^(c-1)) and by the n words with exactly one even step (odd count n-1=d+c-1).
# Test: does Mis = residues mod M not hit by V get fully covered by the n one-zero endpoints E1?
import sys
def T(x): return (3*x+1)//2 if x&1 else x//2
def brute_endpoint(word_zero_pos, n):
    # find s<2^n with itinerary all-odd except even at step j, by bitwise lifting; return endpoint exactly
    j=word_zero_pos
    want=[1]*n; want[j]=0
    # c_i recurrence: 2^i x_i = 3^{o_i} s + c_i
    c=0;o=0
    for i in range(n):
        if want[i]: c=3*c+(1<<i); o+=1
    # need s with 3^o s + c == 0 mod 2^n
    s=(-c*pow(3,-o,1<<n))%(1<<n)
    x=(3**o*s+c)>>n
    assert (3**o*s+c)%(1<<n)==0
    return s,x
def check_itin(s,n,j):
    x=s
    for i in range(n):
        assert (x&1)==(0 if i==j else 1)
        x=T(x)
    return x
def run(m, verify=False):
    M=1<<m; d=M>>2
    c=1
    while 3**c<2*M: c+=1
    n=d+c; P=3**(c-1)
    hit=bytearray(M)
    for v in range(1,P):
        if v%3: hit[v%M]=1
    mis=[r for r in range(M) if not hit[r]]
    L=len(mis)
    E=set()
    # incremental: compute endpoints for all j (O(n) bigint ops each; fine for small m)
    o=n-1
    inv3o=pow(3,-o,1<<n)
    # c_n(j)=sum_{i!=j} 3^{#odd steps after i} 2^i = sum_{i<j} 3^{n-1-i-... } handle directly
    # S_all = sum_i 3^{n-1-i} 2^i ; term for i is 3^{(odd steps after i)}2^i; with zero at j: odd after i = (n-1-i) - [j>i]
    # c(j)= sum_{i<j} 3^{n-2-i}2^i + sum_{i>j} 3^{n-1-i}2^i
    pre=[0]*(n+1)   # pre[j]=sum_{i<j}3^{n-2-i}2^i
    for i in range(n): pre[i+1]=pre[i]+(3**(n-2-i)*(1<<i) if n-2-i>=0 else 0)
    suf=[0]*(n+2)   # suf[j]=sum_{i>=j}3^{n-1-i}2^i
    for i in range(n-1,-1,-1): suf[i]=suf[i+1]+3**(n-1-i)*(1<<i)
    mask=(1<<n)-1
    for j in range(n):
        cj=pre[j]+suf[j+1]
        s=(-cj*inv3o)&mask
        x=(3**o*s+cj)>>n
        if verify and n<=2000:
            assert check_itin(s,n,j)==x
        E.add(x%M)
    unc=[r for r in mis if r not in E]
    return dict(m=m,M=M,d=d,c=c,n=n,L=L,favourable=L>n,E1=len(E),uncovered=len(unc),unc_ex=unc[:6],mis_min=mis[:3],mis_max=mis[-3:])
if __name__=="__main__":
    lo,hi=int(sys.argv[1]),int(sys.argv[2])
    for m in range(lo,hi+1):
        print(run(m, verify=(m<=11)),flush=True)
