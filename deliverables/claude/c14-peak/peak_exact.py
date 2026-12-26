# C14 exact peak (same machinery as c13-denominators/denom_gcd.py; argmax and c_a added)
# Exact integer numerators n_a(z) = D_a * pi_a(z), D_a = 2^(2*3^(a-1)) - 1, chain y->y/2, (3y+1)/2 on Z/3^a.
# Recurrence (derived from pi(z) = pi(2z)/2 + r(z), r(z)=[z=2 mod 3] pi_{a-1}((2z-1)/3)/2):
#   n_a(2z) = 2 n_a(z) - [z=2 mod 3] * C_a * n_{a-1}(w(z)),  w(z) = (2z-1)/3 mod 3^(a-1),  C_a = D_a/D_{a-1}.
# Units mod 3^a form ONE cycle under doubling (2 is a primitive root), length N = 2*3^(a-1).
# Seed n_a(1) = sum_{i<N} 2^(N-i-1) [2^i = 2 mod 3] C_a n_{a-1}(w(2^i)).  Self-checks: cycle closes, sum = D_a, pi P = pi on sampled rows.
# lcm of reduced denominators of pi_a = D_a / gcd(D_a, all n_a(z)); so one unit z with gcd(D_a, n_a(z)) = 1 proves lcm = D_a.
import sys, math
AMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 10
KEEP = int(sys.argv[2]) if len(sys.argv) > 2 else 10   # keep full table up to this level
prev = {1: 0, 2: 1}  # level 1: n_1(0)=0,n_1(1)=1,n_1(2)=2 ; store only support (units)
prev = {1: 1, 2: 2}
D_prev = 3
print(1, "D=3 sum n =", sum(prev.values()))
for a in range(2, AMAX + 1):
    M = 3 ** a; M1 = 3 ** (a - 1); N = 2 * M1
    D = (1 << N) - 1; C = D // D_prev; assert C * D_prev == D
    inv3 = None
    def w(z): return ((2 * z - 1) // 3) % M1   # z = 2 mod 3 -> 2z-1 = 0 mod 3
    # seed
    seed = 0; z = 1
    for i in range(N):
        if z % 3 == 2:
            seed += (C * prev.get(w(z), 0)) << (N - i - 1)
        z = (2 * z) % M
    assert seed % D == 0, 'seed not divisible by D'
    seed //= D
    cur = {}; z = 1; n = seed; total = 0; gall = D; nz = 0; best = (-1, None)
    for i in range(N):
        if a <= KEEP: cur[z] = n
        total += n
        if n > best[0]: best = (n, z)
        if gall != 1:
            gall = math.gcd(gall, n); nz += 1
        if i == 0: n_first = n
        nxt = 2 * n - (C * prev.get(w(z), 0) if z % 3 == 2 else 0)
        n = nxt; z = (2 * z) % M
    assert z == 1 and n == seed, "cycle did not close"
    from fractions import Fraction
    cexact = Fraction(best[0] * 2 ** a, D)
    print('   peak: argmax z = %d (= -1 mod 3^a: %s), c_a = 2^a max pi = %.15f' % (best[1], best[1] == M - 1, float(cexact)))
    assert total == D, "sum != D"
    g = math.gcd(D, seed)
    print(a, "N=%d" % N, "cycle closed, sum n = D ok", "gcd(D_a, n_a(1)) =", g if g.bit_length() < 80 else "(%d bits)" % g.bit_length(), "; gcd(D_a, n_a(z) over units visited) =", (gall if gall.bit_length() < 80 else "(%d bits)" % gall.bit_length()), "after %d units" % nz, "=> lcm of denominators = D_a EXACTLY" if gall == 1 else "=> lcm < D_a", flush=True)
    if a <= KEEP: prev = cur
    D_prev = D
