# B15: first-passage time sigma(x) = min{j>=1 : T^j(x) < x} for shortcut map T, 2<=x<2^N (chunked, vectorized, int64).
# Records of sigma and of sigma/log2(x); fixed-L counterexample: smallest x with sigma(x) > L for L=1,2,4,...; also the deterministic
# bound check sigma(x) <= 2.2*? is NOT assumed. Uses exact integer iteration.
import numpy as np, math, sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 24
CH=1<<20
rec_sig=[];best=0; best_ratio=0; rec_ratio=[]
first_exceed={}
for lo in range(2,1<<N,CH):
    hi=min(lo+CH,1<<N)
    x0=np.arange(lo,hi,dtype=np.int64); x=x0.copy(); sig=np.zeros(len(x0),dtype=np.int64)
    active=np.ones(len(x0),dtype=bool); j=0
    while active.any():
        j+=1
        xa=x[active]
        xa=np.where(xa&1,(3*xa+1)>>1,xa>>1)
        x[active]=xa
        done=np.zeros(len(x0),dtype=bool); done[active]=xa<x0[active]
        sig[done]=j; active&=~done
        if j>5000: raise RuntimeError("long")
    # records
    for L in (1,2,4,8,16,32,64,128,256,512):
        if L not in first_exceed:
            w=np.nonzero(sig>L)[0]
            if len(w): first_exceed[L]=int(x0[w[0]])
    i=int(np.argmax(sig))
    if sig[i]>best:
        best=int(sig[i]); rec_sig.append((int(x0[i]),best))
    r=sig/np.log2(x0.astype(float)); i=int(np.argmax(r))
    if r[i]>best_ratio: best_ratio=float(r[i]); rec_ratio.append((int(x0[i]),int(sig[i]),best_ratio))
print("N=%d: smallest x with sigma(x)>L:"%N,first_exceed)
print("running records of sigma (x,sigma):",rec_sig[-8:])
print("max sigma/log2(x): x=%d sigma=%d ratio=%.4f"%rec_ratio[-1])
