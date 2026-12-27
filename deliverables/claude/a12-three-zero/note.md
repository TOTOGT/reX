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
