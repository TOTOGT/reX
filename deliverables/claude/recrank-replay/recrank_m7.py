import subprocess, sys, numpy as np
exec(open('recrank_check.py').read().split("random.seed")[0])
m = 7; Q = 128; Hm = H(m)   # dumpkeys prints (b mod 2^(m-2), t); a = 3^b mod Q (ord of 3 mod 128 is 32)
for k in [26, 33, 36, 37, 38]:
    out = subprocess.run(['/tmp/dk/dumpkeys', str(k), str(m)], capture_output=True, text=True).stdout.split()
    S = sorted({(pow(3, int(out[i]), Q), int(out[i+1])) for i in range(0, len(out), 2)})
    A = np.array(matrix(S, m), dtype=np.float32)
    f = int(np.linalg.matrix_rank(A.astype(np.float64))); r = rec(S, m)
    print("m=7 k=%d |keys|=%d rec=%d graphrank(float)=%d %s" % (k, len(S), r, f, "OK" if r == f else "MISMATCH"), flush=True)
