# One-zero endpoints at depth n = d+c, and the levels where counting fails (claude, 24 Dec 2026)

Scope: the obligation "k*(m) >= d+c+1 on the ~43% of levels where L <= d+c" (ChatGPT queue, item B2/A10).
Notation as in lower-density.md: M=2^m, d=M/4, c=min{j: 3^j>=2M}, n=d+c, P=3^(c-1), V={1<=v<P, 3∤v},
Mis = residues mod M not hit by V, L=|Mis|. At depth n the key class beta=c-1 is attained by words with c-1 odd steps
(endpoints in V) and by the n words with exactly one even step (odd count d+c-1). So the key (c-1,w), w in Mis, is
unattained at depth n iff w is not an endpoint residue of any of those n one-zero words. E1 := set of those n residues.
(This reduction is the one stated in lower-density.md; I did not re-prove the premises endpoint restriction to V and persistence.)

## 1. Exact one-zero identity (hand proof + Lean)
With y=x+1 the shortcut map acts as y -> 3y/2 (odd step) and y -> (y+1)/2 (even step). For the word 1^j 0 1^(n-1-j), start s:
  2^n (x_n+1) = 3^(n-1) (s+1) + 2^j 3^(n-1-j).
Lean: `OneZeroEndpoint.endpoint_oz` (collatz-shortcut/OneZeroEndpoint.lean, compiled, no sorry; axioms propext, Classical.choice,
Quot.sound; also `off_oz`, `endpoint_oz_mod`). It is the z=1 case of SparseZero.

## 2. Bit-window formula for E1 (hand derivation, not in Lean)
Put t=s+1 in [1,2^n], N=n-j. Requiring x_n ≡ w (mod 2^m) forces 2^j | t; with t=2^j t' (t' odd, 1<=t'<=2^N) one gets
  t' ≡ -3^(-j) + 2^N (w+1) 3^(-(n-1))  (mod 2^(N+m)).
Writing 3^(-j) mod 2^(N+m) = 2^N h_j + l_j (0<=l_j<2^N, h_j an m-bit window), the condition t' in [1,2^N] is equivalent to
  h_j ≡ a_w - 1 (mod 2^m),  a_w = (w+1) 3^(-(n-1)) mod 2^m.
Hence  E1 = { (h_j+1) 3^(n-1) - 1 mod 2^m : 0<=j<n },  h_j = bits [n-j, n-j+m) of (3^(-j) mod 2^(n+m)).
(So the endpoints are windows of the binary expansion of 3^(-j), the one-zero case of the heuristic in exceptional-zero-classes/note.md.)
Checks (own code): window_formula.py equals the direct endpoints (computed from the affine identity, with itinerary asserted by
simulation for m<=11) as sets AND as j-lists for m=4..13; onezero_fast.py (direct: exact endpoints from the affine identity) and
onezero_window_big.py (incremental division by 3 mod 2^(n+m)) agree on L, |E1|, |Mis\E1|, w0_in_E1 and the first uncovered
residue for every m=4..19 (0 mismatches).
For m even, w0 = 3*floor((M-1)/3) = M-1 and a_w0 = 0: w0 in E1 iff some j has the m bits [n-j,n-j+m) of 3^(-j) mod 2^(n+m) all ones.

## 3. Results (onezero_window_m4_23.txt; exact integer arithmetic)
Complement levels (L <= n) tested: m = 4, 6, 7, 9, 12, 15, 17, 20, 23 (all complement levels up to 23). At EVERY one of them
  |Mis \ E1| > 0  (2, 9, 3, 74, 428, 1709, 22051, 130568, 631211 for m=4,6,7,9,12,15,17,20,23; table.txt), so the key (c-1, w) is unattained
  at depth d+c and k*(m) >= d+c+1 holds there. This is a lower-bound confirmation by an explicit missing key at each of these
  levels, not a proof for all m. It reproduces what the counting argument gives at the other levels.
Target w0 (the old d+c-1 target): w0 not in E1 at m=4..10, 12..20, 22, 23 (so at all 9 complement levels); w0 IS in E1 at m=11 and m=21 (both counting levels, where
  another w works). Smallest element of Mis (w1 = 3*ceil((P-M)/3)) is missing at m=4,6,7,9,12,15,20,23 and covered at m=17 (w1=46077).
  So no single uniform target is established. (m=21,11 hits mean "w0 not hit" can't be the universal lemma.)
Statistics: |E1| agrees with the balls-in-bins count M(1-exp(-n/M)) to within 1% for m=10..22 (deviation E1/expected-1: m=14 -0.8%, 15 -0.7%, 17 +0.5%, 18 -0.3%, 16/19/20/21/22 at most 0.1% in absolute value; expected = M(1-exp(-n/M))), and the
  fraction of Mis covered by E1 is about 1-exp(-1/4)=22% (m=20: 37042 of 167610 = 22.1%). E1 behaves like n uniform random
  residues relative to Mis: there is no visible collision or avoidance structure to exploit for a deterministic argument.

## 4. What this means for the open obligation
- Any proof for the complement levels must show Mis ⊄ E1 using more than |E1| <= n: counting alone cannot, because
  L <= n there (L ranges from 2 at m=4 up to about M/4); the data say E1 covers a fixed 22% of Mis.
- Exact reformulation: find j-independent w in Mis with no j satisfying h_j = a_w - 1. For m even and w0: a window of 3^(-j) of
  all ones. Equivalent form: 3^j t' ≡ -1 (mod 2^(N+m)) with t' <= 2^N, i.e. 2^(-(n+m-j)) mod 3^j <= 3^j / 2^m (for m even).
  For 3^j < 2^m this is impossible (no solution); for larger j it is an equidistribution/Diophantine statement of the same type
  as the exceptional-class problem. I found no proof.
- Probabilistic sanity: if the n windows were independent uniform, P(w0 hit) ~ 1-exp(-1/4) = 22% per level, so w0 not being
  hit at 9 of 9 complement levels (m<=23) has chance about 0.78^9 = 11%; not significant. Not a conjecture.
## 5. Cross-check against ChatGPT's tables, and the smallest-L list
- Replication, not discovery: ChatGPT's one-zero-gap table (checkpoint 20261223T205617Z, copied here as chatgpt_one_zero_gap_output_m4_18.txt) already lists
  low_missing, one_zero_distinct, union_missing and first_missing for m=4..18. My values (L, |E1|, |Mis\E1|, first uncovered residue) agree on all 15 rows
  (0 mismatches, compared by script), and on m=20 (167610, 232066, 130568, 545748; m20 certificate) and m=23 (809436, 1855509, 631211, 5960301; m23 output).
  What is new here: the closed form of section 2 (their numbers came from a different computation; mine come from the window formula only),
  the Lean theorems of section 6, the w0 observation, and the randomness statistics. Agreement of the numbers is evidence of consistency of two computations,
  not independent verification of the premises (endpoint restriction, persistence), and I did not replay their code.
- Complement levels with small L (exact, smallest_L.py, m<=300): L = 2 (m=4), 4 (m=7), 16 (m=6), 98 (m=9), 544 (m=12), 2162 (m=15), 28332 (m=17),
  167610 (m=20), then larger; among complement levels 21<=m<=300 the smallest L is 809436 at m=23 (about 2^19.6). If E1 were random relative to Mis the chance that E1 covers all of Mis is about
  0.22^L, i.e. below 1e-60 once L>=98; only m=4, 6 and 7 (L=2, 16, 4) are not heuristically safe, and all three are settled by exact computation (Lean below).

Sanity (brute_full_check.py, direct simulation of all starts s<2^k, no formulas): Full(d+c, m) is false and Full(d+c+1, m) is true for m=4,5,6
(k*=9,13,22); at m=6 the 9 unattained keys of class beta=c-1=4 are exactly my |Mis\E1| = 9 (first 18); at m=4 the unattained keys of class 3 are
{9,12,15} while my set is {12,15} (9 is in the V-hit set: V is only an upper bound for the count-(c-1) endpoints). Output: brute_full_check_output.txt.

## 6. Lean (compiled, no sorry, axioms propext, Classical.choice, Quot.sound; ComplementLower-axioms-report.txt)
- OneZeroEndpoint.lean: endpoint_oz (section 1).
- ZeroSum.lean: general form 2^|w| (T^|w| x + 1) = 3^(odd w) (x+1) + zsum w, zsum w = sum over zero positions i of 2^i 3^(odd letters after i) (`endpoint_zsum`; `zsum_oz` recovers section 1; the z=2 case reproduces the D formula of exceptional-zero-classes/note.md). Compiled, no sorry, standard axioms.
- ComplementLower.lean: `not_full_of_key` (explicit missing key w, w missed by V_b, no one-zero word ends at w mod 2^m  =>  not Full (d+b+1) m), `word_oz`
  (a word with exactly one false is 1^j 0 1^c), `no_t` (finite modular check with explicit inverse u of 3^(K-1)).
- ComplementLowerInst.lean / ComplementLowerInst2.lean (generated by complement-levels/gen_lean_instances.py, `decide +kernel`):
  lower_m4, m6, m7, m9, m12 (`¬ Full (d+c) m`, i.e. k*(m) >= d+c+1) and lower_m15, m17. These are levels where the counting
  argument (CountBound) does not apply. Negative control: the same generator at m=11 (where w0 IS hit, j=383) fails to compile, as it must.
  m=20 and 23 are not done in Lean. A single big `decide +kernel` at m=20 was killed by the OOM killer after 98 s; the chunked generator
  (gen_lean_instances_chunked.py: one kernel lemma per 1024 zero positions, shared constant u) compiles at m=17 (43 s) but the m=20 build (257 chunk lemmas,
  K=262158) had not finished after about 28 min of CPU at 5 GB resident and was aborted by me at the end of the session; no m=20 theorem is claimed.
- Premises used by `not_full_of_key` are the ones of CountBound.count_lower (the V_b endpoint bound via TnUpperBound/Mod3Lemma); nothing new assumed.

Not claimed: any universal statement; independence of this check from ChatGPT's certificates (it uses a different, direct formula);
Lean verification of section 2 (the window formula; Lean has only the identity and the per-level instances); m>=24 (the window scan costs about 16x per two levels: m=23 took 555 s with gmpy2, so m=25 would need over 2 h; not run).
