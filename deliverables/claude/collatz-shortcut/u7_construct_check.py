#!/usr/bin/env python3
"""U7 check: explicit construction of an r with a prescribed key (b0 mod ord, t mod 2^m).

Construction (see u7-finiteness-note.md): itinerary = (all-odd prefix of length b1) + (n even steps).
  b1 = b0 mod ord with N = 3^b1 >= 2^(m+1);  y = -(N-1)/N in Z_2;  H = -t*3^(-b1) mod 2^m.
  Choose p with floor(2^m * ((-2^p) mod N)/N) == H, n = (L - p - m) mod L, L = 2*3^(b1-1).
  r = (2^b1 - 1) + 2^b1 * s,  s = y mod 2^n,  k = b1 + n.
We then simulate T^k(r) directly (big integers) and compare odd count and endpoint.
"""
import sys

def order3(m):
    if m == 2:
        return 2
    return 2 ** (m - 2)

def build(m, b0, t):
    o = order3(m)
    b1 = b0 % o
    while 3 ** b1 < 2 ** (m + 1):
        b1 += o
    N = 3 ** b1
    L = 2 * 3 ** (b1 - 1)
    M = 1 << m
    H = (-t * pow(3, -b1, M)) % M
    z = (-1) % N  # -2^0
    p = None
    for q in range(L):
        if H * N <= z * M < (H + 1) * N:
            p = q
            break
        z = (z * 2) % N
    assert p is not None, "no window"
    n = (L - p - m) % L
    s = ((-(N - 1)) * pow(N, -1, 1 << n if n else 1)) % (1 << n) if n else 0
    j = b1
    r = (1 << j) - 1 + (s << j)
    return b1, n, j + n, r

def run(r, k):
    x = r
    odd = 0
    for _ in range(k):
        if x & 1:
            x = (3 * x + 1) >> 1
            odd += 1
        else:
            x >>= 1
    return odd, x

def main():
    ms = [int(a) for a in sys.argv[1:]] or [2, 3, 4, 5]
    maxb1 = 11
    for m in ms:
        o = order3(m)
        bad = 0
        tested = 0
        worst_k = 0
        for b0 in range(o):
            # skip classes whose smallest admissible b1 is too large to simulate
            b1 = b0
            while 3 ** b1 < 2 ** (m + 1):
                b1 += o
            if b1 > maxb1:
                continue
            for t in range(1 << m):
                b1, n, k, r = build(m, b0, t)
                odd, e = run(r, k)
                assert r < (1 << k)
                ok = (odd - b0) % o == 0 and (e - t) % (1 << m) == 0
                tested += 1
                worst_k = max(worst_k, k)
                if not ok:
                    bad += 1
                    print("FAIL", m, b0, t, b1, n, k)
        print(f"m={m}: keys tested {tested} (classes with b1<={maxb1}), failures {bad}, max k used {worst_k}")

if __name__ == "__main__":
    main()
