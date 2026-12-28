# Counting criterion for "Full fails at k=d+c": class b=c-1 has odd counts b (endpoints inside V_b) and d+b (one zero: at most k endpoints).
# If #residues mod M missed by V_b exceeds k=d+c then Full(d+c,m) fails, hence k*(m) >= d+c+1.
def folded_count(M,b):
    # residues r in [0,M) whose least positive 3-coprime representative is < 3^b
    lim=3**b
    # r not multiple of 3: rep r (needs r<lim); r multiple of 3 (incl 0): rep r+M (needs r+M<lim)
    cnt=0
    # count r in [0,min(M,lim)) with 3∤r
    n=min(M,lim); cnt+= n-((n-1)//3+1 if n>0 else 0)
    # count r in [0,M), 3|r, r+M<lim -> r<lim-M
    n2=min(M,max(0,lim-M)); cnt+= (n2-1)//3+1 if n2>0 else 0
    return cnt
def direct(M,b):
    lim=3**b; s=set()
    for v in range(1,lim):
        if v%3: s.add(v%M)
    return len(s)
bad=[]; rows=[]
for m in range(4,400):
    M=2**m; d=2**(m-2); c=1
    while 3**c<2*M: c+=1
    b=c-1; k=d+c
    fc=folded_count(M,b)
    if m<=14: assert fc==direct(M,b),(m,fc,direct(M,b))
    miss=M-fc
    rows.append((m,c,miss,k,miss>k))
    if not miss>k: bad.append(m)
for r in rows[:14]: print("m=%d c=%d missing=%d  k=d+c=%d  missing>k: %s"%r)
print("m=4..399: missing > d+c holds for all m:",not bad,"; exceptions:",bad)
