# Exact spectrum claim for P_a on Z/3^a: eigenvalues = {1} U {zeta/2 : zeta^(2*3^(a-j-1))=1, j=0..a-1}
import numpy as np
for a in range(1,8):
    M=3**a; inv2=(M+1)//2
    P=np.zeros((M,M))
    for y in range(M):
        P[y,(y*inv2)%M]+=.5; P[y,((3*y+1)*inv2)%M]+=.5
    ev=np.linalg.eigvals(P)
    pred=[1.0+0j]
    for j in range(a):
        n=2*3**(a-j-1)
        pred+=[np.exp(2j*np.pi*t/n)/2 for t in range(n)]
    assert len(pred)==M
    # match multisets greedily
    ev=list(ev); err=0
    for p in pred:
        i=min(range(len(ev)),key=lambda i:abs(ev[i]-p)); err=max(err,abs(ev[i]-p)); ev.pop(i)
    print(a,M,"max matching error %.2e"%err)
