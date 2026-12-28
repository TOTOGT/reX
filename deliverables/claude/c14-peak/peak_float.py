# C14 (float, independent of tower_solver.py): stationary law of y->y/2, y->(3y+1)/2 on Z/3^a by power iteration.
# Chain step: pi'(z) = pi(2z)/2 + (1/2)[z=2 mod 3] pi_{B^-1}; computed by pushing mass forward directly.
import numpy as np
prev=None; cs=[]
for a in range(1,14):
    M=3**a; inv2=(M+1)//2
    y=np.arange(M,dtype=np.int64)
    A=(y*inv2)%M; B=((3*y+1)*inv2)%M
    pi=np.full(M,1.0/M)
    for it in range(4000):
        new=np.zeros(M)
        np.add.at(new,A,pi/2); np.add.at(new,B,pi/2)
        d=np.abs(new-pi).sum(); pi=new
        if d<1e-15: break
    c=2**a*pi.max(); am=int(pi.argmax())
    cs.append(c)
    print(a,it,"argmax==-1:",am==M-1,"c_a=%.12f"%c,"resid=%.1e"%d)
d=np.diff(cs)
print("increments",["%.3e"%x for x in d])
print("ratios",["%.3f"%x for x in d[1:]/d[:-1]])
