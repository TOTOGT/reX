# C15 (claude): c_a = 2^a * max pi_a for a=1..A by float64 power iteration on the chain
# y -> y/2 or (3y+1)/2 mod 3^a (prob 1/2 each), pull form:
#   pi'(z) = 1/2 pi(2z mod M) + 1/2 [2z = 1 mod 3] * sum_{j<3} pi(y0 + j M/3),  y0 = (2z-1)/3 mod M/3
# (3y+1 = 2z mod M  <=>  y = (2z-1)/3 mod M/3 when 3 | 2z-1.)
import numpy as np, sys, time
A = int(sys.argv[1]) if len(sys.argv) > 1 else 14
cs = []
for a in range(1, A+1):
    M = 3**a; t0 = time.time()
    z = np.arange(M, dtype=np.int64)
    i1 = ((2*z) % M).astype(np.int32)
    m3 = (2*z) % 3 == 1                      # 3 | 2z-1
    y0 = np.zeros(M, dtype=np.int32)
    y0[m3] = (((2*z[m3]-1)//3) % (M//3)).astype(np.int32)
    del z
    third = M//3
    pi = np.zeros(M); pi[(np.arange(M) % 3) != 0] = 1.0
    pi /= pi.sum()
    for it in range(400):
        new = 0.5*pi[i1]
        if a >= 1:
            s = pi[y0] + pi[(y0+third) % M] + pi[(y0+2*third) % M]
            new += 0.5*np.where(m3, s, 0.0)
        res = np.abs(new-pi).max()*M
        pi = new
        if res < 1e-13: break
    k = int(pi.argmax()); c = 2.0**a*pi[k]
    cs.append(c)
    print(f"a={a} it={it+1} resid*M={res:.2e} sum={pi.sum():.15f} argmax={k} (M-1={M-1}) c_a={c:.12f} 3^a*max={M*pi[k]:.9f} t={time.time()-t0:.0f}s", flush=True)
print("c =", [round(x, 12) for x in cs])
d = np.diff(cs)
print("incr =", [f"{x:.3e}" for x in d])
print("ratios =", [round(d[i+1]/d[i], 3) for i in range(len(d)-1)])
# consequence of the stated speed bound (private PeakSpeed.normalized_speed, C-c_n <= .27 r^(n+1), n>=8) with c_m <= C:
r = 1411/1500
for n in range(8, A):
    for m in range(n+1, A+1):
        lhs = cs[m-1]-cs[n-1]; rhs = 0.27*r**(n+1)
        assert lhs <= rhs, (n, m, lhs, rhs)
print("consequence c_m-c_n <= 0.27 r^(n+1) (8<=n<m<=A) holds for all pairs; tightest slack ratio lhs/rhs =",
      max((cs[m-1]-cs[n-1])/(0.27*r**(n+1)) for n in range(8,A) for m in range(n+1,A+1)))
