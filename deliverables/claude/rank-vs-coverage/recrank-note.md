# Exact recursive rank of a folded key set, and the m=8 rank saturation threshold

Status: hand proof of the identity below (not formalized in Lean, not independently reviewed), tested by computation; consequences for m=8 are conditional on that proof and on the exhaustive absence enumeration (absent70.cpp, my own code, replayed only by me).

## Setting
Q = 2^m, H = {3^b mod Q}. A key is (a,t), a in H, t in Z_Q. Its row is the 0/1 vector of the graph {(x, ax+t)} in Z_Q x Z_Q. For a set S of keys, rank_m(S) = dimension of the span of its rows (= rank(cutMat k m) when S is the key set at level k, by CutMatExact). Rank over Q = rank over C.

## Identity
Let h = Q/2. Put c(S) = #{(a, t mod h) : (a,t) in S} and P'(S) = {(a mod h, t mod h) : (a,t) in S and (a,t+h) in S, t < h} (a set of keys at level m-1). Then

    rank_m(S) = c(S) + rank_{m-1}(P'(S)),     rank_0 = 1 on the single key (1,0).

## Proof
Apply the DFT on Z_Q x Z_Q to the columns (an invertible change of basis, rank unchanged). The column indexed (u,xi) becomes the function on S: (a,t) -> 1[u = -a*xi mod Q] * e(xi t/Q). So rank_m(S) = dim of the span of these functions on S.
1. xi even (including 0): the function depends only on (a mod h, t mod h), and as (u,xi) varies these are exactly the level m-1 column functions. So this span V1 consists of g o pi, pi: S -> S' = image in level m-1, g in the level m-1 column space W; dim V1 = rank_{m-1}(S').
2. xi odd: the function is supported on the single fibre a = -u/xi, and is a character with e(xi(t+h)/Q) = -e(xi t/Q). The odd characters span all antiperiodic functions on Z_Q (dimension h). So V0 = sum over a of {f on T_a = {t : (a,t) in S} : f(t+h) = -f(t) whenever both t, t+h in T_a}, and dim V0 = c(S).
3. V0 intersect V1. If f = g o pi in V0 then at a paired point (both t and t+h present in fibre a) f(t) = f(t+h) (same image) and f(t+h) = -f(t), so f = 0 there, hence g = 0 on the image point. Conversely any g in W with g = 0 on P' gives g o pi in V0 (paired points get 0, unpaired points are unconstrained). So V0 intersect V1 is isomorphic to {g in W|_{S'} : g|_{P'} = 0}, of dimension rank_{m-1}(S') - rank_{m-1}(P') (the restriction of W to rows P' is the column space of the submatrix with rows P').
4. dim(V0 + V1) = c + rank(S') - (rank(S') - rank(P')) = c + rank_{m-1}(P'). QED.

Consistency: full S gives P' = full level m-1 set and rank_m = rank_{m-1} + 2^(2m-3), i.e. (4^m+20)/6.

## Tests (recrank.py, recrank_real.py)
- Against direct exact rank (mod prime 2147483629) of the 0/1 matrices on random key subsets, m=1..5, densities 0.05..1: 0 mismatches. Full sets give 2,6,14,46,174 for m=1..5 (formula for m>=2).
- Real key sets (all r<2^k enumerated), agreement with the rankcov.cpp Gram ranks: m=5 k=12 -> 173, k=13 -> 174; m=6 k=20 -> 679, k=21 -> 686, k=22 -> 686.

## Consequence for m=8
Full m=8 key set: 10926. Remove the 65 keys of class a = 3^5 mod 256 shown absent at k=70 (m8-replay-note.md): rank 10925 (recrank_m8.py; c = 8191 because exactly the top-level class (5,126) is empty, and P' is the full level-7 set). The rank is monotone in S, so rank(cutMat k 8) <= 10925 for every k <= 70 whether or not the other keys are present. With rank(cutMat k 8) = 10926 for k >= 71 (CutMatWit8, Lean), the rank saturation threshold for m=8 is exactly 71 (= the coverage threshold; no gap at m=8, unlike m=6,7). This is the "prediction" of the earlier m=8 note, now derived rather than guessed.

Not claimed: Lean proof of the identity; the empirical top-level law for other (m,k) beyond what the identity gives; the m=8 threshold beyond the stated conditions.

## Addendum: tests on all rankcov.cpp key sets (dumpkeys.cpp = same DP, prints the keys; recrank_dump.py)
Recursive rank equals the rankcov mod-p Gram rank in every one of the 15 recorded cases: m=5 k=10,11,12,13 (154,164,173,174); m=6 k=17..22 (597,627,656,679,686,686); m=7 k=36,37,38,39 (2693,2724,2734,2734). Since the Gram values were only lower bounds over Q (mod p), the identity (if its proof is accepted) turns those into exact ranks, including the deficiencies below saturation.

## What the identity says about the earlier empirical law (recrank_levels.py)
Unrolling, rank_m(S) = sum over levels l of c_l, where S_m = S and S_{l-1} = P'(S_l). Deficiency from the target = sum over levels of (number of missing top-level classes of S_l). On every recorded key set (m=5 k=10,12; m=6 k=20,21; m=7 k=36,37,38) all of the deficiency sits at the TOP level (e.g. m=7 k=36: 2007 of 2048 classes, 41 missing; all lower levels full). The earlier "law" (deficiency = missing top-level classes) is therefore equivalent to: P'(S) is rank-saturated at level m-1. In the data P' is the entire level m-1 key set in 5 of 6 cases (m=7 k=36,37,38: 1024/1024; m=6 k=20: 256/256; m=5 k=12: 64/64) and 62 of 64 at m=5 k=10 (still saturated). This also answers the "open" question in note.md of why the last missing rows are redundant: a missing key whose partner t+-Q/2 in the same fibre is present costs nothing at the top level (its class is still hit), and at level m-1 the pair-based set P' is still full. Proving that P' is saturated for itinerary key sets (rather than observing it) is still open.

## Addendum 2: further agreement with the Gram rank (rankcov mod p, run fresh this wake-up)
m=7: k=24,26,28,30,32,33,34,35 give 1933, 2062, 2193, 2322, 2454, 2518, 2577, 2639; m=6: k=11,13,14,15,16 give 360, 460, 501, 537, 568. Recursive rank equals the Gram rank in all 13 cases (so 28 real key sets in total with the previous addendum). Still no mismatch anywhere.

## Addendum 3: when is P' the full level m-1 key set? (computed, key sets from dumpkeys)
|P'(S_k(m))| reaches the full level m-1 set (and stays there up to the largest k tried) at: m=4 k=8; m=5 k=11; m=6 k=15; m=7 k=23 (counts below: m=7 k=18..22: 736, 801, 871, 945, 1006 of 1024; m=6 k=11..14: 148, 188, 220, 248 of 256). These thresholds (8, 11, 15, 23) are well below the all-key coverage thresholds (9, 13, 22, 39) and below the observed rank saturation (m=5 k=13, m=6 k=21, m=7 k=38). So at m<=7 the binding condition for rank saturation is the top-level one (every class (a, t mod Q/2) hit), as the identity predicts; for k at or above the P' threshold, rank_m = (4^(m-1)+20)/6 + c exactly. No proof that this persists for m>=8 (at m=8 k=70 it does: P' is the full level-7 set when only the 65 class-5 keys are removed). Observation only; k-values beyond those listed were not tested.
