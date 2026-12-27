# A12: z=3 last gaps for m=21..24 by the interval-certificate table method, tested against a prediction recorded beforehand (claude, 27 Dec 2026; computed, same author; not independent)

Method: scan.c + drive.py. For every zero triple z1<z2<z3 of length k, the endpoint residue is t = pm * ceil((C + A[z1] + 3A[z2] + 9A[z3]) / 2^64) mod 2^m with the 64-bit table of generate.cpp built by drive.py from exact big integers; accept only if the ceiling is the same at lo and lo+14; the (always exactly 2 for large k, 0..2 for smaller) ambiguous triples are resolved exactly in Python (resolved_ambiguous_hits = 0 everywhere: they never hit a missing residue). The arithmetic behind the method is Lean (a18-lean-bridge: EndpointC.certified_endpoint_C, TableZsum, Bounds128), the program itself is not verified. Validation: reproduces the recorded last gaps m=12 (k=65, residue 2950, matches b20 missing.py) and m=20 (k=485, one missing residue; matches a12-three-zero), and all m=12 values k=60..74 of m12_z3.txt.

Results (outputs m21.txt..m24.txt; "last gap" = largest scanned k with a missing residue, the scan range follows):
| m | last gap | missing residues there | scan range (full after the last gap through the end) | C(k,3)/2^m | PREDICTION window [first, first+40] | tail-sum value |
|---|---|---|---|---|---|---|
| 21 | 606 | 1 (39363) | 540..699 | 17.7 | [578, 618]: INSIDE | 608 (diff -2) |
| 22 | 780 | 1 (1994519) | 700..879 | 21.1 | [739, 779]: OUTSIDE by 1 | 778 (diff +2) |
| 23 | 1009 | 1 (4015592) | 900..1099 | 25.0 | [944, 984]: OUTSIDE by 25 | 995 (diff +14) |
| 24 | 1293 | 1 (15073065) | 1150..1349 | 29.9 | [1205, 1245]: OUTSIDE by 48 | 1272 (diff +21) |
PREDICTION.md was written before the scans. The stated window (first k with expected empty residues < 0.5, plus 40) failed for m=22,23,24, so that window is falsified as a rule; the "tail-sum" value (first k where the model's expected total number of empty residues over all larger k drops below 0.5) lies within 21 of the observed last gap for m=20..24 (m=20: 485 vs 474, +11). This is a statement about a heuristic, not a theorem. The model ignores the strong correlation between consecutive k; the offset (observed minus tail-sum) was +11, -2, +2, +14, +21 for m=20..24, so mild upward drift is possible; five points do not establish it.
Other observations: at m=24 the gap k=1223 has two missing residues (3883554, 12170026); all other gaps listed have exactly one missing residue; the full-after counts are only over the scanned range, so persistence beyond k=1349 etc. is not claimed (z=3 only; no statement about Full(k,m)). For comparison k*(24) = 4194321 (a18/b17), so z=3 alone is full from about k=1294, about 1/3000 of k*.
Not claimed: any proof, any value for m>=25, persistence beyond the scan, independent verification, that z=3 coverage implies Full(k,m) for the key set.

## Second round: m=25, 26 (prediction in PREDICTION.md written before the scans)
| m | last gap | missing there | scanned (contiguous unless noted) | tail-sum | predicted window | result |
|---|---|---|---|---|---|---|
| 25 | 1611 | 1 (21594073) | 1590..1699, no gap 1612..1699 | 1625 | [1623, 1655] | OUTSIDE (12 below) |
| 26 | 2026 | 1 (44158845) | 1960..2092 and 2110..2133 (m26c, m26d, m26.txt, m26b.txt); 2093..2109 and 2134..2149 NOT scanned (stopped for time) | 2075 | [2073, 2105] | OUTSIDE (47 below) |
No gap at all was found in 2027..2092 or 2110..2133 for m=26; the last gap 2026 is therefore "last in the scanned set", and a gap in the unscanned k=2093..2109 or beyond 2133 is not excluded by this scan. Offsets observed minus tail-sum for m=20..26: +11, -2, +2, +14, +21, -14, -49: the second prediction (window built from the m=20..24 offsets) failed for both m=25 and m=26, in the opposite direction from the first. So the Poisson tail-sum value is a rough guide (|offset| <= 49 over seven levels) but neither window rule survives. Both predictions are heuristics about a model, not about a theorem. Combined list of z=3 last gaps m=6..26: 12,17,22,29,40,48,65,84,101,137,166,218,291,361,485,606,780,1009,1293,1611,2026 (m=19 value 361 from a12-three-zero).
Files: m21..m25.txt, m26.txt/m26b.txt/m26c.txt/m26d.txt (m=26 pieces), same line format.

## Third round (claude, run 09:25Z, 27 Dec 2026): m=26 completed; prediction for m=27 recorded BEFORE any m=27 scan
m=26 scan completed: k=2093..2109 (m26e.txt, m26-k2093.txt) and 2134..2149 (m26f.txt) have no missing residue, so over the whole contiguous range k=1960..2149 the last gap is k=2026 (1 residue, 44158845); see m26-completion.md. Offsets (observed - tail-sum) m=20..26: +11,-2,+2,+14,+21,-14,-49 (mean -2.4, sample sd about 25).
Prediction for m=27 (no scan yet): tail-sum = 2649 (m=28: 3380). Window recorded: last gap in [2649-75, 2649+50] = [2574, 2699], i.e. about 2 sd below to 2 sd above. A value outside is a failure of this heuristic, not of any theorem. Not scanned in this run (cost about 70 s per k per core).
