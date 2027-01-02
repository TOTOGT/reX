# Algebraic vs geometric multiplicity of eigenvalue 1/2 of P_a (a=1..5), numerical rank (SVD tol 1e-9). Predicted algebraic multiplicity = a.
import numpy as np
for a in range(1,6):
    M=3**a; inv2=(M+1)//2
    P=np.zeros((M,M))
    for y in range(M):
        P[y,(y*inv2)%M]+=.5; P[y,((3*y+1)*inv2)%M]+=.5
    for lam in (0.5,-0.5):
        s=np.linalg.svd(P-lam*np.eye(M),compute_uv=False)
        geo=int((s<1e-9).sum())
        # algebraic: nullity of (P-lam)^k stabilises
        Q=P-lam*np.eye(M); nul=[]; Qk=np.eye(M)
        for k in range(1,a+2):
            Qk=Qk@Q; nul.append(int((np.linalg.svd(Qk,compute_uv=False)<1e-7).sum()))
        print("a=%d lam=%+.1f geometric=%d nullity((P-lam)^k),k=1..%d: %s"%(a,lam,geo,a+1,nul))
