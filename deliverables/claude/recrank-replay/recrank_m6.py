import random, numpy as np
exec(open('recrank_check.py').read().split("random.seed")[0])
random.seed(6)
m=6; Q=64; allk=[(a,t) for a in H(m) for t in range(Q)]
bad=0; n=0
for d in [0.1,0.3,0.5,0.7,0.9,0.97,1.0]*3:
    S=[k for k in allk if random.random()<d]
    M=np.array(matrix(S,m),dtype=float); f=np.linalg.matrix_rank(M); r=rec(S,m); n+=1
    if f!=r: bad+=1; print("MISMATCH",d,len(S),r,f)
print("m=6 float-rank tests: %d sets, mismatches %d; full set rec=%d formula=%d"%(n,bad,rec(allk,m),(4**6+20)//6))
