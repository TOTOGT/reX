import sys, math, collections
sys.path.insert(0,'/home/claude/rex/deliverables/claude/a12-three-zero')
M0=__import__('three_fast')
def mult(k,m):
    M=1<<m; b=k-3; N=1<<k; i3=pow(3,-b,N); p3=[3**i for i in range(k+2)]; p2=[1<<i for i in range(k+2)]
    R=[p3[L]-p2[L] for L in range(k+2)]; B=p3[b]; cnt=[0]*M
    for z1 in range(k):
      for z2 in range(z1+1,k):
        for z3 in range(z2+1,k):
          L1=z1;L2=z2-z1-1;L3=z3-z2-1;L4=k-1-z3;c=0;u=L4
          if L4>0:c+=p2[z3+1]*R[L4]
          if L3>0:c+=p3[u]*p2[z2+1]*R[L3]
          u+=L3
          if L2>0:c+=p3[u]*p2[z1+1]*R[L2]
          u+=L2
          if L1>0:c+=p3[u]*R[L1]
          r=(-c*i3)&(N-1); cnt[((B*r+c)>>k)&(M-1)]+=1
    return cnt
for m,k in ((8,16),(8,20),(8,30),(10,34),(10,50)):
    M=1<<m; cnt=mult(k,m); n=math.comb(k,3); lam=n/M
    h=collections.Counter(cnt); 
    var=sum((c-lam)**2 for c in cnt)/M
    print("m",m,"k",k,"pairs/M=%.2f"%lam,"mean var/lam=%.3f"%(var/lam),"empty frac obs=%.4f poisson=%.4f"%(h[0]/M,math.exp(-lam)))
