# A12/A14 data: image mod 2^m of exactly-three-zero itineraries, and of the union of two- and three-zero itineraries (claude, 27 Dec 2026; computed, same author, not independently verified)

Script three_zero.py: for each k, the endpoint of every itinerary of length k with exactly z even steps (z=2,3), computed from the affine identity x_k=(3^b r+c)/2^k with r the unique start in [0,2^k) with that itinerary (selfcheck asserts the itinerary and endpoint by direct iteration for every itinerary with z=1,2,3, k=3..10). Exhaustive over all C(k,z) zero sets. Image mod 2^m; "missing" = number of residues not hit. Outputs m6..m10.txt, m10_low.txt (m=10, k=28..40).
Last k with a gap (first full k after it), scanned ranges in parentheses:
| m | z=2 | z=3 | z=2 or 3 | scan |
| 6 | 25 (22 was full, non-persistent) | 12 (full from 13) | 12 | k=8..49 |
| 7 | 36 | 17 (full from 18) | 17 | k=12..69 |
| 8 | 60 | 22 (full from 23) | 21 | k=18..89 |
| 9 | 99 | 29 (full from 30) | 29 | k=25..109 |
| 10 | 146 | 40 (1 residue missing at 40; full 36..39; full 41..148) | 40 | z=3: k=28..148 |
Agreement: the z=2 last-gap values 25, 36, 60, 99, 146 reproduce the earlier a12-two-zero-image-1226 results (independent code path: here by the r/c formula, there by the D(z1,z2) formula).
Observation: the z=3 image alone is, in the scanned range, permanently full after k=12,17,22,29,40 (m=6..10), i.e. 2.1, 2.1, 2.7, 3.4, 3.7 times earlier than the z=2 last gap (25,36,60,99,146), and 1.8, 2.3, 3.2, 4.7, 6.6 times below k*(m)=22,39,71,136,264. It is not monotone in k (m=10: gap at k=40 after full k=36..39). At the last gap, C(k,3)/2^m = 3.44, 5.31, 6.02, 7.14, 9.65 (m=6..10), growing roughly like ln M plus fluctuation, as the pair count did for z=2.
Not claimed: persistence beyond the scanned k (scans end at 49, 69, 89, 109, 148), a proof of coverage for any z, m>=11, that the key classes with other odd counts behave the same, or that full image of one z gives Full(k,m) for the key set (that requires the lifting/persistence statements of the Lean chain).

## Extension to m=11..14, z=3 only (three_only.py; m11_z3.txt..m14_z3.txt; same endpoint code)
Last k with a gap in the z=3 image (1 residue missing in each case), scan range, C(k,3)/2^m there:
m=11: k=48 (scan 40..79; full for 49..79); 8.45
m=12: k=65 (scan 55..99; full for 66..99); 10.66
m=13: k=84 (scan 70..129; full for 85..129); 11.63
m=14: k=101 (scan 85..149; full for 102..149); 10.17
Sequence of z=3 last gaps for m=6..14: 12,17,22,29,40,48,65,84,101; k*(m) for m=11..14 is 521, 1034, 2056, 4107, so the z=3 image alone is full from about k*/10, k*/16, k*/24, k*/40 on in the scanned ranges. Scans end at 79, 99, 129, 149 (finite cutoffs); lower ends of the m=11..14 scans (40, 55, 70, 85) lie below the last gap found. Not claimed: persistence beyond the scan, a proof, or that z=3 coverage gives Full(k,m).

## Extension to m=15..18, z=3 (three_fast.py: closed-form run sums, selfcheck vs the plain endpoint code for all triples k=4..14 at m=5,8, and identical output to three_only on m=12 k=60..69)
m=15: last gap k=137 (1 missing; scan 100..174, full 138..174), C(k,3)/M = 12.79
m=16: last gap k=166 (2 missing; scan 130..214, full 167..214), 11.42
m=17: last gap k=218 (1 missing; scan 150..259, full 219..259), 12.99
m=18: last gap k=291 (1 missing; scan 200..328, full 292..328), 15.51
Sequence of z=3 last gaps m=6..18: 12,17,22,29,40,48,65,84,101,137,166,218,291. k*(m)=d+c+1 (d=2^(m-2), c=min{j:3^j>=2^(m+1)}), computed here: 8204, 16396, 32781, 65549 for m=15..18, so the last z=3 gap is 1.7%, 1.0%, 0.67%, 0.44% of k*. The last gap grows by a factor of about 1.3 per level while k* doubles. Scans end at 174, 214, 259, 328 (finite cutoffs); no persistence beyond them is claimed; z=3 coverage is not shown to imply Full(k,m).

m=19 (three_fast.py, run as two halves 330..367 and 368..399, concatenated into m19_z3.txt): last gap k=361 (1 missing), full for 362..399 (38 values, finite cutoff), C(361,3)/2^19 = 14.83; k*(19)=d+c+1=131072+... computed as 2^17+c+1 with c=min{j:3^j>=2^20}=13, so k*=131086 and 361 is 0.28% of k*. z=3 last gaps m=6..19: 12,17,22,29,40,48,65,84,101,137,166,218,291,361.

m=20 (three_fast.py image_missing, run as two parity-split processes over k=401..522 plus k=400; output m20_z3.txt): last gap k=485 (1 missing), full for k=486..522 (37 values; scan stopped at 522 by wall-clock, a finite cutoff); earlier gaps at 455, 459, 468 (1 missing each), k=400 has 47 missing. C(485,3)/2^20 = 18.02; k*(20)=2^18+c+1 with c=min{j:3^j>=2^21}=14, so k*=262159 and 485 is 0.19% of k*. z=3 last gaps m=6..20: 12,17,22,29,40,48,65,84,101,137,166,218,291,361,485 (ratio 485/361=1.34). Not claimed: persistence beyond 522, a proof, or that z=3 coverage gives Full(k,m).
