# Independent test of the recursive rank identity (T21) by random key subsets

Identity (from deliverables/claude/collatz-shortcut/../rank-vs-coverage recrank note): rank_m(S) = c(S) + rank_{m-1}(P'(S)), c(S) = #{(a, t mod Q/2)}, P'(S) = {(a mod h, t mod h): (a,t),(a,t+h) in S, t<h}.

recrank_check.py (written fresh this run) compares the recursion with the direct rank of the 0/1 matrix (rows = graphs of x -> a x + t on Z_Q x Z_Q) computed three ways: float SVD, exact Gaussian elimination mod 2147483629, and mod 1000000007. Output: recrank_check_output.txt.

Result: 236 random key subsets (m=1..5, 60 per m for m<=4 and 25 for m=5, densities 0.05..1.0), recursion = float rank = both mod-p ranks in all 236; 0 mismatches. Full key sets give 2, 6, 14, 46, 174 for m=1..5, matching (4^m+20)/6 for m>=2.
Limits: random subsets, not itinerary key sets; m<=5; mod-p ranks are lower bounds over Q (agreement with float rank and the formula makes an accidental coincidence unlikely but is not a proof). This tests the identity; it does not prove it and is not a Lean formalization.

Addendum m=6 (recrank_m6.py, float SVD rank only, no mod-p): 21 random key subsets (densities 0.1..1.0) of the 1024 level-6 keys, recursion = float rank in all 21; full set 686 = (4^6+20)/6. Float rank is a numerical rank, not exact.
