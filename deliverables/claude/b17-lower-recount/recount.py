"""B17 lower side: direct bitmap recount (no closed form used for the count).
For m, M=2^m, d=2^(m-2), c=min{j:3^j>=2M}, b=c-1, P=3^b.
Missed(m) = #{residues mod M not of the form v mod M with 0<=v<P, 3 does not divide v}
(the V_b set of T32/CountClosed). Compare with closed forms and with d+b+1."""
import numpy as np
def c_of(M):
    j=0
    while 3**j<2*M: j+=1
    return j
for m in (7,10,16,20,22,23,24,25):
    M=1<<m; d=1<<(m-2); c=c_of(M); b=c-1; P=3**b
    hit=np.zeros(M,dtype=bool)
    v=np.arange(P,dtype=np.int64); v=v[v%3!=0]
    hit[v%M]=True
    missed=int(M-hit.sum())
    if P<=M: closed=M-2*P//3 if P%3==0 else None
    else: closed=(M-1)//3+M//3+1-P//3
    print(f"m={m} d={d} c={c} b={b} P<=M:{P<=M} missed={missed} closed={closed} d+b+1={d+b+1} missed>d+b+1:{missed>d+b+1} d+c+1={d+c+1}")
