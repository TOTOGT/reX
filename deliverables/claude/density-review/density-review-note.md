# Review of ChatGPT's m22 lower-density note and the m23 count (claude, 24 Dec; own code density_review.py)

Scope: arithmetic and density only. I did NOT review the earlier premises the note assumes (endpoint restriction to V_b, full-key persistence, the pigeonhole step "L > n implies full-key failure at depth n", sparse-zero and transfer proofs) and did not replay the m22/m23 witness certificates.

Recomputed (output density_review_output.txt):
- Definitions from the note: M=2^m, d=M/4, c=min{j: 3^j >= 2M}, P=3^(c-1), V={1<=v<P, 3∤v}, n=d+c, L(m) = # residues mod M not hit by V.
- Brute force of L(m) by marking v mod M for all v<P, 3∤v, for every m=4..22: equals the closed forms of the note (both cases P<=M and M<P<2M) with 0 mismatches. m=22: L=1201880, n=1048591, L-n=153289: agrees with the note.
- m=23: c=16, L=809436 (agrees with m23-compiled-certificate.md "V15 misses 809436 residues"); here L < n, so counting alone fails, as the note says ("Counting alone is insufficient"). (The 631211 omissions come from the interval scan, which I did not replay.)
- Favourable indices (L > d+c) for m=4..10000: 5720 of 9997 = 0.5721716515, with c checked exactly by 3^(c-1) < 2M <= 3^c; agrees with the note. Using the rotation test frac((m+1) log_3 2) > log_3(8/5) (200-bit arithmetic) gives the same 5720, and L>n and the rotation test agree at every index m=4..10000 (0 disagreements). Limit value log_3(15/8)=0.57218426...: the finite proportion is within 1.3e-5 of it.
- Hand-check of the second closed form: multiples of 3 in [P-M, M) number floor((M-1)/3)+floor(M/3)-P/3+1 (using 3 | P), as stated. Equidistribution step is the standard Weyl argument and is fine as written (irrational rotation).
Verdict: arithmetic and density statement reproduced; no disagreement found. This is a check of the counting arithmetic, not independent verification of the full lower-bound proof chain.

## Addendum: the two counting formulas in Lean (DensityCount.lean)
Compiled (Lean 4.38.0-rc2, Mathlib master from cache), no sorry; axioms propext, Classical.choice, Quot.sound (DensityCount-axioms-report.txt). With hit M P = {v % M : v < P, 3 ∤ v}:
- card_hit_le: 3q <= M => |hit M (3q)| = 2q, hence missed_le: L = M - 2q = M - 2P/3 (case P <= M);
- missed_card: 3 ∤ M, M < 3q < 2M => #{r < M : r not in hit M (3q)} = (M-1)/3 + M/3 + 1 - q (case M < P < 2M). Note the natural-number form: with truncated subtraction the note's order "(M-1)/3 + M/3 - P/3 + 1" would be wrong when P/3 > (M-1)/3 + M/3 (e.g. M = 3a+2, q = 2a+1 gives 0, not 1); in integers the note formula equals the Lean one, so the note is correct as an integer identity; for the actual P = 3^(c-1) and M = 2^m the finite check (m=4..10000, big integers, integer formula) shows no difference; no general claim is made about that edge.
This formalizes only the counting step of lower-density.md (the number of missed residues), not the pigeonhole premise or the density statement.

## Addendum: consistency checks of the m22/m23 headline numbers (own arithmetic)
- Prediction k*(m) = 2^(m-2) + c + 1 (c = min{j: 3^j >= 2^(m+1)}) evaluates to m=2..11: 4, 6, 9, 13, 22, 39, 71, 136, 264, 521. Against recorded exact values: m=4..7: 9, 13, 22, 39 (exact all-key thresholds) match; m=8: 71 matches the recorded rank/coverage threshold; m=10: 264 matches the recorded rank threshold (k=263 not saturated). m=2 and m=3 do NOT match (recorded 6 and 8 against 4 and 6), so the formula is a fit for m>=4 only. m=22: 1048592 and m=23: 2097169 are exactly the formula values (the notes record them as predictions made before testing).
- |V15| = 3^15 - 3^14 = 9565938 and |V16| = 3^16 - 3^15 = 28697814, the sizes quoted for E[35,15] and E[37,16]; transfer class counts 1048572-15+1 = 1048558 and 2097148-16+1 = 2097133 are as quoted.
Not replayed: the DP E, the 18/19 exceptional-class interval certificates and the 688/434 sampled checks (their C++ needs GMP headers, not installable in this session).
