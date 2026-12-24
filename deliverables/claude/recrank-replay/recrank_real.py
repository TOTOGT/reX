#!/usr/bin/env python3
"""Real itinerary key sets: keys (3^b mod 2^m, T^k r mod 2^m), r < 2^k. Compare (i) recursion, (ii) float rank of the
graph matrix, (iii) for small cases the rank of the ACTUAL cut matrix built from itineraries (rows (r,p), columns (h,q))."""
import numpy as np
exec(open('recrank_check.py').read().split("random.seed")[0])

def T(x):  return (3 * x + 1) // 2 if x & 1 else x // 2
def itin(x, n):
    w = []
    for _ in range(n):
        w.append(x & 1); x = T(x)
    return tuple(w)

def keys(k, m):
    Q = 1 << m; ks = set()
    for r in range(1 << k):
        x, b = r, 0
        for _ in range(k):
            b += x & 1; x = T(x)
        ks.add((pow(3, b, Q), x % Q))
    return sorted(ks)

def cutmat_rank(k, m):
    rows = {}
    for r in range(1 << k):
        rows[(r, itin(r, k))] = 1
    # build explicit: columns (h,q) q in all words of length m -> use dict of ones
    cols = {}; M = []
    for (r, p) in rows:
        one = set()
        for h in range(1 << m):
            full = itin(r + (h << k), k + m); one.add((h, full[k:]))
        for c in one: cols.setdefault(c, len(cols))
        M.append(one)
    A = np.zeros((len(M), len(cols)))
    for i, one in enumerate(M):
        for c in one: A[i, cols[c]] = 1
    return int(np.linalg.matrix_rank(A))

bad = 0; n = 0
for m, ks in [(3, range(2, 9)), (4, range(3, 11)), (5, range(6, 14)), (6, range(10, 17))]:
    for k in ks:
        S = keys(k, m); r = rec(S, m)
        f = int(np.linalg.matrix_rank(np.array(matrix(S, m), dtype=float)))
        extra = ""
        if m <= 4 and k <= 8:
            c = cutmat_rank(k, m); extra = " cutMat(itinerary)=%d" % c
            if c != r: bad += 1; extra += " MISMATCH-cut"
        n += 1
        if r != f: bad += 1; extra += " MISMATCH-graph"
        print("m=%d k=%d |keys|=%d rec=%d graphrank=%d target=%d%s" % (m, k, len(S), r, f, (4**m + 20)//6, extra), flush=True)
print("cases %d, mismatches %d" % (n, bad))
