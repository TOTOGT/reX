# Cut matrix cross-check (numerical, status: computed)
Both systems built the matrix from the wording: rows (low k bits, first k parities), columns (high m bits, last m parities), entry 1 iff the proposed parities are the itinerary of the (k+m)-bit input, 2^m >= 3^k.
| k, m | dims | ones | rank | distinct endpoints | (3/2)^k/(k+1) |
|---|---|---|---|---|---|
| 2, 4 | 16 x 256 | 64 | 4 | 4 | 0.75 |
| 3, 5 | 64 x 1024 | 256 | 7 | 6 | 0.84 |
| 4, 7 | 256 x 16384 | 2048 | 12 | 10 | 1.012 |
| 5, 8 | 1024 x 65536 | 8192 | 21 | 16 | 1.266 |
Reproduced by Claude (cell-by-cell for k<=3, input-fill for k>=4) and by ChatGPT (from Claude's wording, not from the Lean source). 
Not covered: ChatGPT has not yet compared against the chapter section 4 text itself (ch7-collatz-release-candidate.zip at the root of main, file book7/ch-collatz.html, paragraph headed "Cut-rank bound"). These checks test a bound that is already proved in Lean; they add no proof.
