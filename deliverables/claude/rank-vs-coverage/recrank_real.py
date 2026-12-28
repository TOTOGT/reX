#!/usr/bin/env python3
"""Real key sets (enumerate all r<2^k) -> recursive rank, compared with mod-p Gram ranks of rankcov.cpp."""
import numpy as np, sys
from recrank import rec_rank

def keys(m, k):
    Q = 1 << m
    r = np.arange(1 << k, dtype=np.int64)
    x = r.copy()
    odd = np.zeros_like(r)
    for _ in range(k):
        o = x & 1
        odd += o
        x = np.where(o == 1, (3 * x + 1) >> 1, x >> 1)
    a = np.array([pow(3, int(b), Q) for b in range(0, 64)])
    A = a[odd % 64] if False else None
    S = set()
    # a = 3^odd mod Q
    pw = np.array([pow(3, b, Q) for b in range(k + 1)])
    av = pw[odd]
    tv = x & (Q - 1)
    pairs = np.unique(av * Q + tv)
    return {(int(p // Q), int(p % Q)) for p in pairs}

for (m, k, expect) in [(5, 12, 173), (5, 13, 174), (6, 20, 679), (6, 21, 686), (6, 22, 686)]:
    S = keys(m, k)
    print(f"m={m} k={k}: keys {len(S)}, recursive rank {rec_rank(sorted(S), m)}, rankcov mod-p rank {expect}")
