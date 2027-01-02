from phat import registry,slu,expr
import csv
r=registry.Registry();r.add_context('demo')
r.add_symbol(registry.Symbol('dial','demo','fun1','dial','dial'))
def read(x,y):
    tree=r.resolve(expr.parse(f'dial({x}) = {y}','math'),['demo'])
    speech=slu.render(tree,r)
    back=slu.parse(speech,r,['demo'])
    assert tree==back and back.l.f.key=='demo.dial'
    return back.l.arg.v,back.r.v
def rule(t,x):return x+(2 if x<t else 5)
def learn(samples,probe,budget):
    candidates=[t for t in range(3,9) if all(rule(t,x)==y for x,y in samples)]
    trace=[]
    while len(candidates)>1 and len(trace)<budget:
        x=candidates[(len(candidates)-1)//2]
        y=probe(x);trace.append(x)
        candidates=[t for t in candidates if rule(t,x)==y]
    return candidates,trace
def evaluate():
    good={}
    with open('bench.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow(['mode','actual','candidateCount','probeInputs','prediction','correct'])
        for mode,budget in [('sparse',0),('probe2',2),('probe3',3),('bracket',0),('stale',0)]:
            good[mode]=[]
            for t in range(3,9):
                old=t if mode!='stale' else 3+(t-2)%6
                xs=[0,10]+([old-1,old] if mode in ('bracket','stale') else [])
                obs=[read(x,rule(old,x)) for x in xs]
                cs,trace=learn(obs,lambda x:read(x,rule(t,x))[1],budget)
                pred=cs[0] if len(cs)==1 else None
                tests=set(range(13))-set(xs)-set(trace)
                # Validate separately over the complete domain, including stale observations
                ok=pred is not None and all(rule(pred,x)==rule(t,x) for x in range(13))
                assert len(tests)>=7 and (not ok or all(rule(pred,x)==rule(t,x) for x in tests))
                good[mode].append(ok)
                w.writerow([mode,t,len(cs),str(trace),pred,ok])
    assert [sum(a) for a in good.values()]==[0,2,6,6,0]
    return good
if __name__=='__main__':evaluate()
