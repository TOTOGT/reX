import subprocess
def Pp(S, m):
    h = (1 << m) // 2; Sset = set(S)
    return {(a % h, t % h) for (a, t) in S if t < h and (a, t + h) in Sset}
def H(m):
    Q=1<<m; s=set(); x=1
    while x not in s: s.add(x); x=3*x%Q
    return s
for m, ks in [(4, range(5, 11)), (5, range(8, 14)), (6, range(11, 18)), (7, range(18, 26))]:
    Q = 1 << m; full = len(H(m - 1)) * (Q // 2) if m > 1 else 0
    for k in ks:
        out = subprocess.run(['/tmp/dk/dumpkeys', str(k), str(m)], capture_output=True, text=True).stdout.split()
        S = {(pow(3, int(out[i]), Q), int(out[i+1])) for i in range(0, len(out), 2)}
        print("m=%d k=%d |S|=%d |P'|=%d of %d%s" % (m, k, len(S), len(Pp(S, m)), full, "  FULL" if len(Pp(S, m)) == full else ""), flush=True)
