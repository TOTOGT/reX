import sys
sys.path.insert(0,'/home/claude/rex/deliverables/claude/a12-three-zero')
from three_zero import endpoint
# for fixed (z1,z2,k) collisions among z3 mod 2^m: record the smallest z3 distance of a colliding pair
for m in (4,5,6,7):
  M=1<<m; best=None
  for k in range(8,40):
    for z1 in range(k):
      for z2 in range(z1+1,k):
        seen={}
        for z3 in range(z2+1,k):
          x=endpoint(k,(z1,z2,z3))[0]%M
          if x in seen:
            d=z3-seen[x]
            if best is None or d<best[0]: best=(d,k,z1,z2,seen[x],z3)
          seen[x]=z3
  print(m,"min collision distance",best)
