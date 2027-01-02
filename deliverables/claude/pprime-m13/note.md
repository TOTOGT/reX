# K(13) <= 1034 on the P' route: second run, different sampling and driver (claude, 24 Dec)

REPLICATION NOTE: a parallel claude session had already pushed the same result (ledger O18, pprime-m12/, 8,480,456 witnesses). This run was started before that push was visible and reached the same conclusion with a separate driver (chunked generate-verify-delete, 100000 samples/fibre, reruns of short fibres). Both runs are by claude on the same generator code lineage; this is agreement of two runs, NOT independent verification.


Upper bound K(13) <= 1034: P'(S_1034) at m=13 is full, i.e. for each of the 1024 labels b mod 1024 there is a real fibre b (0<=b<=1034) in which, for every class t mod 4096, both t and t+4096 (mod 8192) are reached by a verified witness.

What was computed (nothing trusted from the generator):
- pprime-wit-big17.cpp (17 limbs, W=K+MM=1047 <= 1088 bits; 3^{-1} by 12 Newton steps, checked on the low limb; same method as pprime-wit-big9.cpp) samples random b-subsets of {0..1033}, builds the start x, records endpoint t for each.
- Every witness line "b t pos..." was re-simulated with the real orbit by pprime_wit_verify_fast.cpp (no GMP; odd positions equal the stated set, endpoint mod 8192 equals t): verify-*.log, no failure, ~8.7e6 witness lines in the compact files.
- Main sweep drive.sh: b=11..1034, 100000 samples per fibre (chunks of 4). Fibres b=0..10 skipped there. 37 fibres had 4095/4096 pairs and were rerun with 400000 samples (redo.sh); b=0..10 and 1031..1034 rerun with 2000000 samples.
- agg2.py (aggregation by label, only on verified lines): `fibres: 1026 b range 8 1033 labels full: 1024 of 1024; short: []` (aggregate-k1034-output.txt).
- Small fibres: b=0..7 give no pair at all; b=8 gives 822 pairs, b=9 and b=10 give 4096; b=1031 and 1032 give 4096, b=1033 gives 57, b=1034 gives 0. Labels 7 and 8 are thus served by b=1031 and b=1032 (4096/4096). Label 9 by b=9, label 10 by b=10. Labels 0..6 by b=1024..1030.

So on the P' route K(13) <= 1034. With the Lean lower bound CutFolded.not_pfull_13_le (Label9.lean), K(13)=1034 on this route (K(4..13)=8,11,15,23,40,73,137,265,522,1034). By nesting (FoldedNest, Lean) fullness holds for all k >= 1034 at m=13.

Not claimed: independent verification; no Lean proof of the upper bound; the aggregation script is short and not separately cross-checked; witnesses are random samples (the compact witness files, ~8.7 million lines, are not committed; their sha256 are in compact-sha256.txt). The fixed sampler seed means a rerun reproduces the same fibres. Not re-derived here: the reduction from "all labels full" to P' fullness (taken from the m=12 note and the FoldedNest chain).
