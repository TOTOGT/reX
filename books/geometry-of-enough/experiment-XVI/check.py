from deadlines import schedule
from itertools import permutations
import csv,numpy as np
r=np.random.default_rng(17)
for _ in range(300):
    ok=r.random((3,5))<.5
    d=r.integers(152,306,5)
    times=r.choice([20,30],3)
    limits=r.integers(220,366,3)
    def works(order,people):
        t=0
        for j,i in zip(order,people):
            t+=times[j]
            if not ok[j,i] or t+d[i]>limits[j]:return False
        return True
    brute=any(works(order,p) for order in permutations(range(3)) for p in permutations(range(5),3))
    assert brute==(schedule(range(3),ok,d,times,limits,'search') is not None)
rows=list(csv.DictReader(open('histories.csv')))
assert len(rows)==20000
for k in range(5):
    def select(m):
        return [a for a in rows if a['hits']==str(k) and a['policy']==m and a['q']=='1' and not a['cap'] and a['delay']=='1']
    a,b=select('edf'),select('search')
    assert len(a)==len(b)==1000
    assert all(int(x['periods'])<=int(y['periods']) for x,y in zip(a,b))
    print(k,sum(x['reason']=='pass' for x in b),sum(x['reason']=='pass' and int(x['slack'])<7 for x in b))
