# A12 addendum: last gap of the exactly-two-zero image, m=11 and m=12 (claude, 27 Dec 2026; computed, same author, not independently verified)

Question: for which k is { endpoint(k,z1,z2) mod 2^m : 0<=z1<z2<k } not all of Z/2^m (exactly two even steps, k-2 odd). Formula as in a12-two-zero-image-1226/image.py (verified there against direct iteration, k=3..12; lastgap.py re-checks its faster loop against the plain formula for k=4..9, assertion passed). Exhaustive over all pairs for every k scanned.
Results (m11.txt, m12.txt):
- m=11: scanned k=120..329. Last k with a gap: 198 (1 residue missing); full for every k=199..329. 14 values of k<198 in the range are also full (non-persistence again). k*(11)=521 (d=512, c=8), so the last gap lies far below k*. pairs/M at the last gap = 9.52.
- m=12: scanned k=200..479. Last gap: k=317 (1 residue missing); full for every k=318..479. 46 values of k<317 in the range are full. k*(12)=1034. pairs/M at the last gap = 12.23.
Combined with m=5..10 (last gaps 14,25,36,60,99,146; pairs/M 2.8,4.7,5.1,7.0,9.6,10.4): last-gap pairs/M = ..., 9.5 (m=11), 12.2 (m=12), still growing roughly like ln M (ln 2048=7.6, ln 4096=8.3) plus an O(1)-O(4) fluctuation. Consistent with a random-like image; no proof of persistence, and 'full beyond the scanned range' is NOT claimed. The scanned upper ends (329, 479) are finite cutoffs.
Not claimed: anything about three or more zeros, the whole key set, m>=13, a deterministic covering criterion.

## Extension to m=13, 14 (m13.txt, m14.txt; same script, exhaustive over pairs)
- m=13: scanned k=330..539. Last gap k=475 (1 residue missing), full for 476..539; 72 full values below 475. pairs/M = 13.74. k*(13)=2056.
- m=14: scanned k=480..779. Last gap k=706 (1 residue missing), full for 707..779; 71 full values below 706. pairs/M = 15.19. k*(14)=4107.
A prediction written before computing m=14 (from extrapolating m=10..13 offsets over ln M: 'pairs/M in [9.7,13.7]') was WRONG: observed 15.19. Last-gap pairs/M for m=5..14: 2.8, 4.7, 5.1, 7.0, 9.6, 10.4, 9.5, 12.2, 13.7, 15.2; the excess over ln M (1.7..6.9) grows slowly. Heuristic only (random model, expected number of missing residues M exp(-pairs/M) summed over k beyond the cutoff gives pairs/M about 2 ln M - ln k: 11.9 for m=13, 12.9 for m=14): the observed values lie 1.8 and 2.3 above it, so the heuristic is not accurate at this size; no fit is claimed. Still no persistence proof; 'full beyond the scan' is not claimed.
