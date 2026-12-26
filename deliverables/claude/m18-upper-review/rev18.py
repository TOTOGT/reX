import sys,random,time
src=open('/home/claude/rex/deliverables/chatgpt/20261223T212753Z-chatgpt-m18-interval-certificate/m18_sparse_zero.py').read()
src=src.replace("return not need\n","return not need,found\n",1)
ns={'__name__':'x'}; exec(compile(src,'m18','exec'),ns)
k=ns['k'];M=ns['M']
A,K=ns['table']()
B=int(sys.argv[1]); z=k-B
p3=[3**i for i in range(z+1)]
ns['p3']=p3
ns['high1']=ns['build_high'](A,K-1,z,ns['g1']);ns['high2']=ns['build_high'](A,K-1,z,ns['g2'])
t0=time.time()
ok,found=ns['search'](B,set(range(M)),A,K,p3)
print('search ok',ok,len(found),round(time.time()-t0))
# independent direct simulation: x -> (3x+1)/2 if odd else x/2, k steps; zeros = even-step positions
# witness: r, zeros zs: recompute r from sparse-zero identity via ns exact? Instead recover r by solving: choose r with bits determined by zs.
# Build r bit-by-bit: step j must be even iff j in zs (x_j parity). Parity of x_j depends on r mod 2^(j+1) lift.
def build_r(zs):
    zset=set(zs); r=0
    # carry the affine map: x_j = (3^{o_j} * r + c_j) / 2^j ; need parity pattern. Do bitwise lift.
    # state: x = (a*r_high_part ...) simple approach: pick bits one at a time by testing simulation prefix on r mod 2^(j+1)
    cur=0
    for j in range(k):
        # simulate j+1 steps from cur (mod 2^(j+1) determines parity of first j+1 steps); try bit j=0 or 1
        for bit in (0,1):
            cand=cur|(bit<<j)
            x=cand; ok=True
            for i in range(j+1):
                odd=x&1
                if (not odd)!=(i in zset): ok=False;break
                x=(3*x+1)//2 if odd else x//2
            if ok: cur=cand;break
        else: return None
    return cur
import random
rng=random.Random(7)
items=sorted(found.items()); sample=rng.sample(items,min(int(sys.argv[2]),len(items)))
bad=0
for t,zs in sample:
    # fast prefix-lift is O(k^2); instead use Q-based r from ns? just do simple check via exact()
    pass
print('witnesses available',len(items))
import pickle; pickle.dump(sample,open(f'/tmp/claude-0/-home-claude-rex/a455071d-0d16-5eec-9100-06b8da1c969a/scratchpad/s{B}.pkl','wb'))
