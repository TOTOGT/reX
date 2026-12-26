import sys; sys.path.insert(0,'.')
from g2_mod_p import *
a=15
for p in (3635056441,160198812234649):
    I=levels_mod_p(a,p); c=I[a][1]
    ok=all(I[a][2*z%3**a]==2*I[a][z]%p for z in I[a]); cf=c_formula(I,a,p)
    print(f"a={a} p={p} c={c} zeros={sum(1 for v in I[a].values() if v==0)}/{len(I[a])} charlaw={ok} formula_match={cf==c}",flush=True)
