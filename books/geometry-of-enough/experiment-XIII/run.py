import numpy as np,csv
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_flow
D=np.array([17,17,16]*4)
E={'hub':[(0,i) for i in range(1,12)]+[(i,i+1) for i in range(1,8)],
'hex':[(k+i,k+(i+1)%6) for k in (0,6) for i in range(6)]+[(i,i+6) for i in range(6)],
'fed':[(k+i,k+(i+1)%3) for k in range(0,12,3) for i in range(3)]+[(0,3),(1,6),(2,9),(4,7),(5,10),(8,11)]}
M={'hub':[0]*12,'hex':[0,2,4,7,9,11]*2,'fed':[0,3,6,9]*3}
def network(name,flat,cap):
 A=np.zeros((14,14),int)
 for i,j in E[name]:A[i,j]=A[j,i]=cap
 assert (A>0).sum()==36
 B=A[:12,:12]/cap
 gap=np.linalg.eigvalsh(np.diag(B.sum(0))-B)[1]
 A[:12,13]=D
 m=np.ones(12,int) if flat else np.bincount(M[name],minlength=12)
 A[12,:12]=20*m
 def loss(b):return 200-maximum_flow(csr_matrix(b),12,13).flow_value
 assert loss(A)==0
 losses=[0]
 for i in range(12):
  b=A.copy();b[12,i]=0;losses.append(loss(b))
 for i in M[name] if not flat else range(12):
  b=A.copy();b[12,i]-=20;losses.append(loss(b))
 for i,j in E[name]:
  b=A.copy();b[i,j]=b[j,i]=0;losses.append(loss(b))
 return gap,len(m[m>0]),np.array(losses)
# one 30-day stress window/year. reserve 16 h for sleep, care, obligations.
with open('runs.csv','w') as f,open('net.csv','w') as n:
 w=csv.writer(f);v=csv.writer(n)
 w.writerow('name flat cap siteCost seed gen hours worstFree failedDays extraHours'.split())
 v.writerow('name flat cap gap sites meanSite worstSite meanModule meanLink'.split())
 for flat in (0,1):
  for cap in (40,80):
   for name in E:
    gap,k,L=network(name,flat,cap)
    v.writerow([name,flat,cap,gap,k,L[1:13].mean(),max(L[1:13]),L[13:25].mean(),L[25:].mean()])
    for seed in range(100):
     r=np.random.default_rng(seed)
     u=r.random((6,25))
     ix=np.select([u<.2,u<.5,u<.7],[r.integers(1,13,u.shape),r.integers(13,25,u.shape),r.integers(25,43,u.shape)],0)
     # individual maximum offered hours per day, protected 2 to 4 hours
     offers=r.uniform(4,6,(6,200))
     for c in (0,1,4):
      base=400+c*k
      need=base+5*L[ix]
      for g in range(6):
       short=need[g]>offers[g].sum()
       avg=8-(base+30/365*(need[g].mean()-base))/200
       worst=8-min(1,need[g].max()/offers[g].sum())*offers[g].max()
       w.writerow([name,flat,cap,c,seed,g+1,avg,worst,30*short.sum(),30*(need[g]-base).sum()])
