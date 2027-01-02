import pp_partial as P, numpy as np
for p in [0,0.1,0.25,0.5,0.75,1.0]:
    out=[]
    for target in (2,3):
        ok=sum(P.run(s,target,1,2,p)[0] for s in range(1000))
        out.append(ok)
    print(p,out)
