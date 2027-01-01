import csv,numpy as np
from collections import defaultdict
d=defaultdict(list)
for row in list(csv.reader(open('runs.csv')))[1:]:
 name,flat,cap,c,seed,g,h,lo,b,x=row
 assert float(lo)>=2 and float(h)<=6.001
 d[name,flat,cap,c].append([float(h),float(lo),float(b),float(x)])
assert len(d)==36
for key,rows in d.items():
 a=np.array(rows);assert len(a)==600
 ok=a[:,2].reshape(100,6).sum(1)==0
 if key[2]=='40' and (key[1]=='0' or key[3]=='1'):
  print(key,ok.sum(),a[ok.repeat(6),0].mean() if ok.any() else '-',a[:,1].min(),a[:,2].sum()/100)
