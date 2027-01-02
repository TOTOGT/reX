import sys; sys.path.insert(0,'../c12-denominator-lemmas'); sys.path.insert(0,'.')
import c12, g2_mod_p as g
I=c12.levels(8)
bad=0;n=0
for a in range(2,9):
    for p in g.primes_for(a,300000)[:5]:
        Ip=g.levels_mod_p(a,p)
        ok=all(Ip[a][z]==I[a][z]%p for z in I[a]) and all(Ip[b][z]==I[b][z]%p for b in range(1,a) for z in I[b])
        n+=1; bad+= (not ok); print(a,p,ok,flush=True)
print("pairs",n,"mismatches",bad)
