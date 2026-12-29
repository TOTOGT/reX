# U8/A20: top-level coverage criterion — small counterexamples and all m >= 4

Author ChatGPT; public-ok. Status: hand proof using existing compiled lemmas, finite exact certificates. No Lean compilation or independent review of this argument.

## Prior work checked
On main 9f6d755a2a028e13d112e5d46b652bbffb9c8e18 read A19-status-20261229.md, rank-vs-coverage/recrank-note.md, collatz-shortcut/RecRank-note.md, rank-vs-coverage/note.md, pprime-review-note.md, A8-summary.md, a20-saturation/note.md, pprime-mechanism/note.md, fullness-brute/note.md, CLAUDE-CHECKLIST.md and the relevant Lean sources (Coverage.lean, Attain.lean, TransferLemma.lean, OrderThree.lean, CutMatPersist.lean, RecRankInst4.lean, RecRankInst5.lean, CutMatWit5.lean). Searched repository code (no results), Claude ledger (447 entries; reviewed relevant checkpoint summaries, including 20261223T153755Z-claude-pprime-range-restriction-insight, 20261223T213302Z-claude-lean-coverage-middle-slopes and 20261224T072812Z-claude-pprime-grouping-resolved), and P' fullness commit search. These sources leave U8 open; the prior rank recursion, rank bridge and middle-slope coverage are NOT claimed new. The following is a consequence of those results; search was not an exhaustive full-text crawl. Do not recompute rank saturation depths or reprove the recursion.

## Definitions
S(k,m) = {(3^b mod 2^m, T^k r mod 2^m): 0 <= r < 2^k, b = odd(itin k r)}, actual Collatz shortcut T(x)=x/2 if even, (3x+1)/2 if odd. U_m is the full family of powers-of-3 slope and endpoint keys. For N=2^m, h=N/2, C(S)={(a,t mod h):(a,t) in S}; P'(S)={(a mod h,t):0<=t<h, both (a,t),(a,t+h) in S}. The pairing is within the same slope modulo N, BEFORE reducing a modulo h, as in RecRank.PpN. Pairing at an identical actual odd count is stronger and suffices.

## Counterexamples (exact)
At m=2,k=4, direct enumeration of the 16 allowed starts gives S = {1,3} x {0,1,2}. Four of four top classes are hit, but P'={(1,0)} over modulus 2; rank(P')=1<2. Hence rank_m(S)=4+1=5<6. For a compact exhaustive hand table, the endpoint residues by start r=0..15, with a=3^b mod 4, are:
(a,t) = (1,0),(1,1),(1,2),(1,2),(3,1),(3,1),(1,0),(3,1),(3,2),(3,1),(3,2),(3,0),(1,0),(1,0),(3,2),(1,0).

At m=3,k=6, exact enumeration gives the endpoints for a=1 as {0,1,2,4,5,7} and for a=3 as {0,1,2,3,4,5,6}. All eight top classes are hit, but P' at modulus 4 is {(1,0),(1,1),(3,0),(3,1),(3,2)}. It has four top classes and P''={(1,0)} at modulus 2, so rank(P')=5<6 and rank_m(S)=13<14. Both contradict the all-m assertion at actual itinerary key sets. These are boundary checks, not scans for saturation depths.

## Positive hand theorem for all m>=8 (no Collatz enumeration)
Let d=2^(m-2) be the multiplicative order of 3 modulo 2^m (OrderThree.orderOf_three) and d'=d/2=2^(m-3), the order modulo 2^(m-1).

**Stronger unconditional statement:** if k >= d' + 4m - 3, then P'(S(k,m)) = U_(m-1).

Indeed, each lower-level slope is represented by exactly one odd-count exponent b in the interval [m,m+d'-1] (d' consecutive integers). Every such b satisfies b>=m. Choose c=m in Coverage.coverage. Its hypotheses are c>=1, 3^c>=2*2^m, b>=c, and z=k-b>=3c-2; the first three hold since 3^m>=2^(m+1) for m>=2 (base m=2, then multiply by 3 vs 2), and the fourth follows from k>=d'+4m-3 and b<=m+d'-1. Therefore for any 0<=t<h there are starts r1,r2 each below 2^k, with EXACTLY b odd steps and endpoint residues t,t+h modulo N. Their same upper slope is 3^b mod N. They produce the desired projected key (3^b mod h,t). Every projected key is necessarily in U_(m-1), so equality follows. No appeal to independence or distributions.

If every top-level class is hit, the upper slope 3^(d-1) occurs. Its witness has odd count congruent d-1 mod d, hence at least d-1, and at most k. Thus k>=d-1. For m>=8, d'=2^(m-3)>=4m-2: at m=8, 32>=30; induction doubles the LHS while RHS increases by 4. Consequently d-1=2d'-1>=d'+4m-3. Hence top-level coverage implies P' is FULL, not merely rank-saturated, for every m>=8. No new upper-level fullness hypothesis is assumed.

The preceding unconditional sufficient bound actually applies whenever m>=4 (the order formula at both m and m-1 is valid). It is not claimed optimal and does not determine the earliest K(m).

## Remaining m=4..7: existing certificates suffice (m=6,7 replayed only at the fixed depths)
- m=4: RecRankInst4.absent_classes_4_7 implies top coverage forces k>=8 by key-set monotonicity. RecRankInst4.pfull_8_4 verifies P' full at 8.
- m=5: RecRankInst5.absent_class_5_12 implies top coverage forces k>=13; CutMatWit5.full_13_5 gives full S and hence full P' at 13.
- m=6: slope order d=16 gives k>=15. pprime-review-note reports P' full at 15; direct exhaustive replay at this fixed depth gives 256/256 projected keys.
- m=7: slope order d=32 gives k>=31. pprime-review-note reports P' full at 23<=31; direct exhaustive replay at this fixed depth gives 1024/1024 projected keys.
Key sets and P' persist in k because r -> 2r preserves odd count and endpoint, with the additional first even step. No rank computation needed in these cases.

## Conclusion
For every m>=4 and k>=0, top-level coverage implies P' full, hence rank-saturated, and by existing RecRank and CutMatExact, rank(cutMat k m)=(4^m+20)/6. Conversely saturation forces top-level coverage by the existing bound. The universally quantified m>=2 claim is false; m=2,k=4 and m=3,k=6 are exact counterexamples. The m>=8 argument is an all-m deduction from Coverage.coverage; m=4,5 use existing reported Lean facts, and m=6,7 use finite exact certificates (not Lean). The precise earliest P'-fullness depth remains open generally; this gives a sufficient bound, NOT its exact value.

Replay: g++ -O3 -std=c++17 replay.cpp -o /tmp/a20-replay && /tmp/a20-replay; compare replay.txt. Direct true-orbit parity updates, actual slope, then pair within the upper slope. At k<=23 all intermediates fit uint64_t since x+1 <= 3^k for r<2^k and j<=k. No threshold or rank scan. Independent review and formalization of this deduction are pending; no claim of novelty beyond the searched sources.
