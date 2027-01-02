import numpy as np,csv
from scipy.optimize import linear_sum_assignment
from recover import evaluate
# lexicographic tier counts then smaller skill indices within tiers
def match(ok,cap):
    slots=np.arange(36)%12
    legal=ok[slots]&(np.arange(36)//12<cap[slots])[:,None]
    weights=np.repeat([10000,100,1],12)*2**36+2**np.arange(35,-1,-1)
    a,b=linear_sum_assignment(legal*weights[:,None],maximize=True)
    used=legal[a,b];skills=slots[a[used]]
    count=np.bincount(skills,minlength=12)
    assert np.all(count<=cap) and len(set(b[used]))==sum(count)
    return count
def run():
    bench=evaluate()
    with open('histories.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow('seed completion policy complete final recoveries attempts hours'.split())
        for seed in range(1000):
            r=np.random.default_rng(seed)
            interest=r.random((6,12,100))<.06;teach=r.random((6,12,3))<.85
            finish=r.random((6,12,3));types=r.integers(0,6,12)
            for q in [1,.95,.9,.8]:
                for mode in ['none','probe2','probe3']:
                    h=np.full(12,3);passed=True;regained=attempts=hours=0
                    eligible=np.array(bench[mode])[types] if mode!='none' else np.zeros(12,bool)
                    for t in range(6):
                        absent=h==0
                        teachers=(teach[t]&(np.arange(3)<h[:,None])).sum(1)
                        # Only a genuinely absent skill can use the rig. Never replace a declining teacher in this test.
                        cap=np.where(absent,int(mode!="none"),np.minimum(3,2*teachers))
                        seats=match(interest[t],cap)
                        attempts+=sum(seats[absent])
                        # training plus reserved support budget, including failed probes
                        hours+=900*sum(seats)
                        assert sum(seats)<=36
                        h=((finish[t]<q)&(np.arange(3)<seats[:,None])).sum(1)
                        h[absent&~eligible]=0;regained+=sum(absent&(h>0));passed=passed and min(h)>0
                    w.writerow([seed,q,mode,int(passed),int(min(h)>0),regained,attempts,hours])
    with open('summary.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow('completion policy uninterrupted final restoredEvents attempts meanHours'.split())
        rows=list(csv.reader(open('histories.csv')))[1:]
        for q in ['1','0.95','0.9','0.8']:
            base=None
            for mode in ['none','probe2','probe3']:
                a=np.array([x[3:] for x in rows if x[1:3]==[q,mode]],int)
                if base is None:base=a[:,0]
                assert len(a)==1000 and np.array_equal(a[:,0],base) and max(a[:,4])<=194400
                assert np.all(a[:,0]<=a[:,1]) and np.all(a[:,2]<=a[:,3])
                w.writerow([q,mode,*a[:,:4].sum(0),a[:,4].mean()])
if __name__=='__main__':run()
