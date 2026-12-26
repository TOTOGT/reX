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
