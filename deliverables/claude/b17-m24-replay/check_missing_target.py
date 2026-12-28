# Independent check (ZeroSum endpoint identity, not the C++ interval code) of the witnesses found for the residue
# t=15548004 of exceptional class b=4194314 at m=24, k=d+c+1=4194321.
import sys; sys.argv=[sys.argv[0],'/nonexistent']
src=open('m24_independent_check.py').read().split("random.seed(1)")[0]
exec(src)
W=[(15548004,[297913,698115,2120192,2349317,2859047,2992492,3300583]),
   (15548004,[1214968,1479126,1482774,1683453,1740130,1812649,2525197])]
for t,zs in W:
    assert len(zs)==7 and len(set(zs))==7 and all(0<=i<k for i in zs)
    print("witness",zs,"endpoint residue equals target:",check(t,zs))
