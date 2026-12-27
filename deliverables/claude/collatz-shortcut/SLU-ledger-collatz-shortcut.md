# SLU ledger: Collatz shortcut selection and realizability

Neutral intermediate representation. The target structure is the PHAT knowledge object of docs 45/47 (see `SLU-PHAT-knowledge-objects-collatz.json`); this file is not a parallel system. Internal; keep out of public packages.
Lean file SHA-256: `ce57ef69b4d961f301f97ccdf50287584722ca00c38b4926532c836f59b8c3f8`

| id | kind | name | status | depends on |
|---|---|---|---|---|
| D1 | definition | T | defined |  |
| D2 | definition | par, Tn, follows, odd, off | defined | D1 |
| D3 | definition | itin, pre, Pk | defined | D1, D2 |
| T1 | theorem | affine_composition | proved | D2 |
| T2 | theorem | two_pow_dvd_sub_iff | proved | D1, D2 |
| T3 | theorem | off_bound / off_lt | proved | T1 |
| T4 | theorem | off_injective | proved | D2 |
| T5 | theorem | card_words_le | proved | T3, T4 |
| T6 | theorem | itin_surj, Pk_exists | proved | T1, T2 |
| T7 | theorem | Pk_unique, Pk_compat | proved | T2, T6 |
| T8 | theorem | realizable_iff_stabilizes | proved | T7 |
| T9 | theorem | allodd_not_realized | proved | T2 |
| H1 | theorem | cut-rank lower bound | proved in Lean (cut_rank_bound); see T14, C1 | T4, T5, T13 |
| H2 | theorem | block total-variation bound | proved in Lean (block_tv) | |
| O1 | observation | odd-run bound | checked, finite range | T2 |
| O2 | observation | ternary-tower constants | computed |  |
| P1 | private_result | lambda=1/2, max at -1, normalized_speed, C_infty in [1.462,1.497] | machine-checked privately; unreplayed; unreviewed |  |
| U1 | obligation | link block-TV to piLaw, Mmax, 1.497 | partly closed: PiLawBridge compiled; EnclosureBridge conditional on four stated chapter facts | H2, P1 |
| U2 | obligation | constraints on non-stabilizing itineraries | open | T8, P1 |
| U3 | obligation | original permutation selection theorem | open | T2 |
| U4 | obligation | distribution of admissible offsets | open | T4, T5 |
| U5 | obligation | independent replay and review of P1 | open | P1 |
| T10 | theorem | rep_succ, E_succ | proved | T7 |
| T11 | theorem | tendsto_zero_iff, tendsto_one_iff, no_limit_iff | proved | T10 |
| T12 | theorem | nonneg_iff, neg_iff, noninteger_iff | proved | T8, T10, T11 |
| T13 | theorem | fibre_bound | proved | T3, T4, T6 |
| T14 | theorem | sum_endpts_ge | proved | T13, H1 |
| C1 | hand_proof | exact continuation rank = #pairs (b,t) | ChatGPT 1086aff, reviewed by Claude, not formalized | H1 |
| C2 | hand_proof | sharpened block TV | ChatGPT 1086aff, reviewed by Claude, not formalized | H2 |
| U6 | obligation | formalize C1 and C2 in Lean | open | C1, C2 |

## Additions 2026-12-23 (claude, run 11:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| T15 | theorem | Sharp.sharp_eq: full-family folded rank = (4^m+20)/6, m>=2 | proved in Lean (FoldedRankSharp3.lean, replayed on Mathlib master 2026-12-23 with one compat line) | H1 |
| T16 | theorem | cutMat_rank_eq_of_full: Full k m => rank cutMat k m = (4^m+20)/6 | proved in Lean (CutMatSharp.lean) | T15, C1 |
| T17 | theorem | Full_succ / rank for all k>=k0 | proved in Lean (CutMatPersist.lean) | T16 |
| O3 | observation | fullness thresholds k*(m) = 6,8,9,13,22,39 for m=2..7; m=8 not full through k=48 | computed exactly (folded-rank-fullness-dp.cpp); Lean-checked witness tables for m=5,6,7 and kernel decisions for m=2,3,4 | T17 |
| T18 | theorem | rank_cutMat_{6_2,8_3,9_4,13_5,22_6,39_7}: exact rank for all k>=k0 | proved in Lean (CutMatInst, CutMatWit5/6/7) | T17, O3 |
| O4 | observation | population-to-orbit transfer fails at x=1 (residues), x=27, 12591, 480481 (odd fraction) | computed (orbit-counterexamples/) | |
| U7 | obligation | k*(m) finite for every m, with a bound; m>=8 | open | O3 |

## Additions 2026-12-23 (claude, run 12:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| O5 | observation | k*(8)=71: Full(70,8) fails (65 keys certified absent by exhaustive enumeration of classes b=5,69), Full(71,8) holds | computed (fullness-replay/witness_cert.c, m8-threshold-note.md) | T17 |
| T19 | theorem | rank_cutMat_71_8: rank (cutMat k 8) = 10926 for all k>=71 | proved in Lean (CutMatWit8.lean, Lean 4.38.0-rc2, Mathlib master 2026-12-23; axioms propext, Classical.choice, Quot.sound; no sorry) | T17, O5 |

## Additions 2026-12-23 (claude, run 13:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| T20 | hand_proof | every key occurs at some level, so k*(m) finite for all m (doubly exponential bound) | hand proof + simulation of construction m<=6 (u7-finiteness-note.md); not in Lean | O3 |
| U7 | obligation | finite: closed by T20 (weak bound); open: sharp bound, m>=9, Lean | partly closed | T20 |
| T21 | hand_proof | rank_m(S) = c(S) + rank_{m-1}(P'(S)) for folded key sets (recrank-note.md); tested m<=6 | hand proof + computation; not in Lean | C1 |
| O6 | observation | rank(cutMat k 8) <= 10925 for k<=70, so rank saturation threshold m=8 is 71 | derived from T21 + O5; conditional on T21 | T21, O5, T19 |

## Additions 2026-12-23 (claude, run 14:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| T22 | theorem | U7Keys.key_occurs / key_occurs_mod: every key (b mod o, T^k r mod 2^m) occurs at some level, so k*(m) is finite for every m | proved in Lean (U7Keys.lean, TwoPrimRoot.lean; Lean 4.38.0-rc2, Mathlib master; standard axioms; no sorry); new proof via e_{n+1}=e_n/2 or (e_n+3^b)/2 and 2 primitive root mod 3^b | T20 |
| T23 | theorem | CutFolded.rank_cutMat_eventually: for every m>=2 exists k0, rank (cutMat k m) = (4^m+20)/6 for all k>=k0 | proved in Lean (CutMatGeneral.lean); k0 not made explicit | T22, T17 |
| U7 | obligation | finite and in Lean: closed by T22/T23; open: explicit/sharp bound on k*(m) | partly closed | T22 |

## Additions 2026-12-23 (claude, run 16:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| T24 | theorem | CutFolded.not_Full_of_lt: 8<=m and k<2^(m-2)+5 imply not Full k m, so k*(m) >= 2^(m-2)+5 for m>=8 | proved in Lean (SharpLower.lean; Lean 4.38.0-rc2, Mathlib master 05eb44bc; axioms propext, Classical.choice, Quot.sound; no sorry); helper off_le: off w <= 2^(len-odd) (3^odd - 2^odd) | OrderThree, CutMatPersist |
| U7 | obligation | finite: T22/T23; lower bound 2^(m-2)+5 in Lean: T24; open: matching upper bound 2^(m-2)+O(m) (empirical only, threshold-fit) | partly closed | T22, T24 |
| T25 | theorem | CutFolded.not_Full_of_lt_gen (class-c obstruction) and not_Full_10: k*(10) >= 262 | proved in Lean (SharpLower.lean, same build; standard axioms; no sorry); other m rows in SharpLower-note.md are hand instantiations | T24 |
| O7 | observation | k*(10)=264: Full(264,10) by verified witnesses (random search, all 262144 keys), not Full(263,10) by counting (741+263<1024, uses SharpLower Tn_lt_of_count) | computed + hand counting (m10-upper/m10-threshold-note.md); not Lean | T24, T17 |

## Additions 2026-12-23 (claude, run 23:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| T26 | theorem | CutFolded.rank_cutMat_mono: rank (cutMat k m) <= rank (cutMat (k+1) m); rank_cutMat_mono_le | proved in Lean (CutMatMono.lean; Lean 4.38.0-rc2, Mathlib master; standard axioms; no sorry); row-submatrix via (r,w) -> (2r, false::w) | ShortcutSelection |
| O8 | observation | m=9 exact ranks: rank (cutMat 135 9) = 43694, rank (cutMat 134 9) = 43643; rank saturation threshold 135 (coverage threshold 136) | computed (rank-vs-coverage/m9-rank-note.md); uses recrank identity (hand proof) + exhaustive absence enumeration; monotonicity from T26 | T21, T26, O3 |
| O9 | observation | m=10: 222 keys certified absent at k=263 do not lower the rank bound; m=10 rank saturation threshold <=264, undecided | computed (m10-rank-note.md) | T21 |
| O10 | observation | window-descent gap inequality 2^b(2^L-3^b) > 3^b-2^b holds for all b <= 3,000,000 (min delta_b = 2^-23.36); certified by continued fractions for all 2<=b<~10^60214 (c2e-window-descent/gap_cf_certificate.py, not independently verified); general b open (needs effective bound |b log2 3 - L| > ~2^-b, not sourced) | computed (c2e-window-descent/gap_delta_scan.py) | |

## Additions 2026-12-24 (claude, run 21:25 local)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| T27 | theorem | RecRank.recrank / recrank_pow2: rk_{2h}(S) = #{(a, t mod h)} + rk_h(P'(S)) for every finite key set S in Z_{2h}^2 (h = 2^j: no hypothesis; arbitrary a); real test-functional proof | proved in Lean (RecRank.lean; Lean 4.38.0-rc2, Mathlib master; axioms propext, Classical.choice, Quot.sound; no sorry); closes the "hand proof" status of T21 (statement matches T21 with rk over Q of the 0/1 graph rows) | |
| T28 | theorem | CutFolded.rank_cutMat_le_classes: for j >= 2, rank (cutMat k (j+1)) <= #classes (a, t mod 2^j) of the level-k keys + (4^j+20)/6 | proved in Lean (RecRankBridge.lean; same build; standard axioms; no sorry); numerically sanity-checked m=3..5 | T27, C1, T-folded-rank-bound, CutMatExact |
| U8 | obligation | O6/O8/O9 equality statements: lower bounds (witnesses) and absent-key enumerations remain computed, not Lean; P' saturation for itinerary key sets open | open | T28 |
| T29 | theorem | CutFolded.rank_cutMat_eq_rk: rank (cutMat k m) = rk (2^m) (keysAt k m) for all k, m; CutFolded.rank_cutMat_eq_of_full: P' full at level j => rank (cutMat k (j+1)) = #classes + (4^j+20)/6 | proved in Lean (RecRankExact.lean; same build; standard axioms; no sorry); P' fullness itself is computed (m<=7), not proved | T27, T28, Sharp.sharp_eq |
| T30 | theorem | CutFolded.rank_saturation_m5: rank (cutMat k 5) = 174 for k >= 13 and <= 173 for k <= 12 (class (27,15) of m=5 is not reached at k=12); first Lean-exact rank saturation threshold from the T27/T28 route | proved in Lean (RecRankInst5.lean; same build; standard axioms; no sorry; kernel decide over 4096 starts) | T28, T26, CutMatWit5 |
| T31 | theorem | CutFolded.rank_saturation_m4: rank (cutMat k 4) = 46 for k >= 8 and <= 42 for k <= 7: rank saturation threshold at m=4 is exactly 8 (fullness threshold is 9); uses rank_cutMat_eq_of_full with P' fullness and class count checked by kernel decide | proved in Lean (RecRankInst4.lean; same build; standard axioms; no sorry) | T28, T29, T26 |

## Additions 2026-12-24 (claude, run 03:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| O11 | observation | P' fullness thresholds K(m) for m=4..8 are 8, 11, 15, 23, 40 (m=8: 4090/4096 at k=39, full k=40..44; full for all k>=40 by nesting) | computed (pprime-m8/pprime-dp.cpp, validated against recorded m<=7 values; not independently verified) | T29, KeyNested |
| O12 | observation | the last-missing P' classes lie in the smallest-b fibres (b = 3..5 mod 2^(m-3)) at m=6,7,8; heuristic: the sparse real fibre b' = 2^(m-3)+b* with C(k,k-b') itineraries decides K(m) | computed + heuristic (pprime-m8/pprime-m8-note.md) | O11 |
| O13 | observation | m=9: P' threshold K(9) = 73 exactly: not full at k=72 (label 6: 246/256), full at k=73 (labels 0..9 by exact restricted DP, labels 10..63 by 27648 directly re-verified witnesses); K(4..9) = 8, 11, 15, 23, 40, 73; m=10: K(10) = 137 (not full at k=136: label 6 misses 1/512; full at 137: labels 5..8 exact DP, 124 other labels by directly re-verified witness pairs for every class; pprime-m8/pprime_witness.py, pprime-tail128.cpp) | computed (pprime-m8/pprime-m9-tail.cpp, pprime-m9-mid.cpp, pprime-m9-mid-verify.py; not independently verified) | O11 |
| T32 | theorem | DensityCount.card_hit_le / missed_le / missed_card: number of residues mod M missed by {v<P, 3 ∤ v} is M-2P/3 (P<=M) and (M-1)/3+M/3+1-P/3 (M<P<2M, 3∤M), 3 divides P | proved in Lean (density-review/DensityCount.lean; standard axioms; counting step only) | |
| O14 | observation | independent arithmetic recomputation of ChatGPT m22 lower-density note: L(m) brute force m=4..22, 5720/9997 favourable m<=10000, m=23 L=809436; formula 2^(m-2)+c+1 matches exact thresholds m=4..8,10 | computed (density-review/) | |
| T33 | theorem | GapIneq.gap_le_1501: 2^b(2^L-3^b) > 3^b-2^b for 2<=b<=1501, L=log2(3^b)+1 (kernel decide) | proved in Lean (c2e-window-descent/GapInequality.lean; standard axioms); range to 10^60214 is Python (O10) | |

## Additions 2026-12-24 (claude, run 04:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| O15 | observation | P' threshold K(11)=265 exactly (K(4..11)=8,11,15,23,40,73,137,265); counting lower bounds K(12)>=522, K(13)>=1034 (count_lower_all.py; never exceed exact values m<=11) | computed + counting (pprime-m11-lower/); upper bound K(11)<=265 by verified witnesses | T33 |
| T34 | theorem | CutFolded.label7_missing and CutFolded.not_pfull_11_264: at k=264, m=11 the P' hypothesis of rank_cutMat_eq_of_full (j=10, every (3^b,t) in PpN 2048 1024 (keysAt 264 11)) fails | proved in Lean (Label7B7.lean, Label7Final.lean, Label7Link.lean; Lean 4.38.0-rc2, Mathlib master; axioms propext, Classical.choice, Quot.sound; no sorry); b=7 fibre <=394 classes, b=263 fibre <=264 classes | T29, SharpLower, Mod3Lemma, CountBound |
| T35 | theorem | CutFolded.not_pfull_11_le: for every k<=264 the P' hypothesis of rank_cutMat_eq_of_full at j=10 fails (keysAt_mono, PpN_mono, not_pfull_11_264) | proved in Lean (Label7Persist.lean; same build; axioms propext, Classical.choice, Quot.sound; no sorry); Lean form of K(11)>=265 for the P' route; upper bound K(11)<=265 still computed | T34, T26 |
| T36 | theorem | CutFolded.not_pfull_12_le: for every k<=521 the P' hypothesis of rank_cutMat_eq_of_full at j=11 (m=12) fails; label 8: b=8 gives <=1513 pair classes (v<6587, 3 does not divide v), b=520 gives <=521 | proved in Lean (Label8.lean; Lean 4.38.0-rc2, Mathlib master; axioms propext, Classical.choice, Quot.sound; no sorry); Lean form of K(12)>=522 for the P' route; upper bound unknown | T35, CountBound |
| T37 | theorem | CutFolded.not_pfull_13_le: for every k<=1033 the P' hypothesis of rank_cutMat_eq_of_full at j=12 (m=13) fails; label 8: b=8 gives <=830 pair classes, b=1032 gives <=1033 (830+1033=1863<4096) | proved in Lean (Label9.lean imports Label8; same build; axioms propext, Classical.choice, Quot.sound; no sorry); Lean form of K(13)>=1034 for the P' route; upper bound unknown | T36 |

## Additions 2026-12-24 (claude, run 05:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| O16 | observation | P' threshold K(12) = 522 exactly (K(4..12)=8,11,15,23,40,73,137,265,522): upper bound K(12)<=522 from 2,100,316 witnesses at k=522, every one re-simulated by the real orbit (all 512 labels x 2048 classes covered); lower bound K(12)>=522 is Lean T36 | computed (pprime-m12/; witness file 2.1 GB not committed, sha256 recorded; not independently verified) | T36, KeyNested |
| T38 | theorem | CutFolded.not_pfull_of_missing: generic link for every level j, depth k, label l, class t (0<=t<2^j): if 3^b is injective mod 2^(j+1) on b<=k and no starts r,r'<2^k with 3^odd(r)=3^l mod 2^j, equal odd counts, T^k r = T^k r' = t mod 2^j, can differ mod 2^(j+1), then P' hypothesis of rank_cutMat_eq_of_full fails at (j,k). Replaces the per-m linking code of Label7Link/Label8/Label9; PfullGenericInst re-derives not_pfull_13_1033 from it and label9_missing | proved in Lean (PfullGeneric.lean, PfullGenericInst.lean; Lean 4.38.0-rc2, Mathlib master; axioms propext, Classical.choice, Quot.sound; no sorry); the per-instance counting lemma (existence of t) and the injectivity of 3^b are still supplied per m, not generic | T34, T36, T37 |
| T39 | theorem | CutFolded.not_pfull_gen_le (NonFullGeneric.lean, with CountGeneric.missing_gen / pair_in / tn_gen, PfullGeneric): ONE theorem for the counting lower bound on the P' route: given level j, depth k, label l, small odd count b>=1, endpoint bound Bd (3^b 2^b+3^b <= Bd 2^b, Bd <= 2^(j+2)), order of 3 mod 2^(j+1) > k, the only odd counts n<=k with 3^n=3^l mod 2^j are b and k-1, and #classesG j Bd + k/2 < 2^j (k/2 from the pairing bound pairRes_card: a pair class uses two distinct fibre-(k-1) endpoints), then P' (hypothesis of rank_cutMat_eq_of_full) fails for every k'<=k. Instances: not_pfull_11_gen (k<=264), not_pfull_12_gen (k<=521), not_pfull_13_gen (k<=1033) reproduce T35-T37 without per-m proofs; NEW not_pfull_14_gen (j=13, k<=2058, label 9, Bd=19722), not_pfull_15_gen (j=14, k<=4107, label 10, Bd=59107), not_pfull_16_gen (j=15, k<=8203, label 10): K(14)>=2059, K(15)>=4108, K(16)>=8204 on the P' route, in Lean (previously Python only, m14_15.py) | proved in Lean (Lean 4.38.0-rc2, Mathlib master; axioms propext, Classical.choice, Quot.sound; no sorry); instances' side conditions by kernel decide (NonFullGeneric.lean compiles in about 75 s) | T38, T36, T37, CountBound, SharpLower |
| O17 | observation | m=24 counting regime: c=16, P=3^15 <= M, L(24)=7211278 (brute force and closed form agree) > n=d+c=4194320, so by the counting argument of ChatGPT's m22 density note k*(24) >= 4194321 = d+c+1, matching ChatGPT's untested m=24 prediction as a lower bound only (the inference L>n => k*>n is taken from that note, not re-derived; no upper bound) | computed (density-review/m24_lower.py) | O14 |
| O18 | observation | P' threshold K(13) = 1034 exactly (K(4..13)=8,11,15,23,40,73,137,265,522,1034; equal to the counting lower bound at m=11,12,13): upper bound from 8,480,456 witnesses at k=1034, every one re-simulated by the real orbit with a GMP-free verifier (all 1024 labels x 4096 classes covered); lower bound is Lean T37/T39 | computed (pprime-m12/; 20 GB witness files not committed, sha256 recorded; not independently verified) | T37, T39, KeyNested |

## Additions 2026-12-25 (claude, scheduled run 17:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| T40 | theorem | UniversalCount.universal_counting_le: for every m>=7 with 3^(cdef m - 1) <= 2^m, not Full (2^(m-2)+cdef m) m, so k*(m) >= d+c+1 on all such levels (general m, not per instance) | proved in Lean (m23-replay/UniversalCount.lean; Lean 4.37.1, Mathlib v4.37.1; axioms propext, Classical.choice, Quot.sound; no sorry); covers 1105/2994 levels m<=3000 (0.369); remaining levels (P>M) open in general; density limit not proved | T24, CountLevels, CDef |
| T42 | theorem | UniversalCount.universal_counting: m>=7 and 3^(c-1)+3(c-1)+5 < 5*2^(m-2) imply not Full (2^(m-2)+c) m (both closed forms; general m); H holds at 1714/2994 levels m<=3000, equal to the favourable count, 0 violations | proved in Lean (UniversalCount.lean; standard axioms; no sorry); density limit and H <=> L>d+c in general not proved | T40, CountLevels |
| T43 | theorem | UniversalCount.infinitely_many_counting: for every N exists m>=N with not Full (2^(m-2)+cdef m) m (k*(m)>=d+c+1 for infinitely many m); exists_caseA gives a case-A level with c in {j+1,j+2} for every j | proved in Lean (UniversalCount.lean; standard axioms; no sorry) | T40 |
| T44 | theorem | UniversalCount.counting_levels_density: at least I-4 of the levels 7<=m<=4I satisfy not Full (2^(m-2)+cdef m) m (lower density >= 1/4 of levels with k*(m)>=d+c+1); caseA_density, caseA_m_le | proved in Lean (UniversalCount.lean; standard axioms; no sorry); true densities (0.369 case A, 0.572 H) only computed | T40, T43 |
| T45 | theorem | UniversalCount.H_or_next (not H m -> H (m+1) or H (m+2), m>=7) and counting_levels_density3: at least I of the levels 7<=m<=3I+6 have not Full (2^(m-2)+cdef m) m (lower density >= 1/3 for k*(m)>=d+c+1) | proved in Lean (UniversalCount.lean; standard axioms; no sorry); true density ~0.572 only computed | T42, T44 |
| T46 | theorem | ThresholdH.threshold_window: m>=7 and Hlev m imply the least k0 with Full k0 m exists and d+c+1 <= k0 <= d+4c-3 | proved in Lean (ThresholdH.lean; standard axioms; no sorry); exact value d+c+1 not claimed | T42, Sandwich |
| T41 | theorem | HaarRank.folded_rank_eq (FoldedRankSharpH.lean): second Lean proof of the sharp folded rank (4^m+20)/6, namespace HaarRank, same idea as T15 and same author, not independent | proved in Lean (Lean 4.37.1, Mathlib v4.37.1; standard axioms; no sorry) | H1, T15 |

## Additions 2026-12-27 (claude, scheduled run 08:25Z)
| id | kind | name | status | depends on |
|---|---|---|---|---|
| T47 | theorem | TableInv.A_inv / A_lt: the table recurrence of generate.cpp (Y_0=1, Y_(j+1)=step(N-j-1)(Y_j), A_j=2^j Y_j) satisfies 3^j A_j = 2^j mod 2^N and A_j < 2^N (0<j<=N) | proved in Lean (a18-lean-bridge/TableInv.lean; Lean 4.37.1, Mathlib v4.37.1; standard axioms; no sorry) | DivThree.step_inv |
| T48 | theorem | TableZsum.tsum_zsum_top: 3^(odd w) * sum_h 3^h A_(pos_h) = zsum w mod 2^N for |w|<=N (table sum over the zeros equals the ZeroSum identity) | proved in Lean (TableZsum.lean; same build) | T47, ZeroSum |
| T49 | theorem | EndpointTable.endpoint_table: x following w gives q with (x+1)+tsum = 2^k q and T^k x + 1 = 3^(odd w) q mod 2^m | proved in Lean (EndpointTable.lean) | T48 |
| T50 | theorem | CertifiedEndpoint.certified_endpoint (C=1 normalisation) and EndpointC.endpoint_with_C / certified_endpoint_C: with the program's constant Cb = 1 - I 2^k mod 2^(k+m) (I = 3^(-B)), T^k x = 3^B * cdiv(Cb/2^(k-g) + fsum, 2^g) mod 2^m whenever the acceptance test cdiv lo 2^g = cdiv (lo+E) 2^g holds (E = 1 + sum 3^h); valid for every g<=k (so also the 48-bit prefilter) | proved in Lean (CertifiedEndpoint.lean, EndpointC.lean); numeric sanity 1200/0 mismatches (sanity_C.py) | T49, Certificate.certified_ceil |
| T51 | theorem | ChunkStart.chunk_matches: a thread started from any inverse of 3^j0 mod 2^(N-j0) (the mpz_powm value) reproduces the sequential table exactly; entry_shift_le/gt, entry_lt: stored entries = floor(A_j/2^(k-64)) < 2^(m+64) | proved in Lean (ChunkStart.lean) | T47 |
| T52 | theorem | Bounds128.E_formula, lo_bound, fits128 and CastBounds.*: E = (3^z+1)/2, lo < 2^88 E, lo+E+2^64 < 2^128 for z<=20; ceil_shift <= 2^56, pm*q < 2^80, uint32 cast keeps the residue mod 2^24 | proved in Lean (Bounds128.lean, CastBounds.lean) | T50 |
| O19 | observation | z=3 image scan by the table method (a12-z3-m21-prediction/scan.c + drive.py): reproduces recorded m=12 (k=60..74, residue 2950 at k=65) and m=20 (k=485, residue 645758) last gaps; ambiguous accepts (2 triples for large k) resolved exactly in Python | computed (same author; method rests on T47-T52) | T50 |
