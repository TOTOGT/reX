"""XVIII. Paired audit overlay on XVII. Run from this directory."""
import csv,sys
from pathlib import Path
import numpy as np
root=Path(__file__).resolve().parent.parent
def src(a):return next(p for p in [root/('experiment-'+a),root/a] if p.is_dir())
sys.path.insert(0,str(src('XV')))
from recover import read,rule,learn
def decode(t):
    # Three existing records. No live rig calls. Two readings per record.
    a=[read(x,rule(t,x)) for x in (t-1,t)]
    first=learn(a,None,0)[0]
    b=[read(x,rule(t,x)) for x in (t-1,t)]
    second=next(x for x,y in b if y-x==5)
    # Complementary scale records the switch on a reversed 0..11 scale.
    z=11-t
    c=[read(x,rule(z,x)) for x in (z-1,z)]
    third=11-learn(c,None,0)[0][0]
    assert first==[t] and second==third==t
    return first[0],second,third
LOOK=np.array([decode(t) for t in range(3,9)])
def cohort(q):
    with (src('XVII')/'strict.csv').open() as handle:
        data=[x for x in csv.DictReader(handle) if x['target']=='3' and x['archive']=='2' and x['common']=='0' and x['q']==q]
    assert [int(x['seed']) for x in data]==list(range(1000))
    return np.array([int(x['continuous']) for x in data],bool)
def routes(prefs,willing,policy):
    # Always permit a standard archival review. Repeat it if alternatives are declined.
    out=np.zeros_like(prefs)
    if policy=='copy':return out
    if policy=='all':return np.broadcast_to(np.arange(3),prefs.shape)
    if policy=='shared':
        prefs=np.broadcast_to(prefs[:,:,:1,:],prefs.shape)
    if policy in ('choice','shared'):
        return np.where(np.take_along_axis(willing,prefs,axis=3),prefs,0)
    # Offer one review per acceptable source, then standard repeats
    out[...,1]=willing[...,1]
    out[...,2]=2*willing[...,2]
    return out
def trial(y,randoms,mode,policy):
    err,common,prefs,willing=randoms
    picks=routes(prefs,willing,policy)
    prior=y.copy();bad=np.zeros(len(y),int);unanimous=bad.copy();repair=bad.copy();inherited=bad.copy()
    for t in range(6):
        # Two competing settings per task. Transcription can flip the inherited label.
        a=np.where(err[:,t,:,0],11-prior,prior)
        b=np.where(err[:,t,:,1],11-y,y)
        c=np.where(err[:,t,:,2],11-y,y)
        if mode=='alias':b=c=a
        if mode=='partial':b=np.where(common[:,t],a,b);c=np.where(common[:,t],a,c)
        if mode=='wave':
            fail=common[:,t,:1]
            a=np.where(fail,11-y,a);b=np.where(fail,11-y,b);c=np.where(fail,11-y,c)
        pool=np.stack([LOOK[a-3,0],LOOK[b-3,1],LOOK[c-3,2]],axis=-1)
        x,z,w=np.moveaxis(np.take_along_axis(pool,picks[:,t],axis=-1),-1,0)
        vote=np.where(x==z,x,w)
        assert np.all((x==z)|(x==w)|(z==w))
        bad+=(vote!=y).sum(1)
        unanimous+=((vote!=y)&(x==z)&(x==w)).sum(1)
        inherited+=(a!=y).sum(1);repair+=((a!=y)&(vote==y)).sum(1)
        prior=vote
    return bad,unanimous,inherited,repair,(prior==y).all(1)
def main():
    r=np.random.default_rng(1801);shape=(1000,6,12,3)
    y=r.integers(3,9,(1000,12));noise=r.random(shape);dep=r.random(shape[:-1])
    prefs=r.integers(0,3,shape);willing=r.random(shape)<.75;willing[...,0]=True
    with open('results.csv','w',newline='') as f,open('audit.csv','w',newline='') as g:
        w=csv.writer(f);v=csv.writer(g)
        w.writerow('completion mode policy eligible continuous final wrong unanimousWrong faultyInputs corrected'.split())
        v.writerow('completion mode policy seed eligible wrong unanimousWrong faultyInputs corrected final'.split())
        for q in ['1','0.95']:
            mask=cohort(q)
            for mode in ['independent','partial','alias','wave','weak']:
                randoms=(noise<([.02,.15,.15] if mode=='weak' else .02),dep<(.02 if mode=='wave' else .5),prefs,willing)
                for policy in ['copy','shared','choice','offer','all']:
                    b,u,i,c,e=trial(y,randoms,mode,policy)
                    assert np.all(c<=i) and np.all(u<=b)
                    w.writerow([q,mode,policy,mask.sum(),sum(mask&(b==0)),sum(mask&e),*[x[mask].sum() for x in (b,u,i,c)]])
                    for j in range(1000):v.writerow([q,mode,policy,j,int(mask[j]),b[j],u[j],i[j],c[j],int(e[j])])
if __name__=='__main__':main()
