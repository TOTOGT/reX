# top residues of pi_a (float64 power iteration, same chain as peak_extend.py), a=2..13
import numpy as np
for a in range(2,14):
    M=3**a; third=M//3
    z=np.arange(M,dtype=np.int64); i1=((2*z)%M).astype(np.int32); m3=(2*z)%3==1
    y0=np.zeros(M,dtype=np.int32); y0[m3]=(((2*z[m3]-1)//3)%third).astype(np.int32)
    pi=np.where(np.arange(M)%3!=0,1.0,0.0); pi/=pi.sum()
    for _ in range(400):
        s=pi[y0]+pi[(y0+third)%M]+pi[(y0+2*third)%M]
        new=0.5*pi[i1]+0.5*np.where(m3,s,0.0)
        r=np.abs(new-pi).max()*M; pi=new
        if r<1e-13: break
    idx=np.argsort(-pi)[:5]
    print(f"a={a} top5 residues (as z-M): {[int(i)-M for i in idx]}  ratios to max: {[round(float(pi[i]/pi[idx[0]]),6) for i in idx]}")
