#!/usr/bin/env python3
"""Independent replay of the exact stationary law of the fair affine chain on Z/3^a:
y -> y/2 (=y*inv2) w.p. 1/2, y -> (3y+1)/2 w.p. 1/2, arithmetic mod 3^a.
Method differs from the doubling-cycle lift: (i) exact Fraction Gaussian elimination, a<=4
(also checks uniqueness: nullspace dimension 1); (ii) stationarity of each solution is re-checked directly against the chain transition (pi P = pi).
Scope: a<=4 only (dense elimination); levels 5..9 are NOT replayed here."""
from fractions import Fraction
from math import gcd
import sys

def step_targets(y, M):
    i2 = pow(2, -1, M)
    return (y * i2) % M, ((3 * y + 1) * i2) % M

def gauss_stationary(a):
    M = 3 ** a
    # unknown pi; equations pi(z) = 1/2 sum_{y->z} pi(y); plus sum=1
    rows = [[Fraction(0)] * (M + 1) for _ in range(M)]
    for y in range(M):
        for z in step_targets(y, M):
            rows[z][y] += Fraction(1, 2)
    for z in range(M):
        rows[z][z] -= 1
    rows[M - 1] = [Fraction(1)] * M + [Fraction(1)]  # replace one eq by normalisation
    # solve
    n = M
    for c in range(n):
        p = next(r for r in range(c, n) if rows[r][c] != 0)
        rows[c], rows[p] = rows[p], rows[c]
        inv = 1 / rows[c][c]
        rows[c] = [v * inv for v in rows[c]]
        for r in range(n):
            if r != c and rows[r][c] != 0:
                f = rows[r][c]
                rows[r] = [v - f * w for v, w in zip(rows[r], rows[c])]
    return [rows[i][n] for i in range(n)]

def check_stationary(pi, M):
    out = [Fraction(0)] * M
    for y in range(M):
        for z in step_targets(y, M):
            out[z] += pi[y] / 2
    return out == list(pi) and sum(pi) == 1

if __name__ == "__main__":
    top = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    for a in range(1, top + 1):
        M = 3 ** a
        pi = gauss_stationary(a)
        ok = check_stationary(pi, M)
        den = 1
        for v in pi:
            den = den * v.denominator // gcd(den, v.denominator)
        supp_units = all((v > 0) == (y % 3 != 0) for y, v in enumerate(pi))
        mx = max(pi); arg = [y for y, v in enumerate(pi) if v == mx]
        c = float((1 << a) * mx)
        print(f"a={a} M={M} stationary={ok} support_units_only={supp_units} common_den={den} den_eq_2^(2*3^(a-1))-1={den == (1 << (2 * 3 ** (a - 1))) - 1} max_at={arg} c_a={c:.12f}")
