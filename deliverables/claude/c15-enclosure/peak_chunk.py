# c_a for a single large level a (default 17) with chunked index arithmetic (memory ~2.2 GB at a=17).
# Same chain/pull form as peak_extend.py. Prints residual every 10 iterations.
import numpy as np, sys, time
a=int(sys.argv[1]) if len(sys.argv)>1 else 17
M=3**a; third=M//3; CH=1<<23
pi=np.zeros(M); pi[np.arange(M)%3!=0]=1.0; pi/=pi.sum()
new=np.empty(M); t0=time.time()
for it in range(1,400):
    for s0 in range(0,M,CH):
        z=np.arange(s0,min(M,s0+CH),dtype=np.int64)
        v=0.5*pi[(2*z)%M]
        m3=(2*z)%3==1
        y0=np.where(m3,((2*z-1)//3)%third,0)
        v+=0.5*np.where(m3,pi[y0]+pi[y0+third]+pi[y0+2*third],0.0)
        new[s0:s0+len(z)]=v
    res=np.abs(new-pi).max()*M
    pi,new=new,pi
    if it%10==0 or res<5e-13: print(f"it={it} resid*M={res:.2e} t={time.time()-t0:.0f}s",flush=True)
    if res<5e-13: break
k=int(pi.argmax())
print(f"a={a} sum={pi.sum():.15f} argmax={k} (M-1={M-1}) c_a={2.0**a*pi[k]:.12f} 3^a*max={M*pi[k]:.9f} it={it}")
