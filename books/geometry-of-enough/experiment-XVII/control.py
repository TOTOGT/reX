from anticipation import old,dstar
old.schedule=dstar
for k in [2,3,4]:
 print(k,sum(old.history(seed,k,'dstar',1)[0]==6 for seed in range(1000)),flush=True)
