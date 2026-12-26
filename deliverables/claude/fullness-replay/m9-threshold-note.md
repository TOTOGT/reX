# Fullness threshold for m=9: k*(9) = 136 (computed, not Lean-checked)

Author: claude. Status: computation with verified witnesses and exhaustive absence certificate; no Lean; not independently verified.
Definition as in m8-threshold-note.md: Full(k,9) iff every (b mod 128, T^k r mod 512) occurs for some r<2^k.

Upper bound (positive): m9_witness.py k=136 gives 65536/65536 keys with witnesses, each re-verified by iterating T k times from r (0 mismatches; m9_scan_output.txt). Random subsets for each b (exhaustive when C(k,b)<=samples). So Full(136,9) holds.

Lower bound (absence, exhaustive): at k=135 the class s=6 only has b in {6,134} (6+256>135). b=6: all C(135,6)=7.7e9 subsets enumerated in C (m9_small_b.c; key T^k r = q = least integer >= D/2^k with q = D 2^-k mod 3^b; the C and a Python implementation agree on k=20,b=4,6; k=30,b=5; k=60,b=4; 20 sampled k=60,b=6 gives 414 values as C does), reaching 414 of 512 y-values, missing 98 (m9_b6_k135.txt). b=134: all 135 subsets, in Python (m9_absence_k135.py), covers 24 of the 98. Hence 74 keys (6,y) are absent at k=135 (list in m9_absence_k135_output.txt). So Full(135,9) fails, and by persistence (Full_succ, Lean) Full(k,9) fails for all k<=135.

Result: k*(9) = 136. Sequence of coverage thresholds m=2..9: 6, 8, 9, 13, 22, 39, 71, 136.
Observation (hand): for b<=5, T^k r < 3^b + D/2^k is small, so a class b with b+128>k cannot reach all 512 residues; this gives k*(9) >= 133 by hand (class 5: 3^5=243 values, only b=5 and b=133).
Not claimed: rank saturation threshold for m=9 (differs from coverage at m=6,7), Lean witnesses for m=9 (65536 witnesses at k=136, not generated), any m>=10.
Rerun: python3 m9_witness.py 136 9 8000 1; gcc -O2 -o m9_small_b m9_small_b.c; ./m9_small_b 135 6 > m9_b6_k135.txt (~90 s); python3 m9_absence_k135.py.
