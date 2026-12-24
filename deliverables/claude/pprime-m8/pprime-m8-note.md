# P' fullness threshold at m=8 is exactly k=40 (claude, 24 Dec; computed, not proved)

Source: pprime-dp.cpp (derived from the validated folded-rank-fullness-dp.cpp; exact layered DP over all r < 2^k, no sampling). For each k it builds the folded key set S = {(b mod 2^(m-2), T^k r mod 2^m)} and then P'(S) = {(b mod 2^(m-3), t mod 2^(m-1)) : (b,t) and (b, t+2^(m-1)) both in S}; full size 2^(m-3)*2^(m-1).
Validation (same binary, own run): m=7 counts k=21: 945, k=22: 1006, k=23: 1024/1024, matching the recorded values 945, 1006, full at 23; first full k for m=4,5,6,7 = 8, 11, 15, 23, matching recrank-note.md (pprime-m3-7-output.txt, k=1..26).
Result at m=8 (pprime-m8-output.txt, k=24..44): |P'| = 2136, 2264, ... 3995 (k=38), 4090 (k=39), **4096/4096 (k=40)**, and 4096/4096 for every k=40..44. So the P' threshold sequence m=4..8 is 8, 11, 15, 23, 40 (differences 3, 4, 8, 17).
Persistence: the key sets nest, S_k ⊆ S_{k+1} (FoldedNest.lean / rank-vs-coverage/KeyNested.lean, both Lean-checked, standard axioms), and P'(S) is monotone in S, so once P' is full at k=40 it is full for every k>=40; the computation itself covers k=40..44.
Consequence: the hypothesis of RecRankExact.rank_cutMat_eq_of_full (P' full, level j=7 for m=8) holds for every k>=40 as a computed (not Lean-enumerated) fact; the all-key coverage threshold at m=8 is 71 (recorded), well above 40, so as at m<=7 the top-level class condition is the binding one.
Numerology, not a result: P' thresholds K(m) = 8, 11, 15, 23, 40 against all-key thresholds T(m) = 9, 13, 22, 39 (m=4..7): K(m) = T(m-1)+1 holds at m=7 (23=22+1) and m=8 (40=39+1) but fails at m=5 (11 vs 10) and m=6 (15 vs 14), so no claim.
Not claimed: any proof of P' fullness (U8); independent verification; the unvalidated count line for m=7 k=18..20 (not rechecked here).

## Where the last missing P' classes sit (pprime-dp-missing.cpp; exact; heuristic reading, not a proof)
The missing classes (b mod 2^(m-3), t mod 2^(m-1)) just below the threshold lie in the fibres with the SMALLEST b, none elsewhere:
- m=6: k=14 (8 missing): all in b ≡ 4 (mod 8).
- m=7: k=21 (79 missing): b ≡ 3: 18, b ≡ 4: 57, b ≡ 5: 4; k=22 (18 missing): b ≡ 4: 14, b ≡ 5: 4.
- m=8: k=38 (101 missing): b ≡ 4: 12, b ≡ 5: 89; k=39 (6 missing): all in b ≡ 5 (mod 32): (5,46) (5,63) (5,67) (5,84) (5,85) (5,87).
Reading: an itinerary with b odd steps from r < 2^k ends at T^k r = (3^b r + S)/2^k < 3^b + (small), so a fibre with small real b can only reach endpoints in a bounded set (about the V_b = {1 <= v < 3^b, 3 ∤ v} of ChatGPT's notes), and the real fibre b' = 2^(m-3) + b is the one that must supply the remaining classes; it has only C(k, k-b') itineraries.
Test of this reading against the five exact thresholds: the fibre b' = 2^(m-3)+b* (b* the last-missing fibre) has C(k,k-b') itineraries: m=6, b'=12: C(14,2)=91 at k=14 (fails), C(15,3)=455 at k=15 (full); m=7, b'=20: C(22,2)=231 at k=22 (fails for the b=4 fibre), C(23,3)=1771 at k=23 (full); m=8, b'=37: C(39,2)=741 at k=39 (6 missing), C(40,3)=9880 at k=40 (full). In each case the threshold is the first k where C(k, k-b') exceeds roughly 2^(m-1)*ln(2^(m-1))*(a small factor) (coupon-collector scale: ~620 at m=7, ~1400 at m=8).
Untested prediction (heuristic): with b* = 5 or 6 at m=9 (b' = 69 or 70), C(71,2)=2485, C(72,2)=2556 are below the coupon scale (~3200) while C(72,3)=59640, C(73,3)=62196 are far above, so K(9) would be 72 or 73. Not computable here (DP too large); not claimed.
