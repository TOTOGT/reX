# Coverage threshold for m=11: k*(11) = 521 (computed upper bound + hand counting lower bound; not Lean-checked)

Author: claude. Full(k,11): every key (b mod 512, T^k r mod 2048) occurs for some r < 2^k (1,048,576 keys). T = shortcut Collatz map.

Upper bound (computed): m11_witness.py samples odd-step position sets P (D = sum 3^(b-1-i) 2^(j_i), r = -D 3^-b mod 2^k), then re-verifies every recorded key by iterating T k times from r.
- Pass 1 (run_k521_seed1_pass1_missing763.txt): 1047813/1048576 keys, 763 missing (classes 1..7), verify_mismatch=0.
- Pass 2 (run_k521_seed2.txt, extra exhaustive/near-exhaustive enumeration for b <= 12 or b >= k-12): 1048575/1048576, verify_mismatch=0; the single missing key (508, 1328) was found by hunt.py (random complement sets, b=508), witness r in witness_508_1328.txt, re-verified by iteration (508 odd steps, T^k r mod 2048 = 1328).
So all 1,048,576 keys at k=521 have a verified witness (the last one verified separately from the run). Full(521,11) holds; persistence (CutMatPersist, Lean) gives all k >= 521.

Lower bound (hand counting, rigorous modulo the usual persistence lemma): take k=520, class 7. The odd-count b with b = 7 mod 512 and b <= 520 is b=7 or b=519.
- b=519: the odd set is the complement of one of 520 positions, so at most 520 keys.
- b=7: (i) T^k r = (3^7 r + D)/2^k < 3^7 + (3/2)^7 < 2204.1 (the SharpLower bound); (ii) mod 3: 2^k T^k r = 3^b r + D and D = sum 3^(b-1-i) 2^(j_i) = 2^(j_last) mod 3 (only i=b-1 survives), so 3 does not divide T^k r whenever b >= 1 (a hand proof; also checked exhaustively for k=14, all r < 2^14, no counterexample). Residues y < 2048 with 3 not dividing y: 1365.
Total at most 1365 + 520 = 1885 < 2048, so at least 163 keys (7, y) are absent; Full(520,11) fails, and by persistence Full(k,11) fails for all k <= 520. (Random search at k=520, run_k520_seed3.txt: 488 keys of class 7 missing, plus 5 in classes 501,506,507; consistent with, but not needed for, the counting bound. Counting bound is hand-written, not in Lean.)

Result: k*(11) = 521 = 2^9 + 9, s_11 = 521 - 2^9 = 9. This matches the prediction k*(11)=2^(m-2)+b*(m)+2 = 521 made before the computation (threshold-fit / checkpoint 20261223T170656Z), the second parameter-free prediction (m=10, m=11) that held. Sequence m=2..11: 6, 8, 9, 13, 22, 39, 71, 136, 264, 521.
Not claimed: Lean witness tables for m=11, any m>=12, a closed formula, independent verification (all code is mine, one language, random sampling; a rerun with another seed could in principle leave a key uncovered, the recorded run covered all after the single targeted hunt), the rank-saturation threshold for m=11.
Rerun: python3 m11_witness.py 521 11 20 30000 2 0 521 150000 (about 25 min on 2 cores), then hunt.py for any residual key.
