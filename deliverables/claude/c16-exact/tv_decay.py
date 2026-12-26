# Worst-start total variation d_t(a) = max_y TV(P^t(y,.), pi) for the tower chain on Z/3^a, a=1..8 (float64, dense).
import numpy as np
for a in range(1,9):
    M=3**a; inv2=(M+1)//2
    idx=np.arange(M); A=(idx*inv2)%M; B=((3*idx+1)*inv2)%M
    # pi via power iteration from uniform
    pi=np.ones(M)/M
    for _ in range(4000):
        q=np.zeros(M); np.add.at(q,A,pi/2); np.add.at(q,B,pi/2); pi=q
    R=np.eye(M)  # row y = law after t steps from y
    out=[]
    for t in range(1,41):
        Rn=np.zeros_like(R)
        # P^{t}(y,z)=sum_x P^{t-1}(y,x)P(x,z): push columns
        np.add.at(Rn.T,A,R.T/2); np.add.at(Rn.T,B,R.T/2)
        R=Rn
        d=0.5*np.abs(R-pi).sum(axis=1).max()
        out.append(d)
    print("a=%d"%a, "d_t t=1,5,10,15,20,30,40:", " ".join("%.3e"%out[t-1] for t in (1,5,10,15,20,30,40)), "| d_t*2^t t=10,20,30:", " ".join("%.3f"%(out[t-1]*2**t) for t in (10,20,30)))
