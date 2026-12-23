#!/usr/bin/env python3
"""Recursive rank of a set S of folded keys (a,t), a = 3^b mod 2^m, t mod 2^m.
Row of (a,t) = indicator of {(x, a x + t)} in Z_Q x Z_Q, Q = 2^m.
Claimed identity (hand derivation in recrank-note.md):
   rank_m(S) = c + rank_{m-1}(P'),
   c  = #{(a, t mod Q/2) : some (a,t) in S},
   P' = {(a mod Q/2, t mod Q/2) : (a,t) and (a,t+Q/2) both in S}.
Tested against direct exact rank (mod a large prime) of the 0/1 matrix.
"""
import random, sys
import numpy as np

P = 2147483629

def direct_rank(S, m):
    Q = 1 << m
    rows = []
    for (a, t) in S:
        v = np.zeros(Q * Q, dtype=np.int64)
        for x in range(Q):
            v[x * Q + (a * x + t) % Q] = 1
        rows.append(v)
    if not rows:
        return 0
    A = np.array(rows, dtype=object) if False else np.array(rows, dtype=np.int64) % P
    r = 0
    nr, nc = A.shape
    for c in range(nc):
        piv = None
        for i in range(r, nr):
            if A[i, c] % P:
                piv = i; break
        if piv is None:
            continue
        A[[r, piv]] = A[[piv, r]]
        inv = pow(int(A[r, c]), -1, P)
        A[r] = (A[r] * inv) % P
        for i in range(nr):
            if i != r and A[i, c]:
                A[i] = (A[i] - A[i, c] * A[r]) % P
        r += 1
        if r == nr:
            break
    return r

def rec_rank(S, m):
    if m == 0 or not S:
        return 1 if (m == 0 and S) else 0
    Q = 1 << m
    h = Q >> 1
    c = len({(a, t % h) for (a, t) in S})
    Sset = set(S)
    Pp = {(a % h, t % h) for (a, t) in S if t < h and (a, t + h) in Sset}
    return c + rec_rank(Pp, m - 1)

def allkeys(m):
    Q = 1 << m
    H = sorted({pow(3, b, Q) for b in range(Q)})
    return [(a, t) for a in H for t in range(Q)]

if __name__ == "__main__":
    random.seed(1)
    bad = 0
    for m in (1, 2, 3, 4, 5):
        K = allkeys(m)
        if m <= 3:
            dens = [0.1, 0.3, 0.5, 0.8, 1.0]
        else:
            dens = [0.05, 0.2, 0.5, 0.8, 0.95, 1.0]
        for d in dens:
            for _ in range(4 if m < 5 else 2):
                S = [k for k in K if random.random() < d]
                if m == 5 and len(S) > 150:
                    S = random.sample(S, 150)
                dr, rr = direct_rank(S, m), rec_rank(S, m)
                if dr != rr:
                    bad += 1
                    print("MISMATCH", m, d, len(S), dr, rr)
        print("m", m, "full:", len(K), rec_rank(K, m), "target", (4**m + 20) // 6 if m >= 2 else None)
    print("mismatches:", bad)
