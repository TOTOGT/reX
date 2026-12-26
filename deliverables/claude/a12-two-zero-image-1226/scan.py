# For each k in a range, is the two-zero endpoint image mod 2^m all of Z/2^m? Lists k where not (non-persistence test).
import sys, collections
sys.argv=['x']; exec(open('image.py').read().split("for k in range(3,13)")[0])
for m,(lo,hi) in {5:(8,60),6:(14,90),7:(25,120),8:(50,110)}.items():
    M=2**m; bad=[]; full=[]
    for k in range(lo,hi):
        s=set()
        for z1 in range(k):
            for z2 in range(z1+1,k): s.add(endpoint(k,z1,z2)%M)
        (full if len(s)==M else bad).append((k,M-len(s)))
    print("m=%d k in [%d,%d): full at %d values; NOT full at k = %s"%(m,lo,hi,len(full),bad),flush=True)
