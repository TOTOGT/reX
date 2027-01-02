import numpy as np
for a in range(1,9):
    N=3**a; inv2=pow(2,-1,N)
    P=np.zeros((N,N))
    for x in range(N):
        P[x,(x*inv2)%N]+=.5; P[x,((3*x+1)*inv2)%N]+=.5
    A=np.vstack([P.T-np.eye(N),np.ones(N)]); b=np.zeros(N+1); b[-1]=1
    pi=np.linalg.lstsq(A,b,rcond=None)[0]
    s=np.sort(pi)[::-1]
    print(a,"argmax",int(np.argmax(pi)),"(N-1=%d)"%(N-1),"max %.6f"%s[0],"second/max %.4f"%(s[1]/s[0]))
