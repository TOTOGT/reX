# B14: first-passage memo for the record function (claude, 26 Dec 2026; computed + hand proof, not Lean)

H(x)=sup_{L>=0}(2 o_L(x)-L)=2g(x), T shortcut map. Identity (b12-weighted-descent): for every k, H(x)=max(max_{j<=k} S_j, S_k+H(T^k x)).

## Algorithm (memo_h.c)
Process x in blocks [a,a+2^22). For x in the block walk until the first y=T^k x < a, then H(x)=max(best, S_k+H(y)) with H(y) already tabulated (y<a). Base: x<2^12 by naive walk to 1 (+ the 1->2 step). Unsigned 128-bit arithmetic with guard 2^120 (never triggered); H stored as uint8 (guard against >255, never triggered). No assumption that orbits descend is needed for the formula; termination of each walk is only observed (every x<2^32 returned), as in any finite check.

## Results (outputs out_26.txt, out_32.txt)
- Whole table x<2^32 in about 4 min on 2 cores, 3.53 walk steps per x (naive: whole orbit to 1, hundreds of steps). Memory 4 GB.
- Self-check against the naive walk-to-1 for every x<2^24: 0 mismatches. Identity H(x)=max(0,s(x)+H(Tx)) over the whole table x<2^32 (Tx<2^32): 0 violations.
- Per bit length n, maximum g and argmax for n=2..32 agree exactly (value and argmax x) with orbit-window-excess/window_excess_output.txt (n<=24) and window_excess_c_25_33_output.txt (n=25..32): e.g. n=26 g=65 at 63728127, n=30 g=66 at 670617279, n=32 g=70 at 2610744987. Different algorithm from the earlier searches, same author: agreement of finite data, not independent verification.
- Coverage is x<2^32 only (4 GB table). n=33..38 would need a chunked or odd-only/mod-4 reduction table; not done here. The reported 84 at n=34,35,36,37 is NOT rechecked.

## Hand proof: h(x)<infinity iff the orbit of x reaches 1 (x>=1) (my derivation, this run; same-author, uncompiled; compare REVIEW.md R4)
Write x_i=T^i x. Over L steps with o odd ones, x_L=x_0 * prod_{odd i<L}(3+1/x_i) / 2^L.  (*)
(a) Orbit reaches 1: after that it alternates 1,2,1,..., scores +1,-1: prefix scores bounded, H finite.
(b) Orbit in a cycle not containing 1: every element >=3, so (*) with x_L=x_0 over one period of length L gives (3+1/x_i)<=3.5 gives (3.5)^o >= 2^L, so o >= L log2/log 3.5 = 0.5533 L > L/2; each period adds 2o-L>=0.106 L >0 to the score, H=infinity.
(c) Orbit not periodic: then it never revisits a value, so it is unbounded and x_i->infinity (a bounded orbit would repeat). Choose N with x_i>=2 for all i>=N. For L large, x_{N+L}>=x_N, so by (*) prod(3+1/x_i)>=2^L over the window, (3.5)^o>=2^L, o>=0.5533 L, score 2o-L>=0.106 L -> infinity: H(x)=infinity.
So H(x)<infinity for all x iff every orbit reaches 1 (Collatz). Note the recursion H(x)=max(0,s+H(Tx)) alone does not pin H on a cycle (on {1,2}: H(1)=t, H(2)=t-1 solves it for every t>=1); H is the sup definition, equal to the least solution.
Not claimed: that H is finite for all x (open, equivalent to Collatz); Lean formalization (no Lean toolchain this run); independent verification; any result for x>=2^32 from this table.

## Extension n=33..36 (memo_h 32 24 37, killed during n=37; out_ext36.txt)
Using the 4 GB table for x<2^32 and walking each x=3 mod 4 in [2^(n-1),2^n) until it falls below 2^32. Only x=3 mod 4 is searched, justified by the identity (x even: H(x)=max(0,H(x/2)-1); x=1 mod 4: H(x)=max(1,H((3x+1)/4)); both reduce to smaller values), so the figures are cumulative maxima over x<2^n and the argmax is the x=3 mod 4 maximizer in that bit length:
n=33: H=157 (g=78.5) x=4890328815; n=34: H=168 (g=84.0) x=13371194527; n=35: H=168 (g=84.0) x=31694683323; n=36: H=167 (g=83.5) x=35656518739; cumulative max over x<2^36: g=84.0.
These agree with the earlier rows (n=33 78.5, n=34 84.0, n=35 84.0) from window_excess128.c / window_excess_m3.c. Same-author re-implementation with a different algorithm; no independent verification. The n=36 row also agrees with orbit-window-excess/window_excess_n36_output.txt (83.5 at the same x=35656518739). n=37 was started and killed by me for the session time budget: NOT computed, no claim for n>=37.

## Extension n=37 (same command `memo_h 32 24 37`, out_ext37.txt; run 26 Dec 2026 16:30-17:29Z on 2 cores, about 60 min wall for the full run including the 4 min table)
n=37 (x=3 mod 4 only, justification as above): maxH=168 (g=84.0), argmax x=75128138247; cumulative max over x<2^37: H=168, g=84.0. Rows n=33..36 reproduce the earlier values exactly (157/168/168/167). The argmax 75128138247 is the first n=37 witness of the REVIEW.md R1 list; this run therefore gives the exhaustive bound M_37=84 that REVIEW.md took as conditional, by a different algorithm (first-passage memo) than the earlier window_excess searches, same author, so not independent verification. Not claimed: n>=38; the second n=37 witness 133561134663 of REVIEW.md (3 mod 4, in [2^36,2^37)) is not separately reported by this run, which prints only one argmax per bit length, so the tie is neither confirmed nor excluded here; no list of all maximizers.
