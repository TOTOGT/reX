# Stationary law pi_a of y -> y/2, (3y+1)/2 on Z/3^a by the stable orbit series pi_a(z) = sum_{j>=0} 2^-j r_a(2^j z),
# r_a(z) = (1/2)[z=2 mod 3] pi_{a-1}(((2z-1)/3) mod 3^(a-1)), truncated at J terms (error <= 2^-J * max pi). float64, all terms >= 0.
import numpy as np, sys, time
J=int(sys.argv[2]) if len(sys.argv)>2 else 64
A=int(sys.argv[1])
prev=np.array([0.0,1/3,2/3])   # pi_1
res=[(1,2*prev[2])]
for a in range(2,A+1):
    t0=time.time()
    P=3**a; Pm=3**(a-1)
    z=np.arange(P,dtype=np.int64)
    cur=np.zeros(P)
    zj=z.copy(); w2=1.0
    for j in range(J):
        hit=(zj%3==2)
        idx=((2*zj-1)//3)%Pm
        cur+=w2*0.5*np.where(hit,prev[idx],0.0)
        zj=(2*zj)%P; w2*=0.5
    cur[z%3==0]=0.0
    s=cur.sum()
    # projection check: cur summed over lifts equals prev
    proj=cur.reshape(3,Pm).sum(axis=0)   # y' = y + k*Pm
    err=np.abs(proj-prev).max()
    res.append((a,2**a*cur[P-1]))
    print("a=%d sum=%.15f proj_err=%.2e max at %d (=-1: %s) c_a=2^a*pi(-1)=%.8f (%.1fs)"%(a,s,err,cur.argmax(),cur.argmax()==P-1,2**a*cur[P-1],time.time()-t0),flush=True)
    prev=cur
