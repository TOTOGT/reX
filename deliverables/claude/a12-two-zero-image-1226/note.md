# A12 (finite part): exact image of exactly-two-zero itineraries mod 2^m, and its non-monotonicity in k

Status: computed (exact integers), formula verified against direct iteration for k=3..12 (all pairs) inside image.py; not Lean; same-author.
Setting: itineraries of length k with exactly two even steps at z1<z2 (b=k-2 odd steps); endpoint v(z1,z2) = D(z1,z2) 2^(-k) mod 3^b, D from c1b-two-zero/two-zero-note.md. Image := { v mod 2^m }. (This is the image of a single key class; the full-key question uses all zero counts in H(m).)

Results (image.py -> image_output.txt, scan.py -> scan_output.txt):
1. At the recorded threshold k*=d+c+1 the two-zero image alone is ALL of Z/2^m for m=6,7,8,9,10 (k*=22,39,71,136,264); multiplicities max 7,11,17,32,58 against the random-model mean pairs/M = 3.6, 5.8, 9.7, 17.9, 33.9. Coverage is within the balls-in-bins prediction M(1-exp(-pairs/M)) (e.g. m=6,k=22: 64 vs 62.3 expected).
2. NOT persistent in k (counterexample to 'full at k implies full at k+1 by two zeros alone'):
   m=6: full at k=22 but misses 2 residues at k=23, 1 at k=24 and 1 at k=25; full for k>=26 (scan k<90).
   m=5: gaps at k=8..14 (1 or 2 missing at 11..14); full for k>=15 up to 59 (note k*(5)=13, so the two-zero image is NOT full at k*(5)).
   m=7: gaps at k=25..33,35,36 (full at k=34); full for k>=37 up to 119. (k*(7)=39.)
   m=8: gaps at k=50..53 and again k=60 (full at k=54..59); full for k>=61 up to 109. (k*(8)=71.)
   So the last gap of the two-zero image lies below k* for m=7,8 and above it for m=5,6; no uniform relation to k* established. These exclude any argument of the form 'a single certified k for two zeros persists to larger k' without a lifting step, consistent with the queue's warning.
3. A deterministic restricted-sumset proof was not found; the data are compatible with a random-like image (Poisson tail), which suggests a proof must handle isolated missing residues (like the m=8, k=60 gap) by a different class of itineraries (3+ zeros), as the queue's two-proof-lane design already does.

Not claimed: anything for m>=11 here, any proof of coverage, any statement about the whole key set (other zero counts, other classes), or Lean.
