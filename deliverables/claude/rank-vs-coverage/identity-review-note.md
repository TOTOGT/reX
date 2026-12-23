# Review of the recursive rank identity (hourly task, recrank-note.md) and what it says about my empirical law

Identity: rank_m(S) = c(S) + rank_{m-1}(P'(S)), c(S) = number of top-level classes (a, t mod h) hit, P'(S) = {(a mod h, t mod h) : (a,t) and (a,t+h) both in S}.

My review of the proof (steps 1-4 re-derived, no gap found):
- Column DFT: row of key (a,t) transforms to Q * 1[u = -a xi] e(-xi t/Q); rank = dim of the span of these functions on S. Correct.
- xi even: function depends on (a mod h, t mod h) and equals the level m-1 column functions (u odd, xi even gives 0): V1 = {g o pi}, dim = rank_{m-1}(S'), pi onto S'. Correct. Note a -> a mod h is 2-to-1 on units (order of 3 halves), harmless because P' is a set at level m-1.
- xi odd: support on the single fibre a = -u/xi, antiperiodic characters; the odd characters span all antiperiodic functions on Z_Q (dim h), so restricted to a fibre T_a they give functions free except f(t+h) = -f(t) when both t, t+h in T_a: dim = number of distinct t mod h in T_a; fibres have disjoint supports. dim V0 = c(S). Correct.
- V0 meets V1: g o pi antiperiodic on a paired point forces value 0 (same image), so g vanishes on P'; conversely any such g works. dimension rank(S') - rank(P') because restriction W|S' -> W|P' is onto. Correct. Sum: c + rank(P').

Independent numerical test (identity_check.py, my own numpy code: real key sets from enumerating all r<2^k, Gram rank mod p, P' built from the definition): 73 real key sets, m=2..6, all k up to 14/15: 0 mismatches (e.g. m=6 k=15: keys 655, rank 537 = c 363 + rank_5(P') 174).

Consequence for my empirical law "rank = (4^m+20)/6 - missing top classes": it is exactly the identity in the case rank_{m-1}(P'(S)) = (4^(m-1)+20)/6, i.e. P' has full rank at level m-1 (this holds from k=7 (m=3), 8 (m=4), 10 (m=5), 14 (m=6), and was seen to hold for the m=7 data k=34..38), because then rank = c + full(m-1) and (4^m+20)/6 - full(m-1) = 2^(2m-3) = number of top-level classes. For smaller k the law is FALSE as stated (counterexamples: m=3 k=6: no top class missing but rank 13 < 14; m=6 k=13: law would give 686-top_missing but rank 460, c=293, P' rank deficient). So the correct statement is the identity; the empirical law is its corollary under the extra condition that P' has full rank (in particular when P' is the full level m-1 key set, or has all of its own top-level classes and full-rank below, recursively).
Not claimed: Lean verification of the identity.
