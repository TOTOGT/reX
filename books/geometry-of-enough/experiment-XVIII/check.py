from discovery import *
from itertools import product
# Independent scalar audit of all binary triples
for a,b,c in product([0,1],repeat=3):
    assert (a if a==b else c)==int(a+b+c>=2)
rows=list(csv.DictReader(open('audit.csv')))
assert len(rows)==50000
for row in rows:
    assert int(row['unanimousWrong'])<=int(row['wrong'])<=72
    if row['mode']=='alias':
        assert row['faultyInputs']==row['wrong']==row['unanimousWrong']
    if row['eligible']=='1' and row['wrong']=='0':assert row['final']=='1'
# Repeat the choice comparison on 100 fresh audit draws, same XVII eligibility mask.
mask=cohort('1')
assert sum(mask)==788
with open('paired.csv','w',newline='') as f:
    w=csv.writer(f);w.writerow(['seed','copy','shared','choice','offer'])
    for seed in range(1802,1902):
        r=np.random.default_rng(seed);shape=(1000,6,12,3)
        y=r.integers(3,9,(1000,12))
        err=r.random(shape)<.02;dep=r.random(shape[:-1])
        prefs=r.integers(0,3,shape);willing=r.random(shape)<.75;willing[...,0]=True
        data=(err,dep,prefs,willing)
        counts=[sum(mask&(trial(y,data,'independent',p)[0]==0)) for p in ['copy','shared','choice','offer']]
        w.writerow([seed,*counts])
