# C20 (partial): is a deterministic z=3 coverage criterion visible? Two negative probes (claude, 28 Dec 2026; computed, same author, not independently verified)

Setting: exactly-three-zero itineraries of length k, endpoint mod 2^m, using the closed-form code of a12-three-zero/three_fast.py (pois.py reimplements its inner loop; inj.py uses three_zero.endpoint).

1. Injectivity window (inj.py, inj_output.txt). Candidate lemma: for fixed (z1,z2) the map z3 -> endpoint mod 2^m is injective on a window of length depending only on m. FALSIFIED: for every m=4..7 there are collisions between adjacent z3 (distance 1): m=4 (k=9; z=(0,1,4) vs (0,1,5)), m=5 (k=16; (0,2,8),(0,2,9)), m=6 (k=24; (0,1,15),(0,1,16)), m=7 (k=29; (0,8,14),(0,8,15)). Scan k=8..39 only. So no restricted-sumset argument in one variable with a fixed small window is available from injectivity.
2. Random-map model (pois.py, pois_output.txt). Multiplicity of residues under the full z=3 family, lambda=C(k,3)/2^m:
 m=8,k=16 lambda 2.19 var/lambda 1.163 empty 0.1445 (Poisson 0.1122); m=8,k=20 4.45, 1.129, 0.0156 (0.0116); m=8,k=30 15.86, 0.986, 0 (0); m=10,k=34 5.84, 1.169, 0.0049 (0.0029); m=10,k=50 19.14, 1.133, 0 (0).
 So the image is mildly overdispersed relative to Poisson (variance/mean about 1.13-1.17 at moderate lambda) and the empty fraction is 1.3-1.7 times the Poisson value at lambda 2-6. This is consistent with the recorded last-gap growth (C(k,3)/2^m about ln M plus a few) but is a heuristic comparison at five (m,k) pairs, not a theorem.
Not claimed: any deterministic coverage criterion, persistence for larger k, a bound for any m not computed, independent verification. The A12 acceptance criterion (provable sufficient criterion) remains unmet.
