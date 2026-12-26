# C16 (partial): second-largest eigenvalue modulus of the tower chain P_a on Z/3^a (dense, numpy), a=1..6
import numpy as np
for a in range(1,7):
    M=3**a; inv2=(M+1)//2
    P=np.zeros((M,M))
    for y in range(M):
        P[y,(y*inv2)%M]+=.5; P[y,((3*y+1)*inv2)%M]+=.5
    ev=np.linalg.eigvals(P); m=np.sort(np.abs(ev))[::-1]
    nz=m[m>1e-9]
    print(a,"n=%d"%M,"top moduli",["%.6f"%x for x in m[:4]],"num nonzero eig",len(nz))
