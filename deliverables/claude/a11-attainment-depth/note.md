# A11 (numerical part): true first attainment depth a(c) of V_c versus the Lean depth 4c-2 (claude, 26 Dec 2026; computed, not Lean)

Definition (Attain.lean): Att k b := every t in V_b = {1<=t<3^b, 3 does not divide t} equals T^k r for some 0<=r<2^k whose first k steps have exactly b odd steps. Attain proves Att (4b-2) b; Att is monotone in k (wit_succ, r -> 2r). a(c) := least k with Att k c.

Method (att_depth.py, output att_depth_output.txt): exact integer DP over states (x = T^k a0, b) with a0<2^k: r = a0 + 2^k e gives T^(k+1) r = T(x + 3^b e); states with b>c pruned; count the distinct t in V_c present with b=c. No modular arithmetic, no sampling. Check: c=1 gives 2 = 4c-2 (tight there), c=2 gives 6 = 4c-2 (tight).

Result:
c : 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
a(c): 2 6 9 11 14 16 18 20 22 25 27 29 31 33 35 36
4c-2: 2 6 10 14 18 22 26 30 34 38 42 46 50 54 58 62
So a(c) = 4c-2 only for c<=2; for c>=3 the true depth is far smaller (a(c)/c is about 2.25 at c=16). Exceptional zero counts in Coverage.coverage_gen (z < a-c) are therefore z < 20 at c=16 instead of z < 3c-2 = 46.

Consequence (unproved, informational): the Lean upper bound d+4c-3 of Sandwich.sandwich is built from a=4c-2. If the same argument is run with Att a(c) c supplied for the actual c of a level, the upper bound would improve to d + a(c) - 1, e.g. d+35 instead of d+61 at c=16. This has not been formalised: it needs Att a(c) c for each c as a lemma (finite kernel check per c, not done) and a check that the Sandwich/UpperFull argument uses a only through that depth. No general formula for a(c) is claimed; a(c) <= 4c-2 is the only proved bound.

Scope: c<=16 only; same-author computation; not independent verification.

## Exceptional odd-count residues at k = d+c+1 (exceptional.py, exceptional_output.txt)
Exact statement computed: residue r mod d (d=2^(m-2)) is "covered by coverage_gen" at k=d+c+1 iff some b in [c,k] with b = r mod d has k-b >= a-c (so that Att a c supplies the slope class). Everything else is exceptional and must be handled by the witness search (not by Coverage). Count of exceptional residues, Lean depth a=4c-2 vs computed a(c): m=6: 11 vs 7; m=10: 17 vs 9; m=16: 29 vs 14; m=20: 38 vs 17; m=23: 44 vs 18 (full table in the output). The exceptional set has the explicit shape {0,...,c-1} (low residues, b<c not allowed and b+d has too few zeros) together with the top residues d-1, d-2, ..., (from b near d+c+1 - (a-c)); for m=7..13 at a=a(c) it is {0..c-1} plus the top two or one residues. This reproduces the "about 15-18 exceptional classes at m=24" remark of m24-lean-note.md with exact numbers (18 at m=24 under a(16)=36; the Lean-proved a gives 44). Computed only; the residues' coverage by witnesses is NOT checked here.

## Counting lower bound for a(c) (hand proof + count_lb.py)
Itineraries of length a with exactly c odd steps correspond bijectively to r mod 2^a, so there are C(a,c) such starts r<2^a; each gives one endpoint, and Att a c needs |V_c| = 2*3^(c-1) distinct endpoints. Hence a(c) >= min{a : C(a,c) >= 2*3^(c-1)} =: a_count(c) (rigorous, elementary; Lean not written). Values c=1..16: 2,4,6,8,10,12,13,15,17,18,20,22,23,25,27,28, against computed a(c) = 2,6,9,11,14,16,18,20,22,25,27,29,31,33,35,36. So at c=16 the true depth is 36 and no depth below 28 is possible; a(c) <= 4c-2 (Lean) is within a factor 1.7 of the counting bound. No asymptotic statement about a(c)/c is claimed (the entropy heuristic suggests a lower bound near 1.65c, computed ratio a/c is 2.25 at c=16; not proved).

## Cross-check of a(c) by brute force (att_direct.py, att_direct_output.txt)
For c=1..8 every r<2^a was simulated directly (no DP, 2^20 starts at c=8): Att a(c) holds and Att (a(c)-1) fails, so the DP values 2,6,9,11,14,16,18,20 are confirmed by a second method (same author). Values c=9..16 rest on the DP alone.
