#!/usr/bin/env python3
"""Independent test of rank_m(S) = c(S) + rank_{m-1}(P'(S)) on random key subsets.
Direct side: exact rank mod two primes (lower bounds over Q) and float SVD rank, of the 0/1 matrix whose
row for key (a,t) is the indicator of {(x, a*x+t mod Q)} in Z_Q x Z_Q. Written fresh (not reusing recrank.py)."""
import random, sys
import numpy as np

def H(m):
    Q = 1 << m
    s, x = set(), 1 % Q
    while x not in s:
        s.add(x); x = (3 * x) % Q
    return sorted(s)

def rank_mod(M, p):
    M = [r[:] for r in M]; rk = 0; ncols = len(M[0]) if M else 0
    rows = len(M)
    for c in range(ncols):
        piv = None
        for r in range(rk, rows):
            if M[r][c] % p: piv = r; break
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]
        inv = pow(M[rk][c], -1, p)
        M[rk] = [(v * inv) % p for v in M[rk]]
        for r in range(rows):
            if r != rk and M[r][c] % p:
                f = M[r][c]; M[r] = [(vr - f * vk) % p for vr, vk in zip(M[r], M[rk])]
        rk += 1
        if rk == rows: break
    return rk

def matrix(S, m):
    Q = 1 << m
    rows = []
    for (a, t) in S:
        v = [0] * (Q * Q)
        for x in range(Q): v[x * Q + (a * x + t) % Q] = 1
        rows.append(v)
    return rows

def direct(S, m):
    if not S: return 0, 0, 0
    M = matrix(S, m)
    f = np.linalg.matrix_rank(np.array(M, dtype=float))
    return f, rank_mod(M, 2147483629), rank_mod(M, 1000000007)

def rec(S, m):
    if not S: return 0
    if m == 0: return 1
    h = (1 << m) // 2
    c = len({(a, t % h) for (a, t) in S})
    Sset = set(S)
    P = {(a % h, t % h) for (a, t) in S if t < h and (a, t + h) in Sset}
    return c + rec(sorted(P), m - 1)

random.seed(20261224)
bad = 0; n = 0
for m in range(1, 6):
    Q = 1 << m; allk = [(a, t) for a in H(m) for t in range(Q)]
    for trial in range(60 if m < 5 else 25):
        d = random.choice([0.05, 0.2, 0.4, 0.6, 0.8, 0.95, 1.0])
        S = [k for k in allk if random.random() < d]
        if not S: continue
        r = rec(S, m); f, p1, p2 = direct(S, m); n += 1
        if not (r == f == p1 == p2):
            bad += 1; print("MISMATCH m=%d d=%.2f |S|=%d rec=%d float=%d p1=%d p2=%d" % (m, d, len(S), r, f, p1, p2))
    full = rec(allk, m)
    print("m=%d full-set recursive rank %d (formula (4^m+20)/6 = %s)" % (m, full, (4**m + 20) // 6 if m >= 2 else "n/a"))
print("tested %d random key sets, mismatches %d" % (n, bad))
