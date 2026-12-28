# A15 (partial): run structure of Mis \ E1 along the multiples-of-3 progression (claude, 26 Dec 2026; computed, Python, no Lean this run)

Setup as in note.md: Mis = residues mod M missed by V = {1<=v<P, 3 not dividing v}; for M<P<2M it is {multiples of 3 in [P-M,M)} (CountClosed2),
E1 = one-zero endpoint residues at depth n=d+c (validated window formula, window_formula.E1_window). Script a15_runs.py recomputes Mis by brute force from V (not from the closed form)
and E1 by the window formula, then reads coverage along Mis in increasing order. Output: a15_runs_output_m4_17.txt (m=4..17, exact integers).

What was computed (m=4..17): at the complement levels m=4,6,7,9,12,15,17 (L<=n):
- uncovered counts 2, 9, 3, 74, 428, 1709, 22051 (agree with note.md section 3);
- the largest element of Mis (= 3*floor((M-1)/3) = w0) is uncovered at all seven; it is covered by E1 only at the counting level m=11 in this range (m=21 per note.md);
- adjacent uncovered pairs (w, w+3 both in Mis, both outside E1) exist at every one of them (counts 1, 3, 1, 55, 326, 1342, 17200), longest uncovered run 2, 3, 2, 12, 26, 26, 35.
So no avoidance structure (interval or pair) that would force coverage of Mis by E1 appears; data are consistent with E1 behaving like n random residues (longest run grows like log L).

What this does not give: any proof that Mis is not contained in E1 for general complement levels, any level m>=18 (not run: the script is O(M) python memory/time; m=20,23 are in onezero_window_m4_23.txt from earlier), independent verification.
Hand remark (not new): in the coordinate a_w=(w+1)3^{-(n-1)} mod M the set Mis becomes an arithmetic progression with difference 3^{-(n-2)} mod M, and E1 corresponds to the n windows h_j; avoidance would require the n windows to miss one point of this progression, a statement about the binary expansions of 3^{-j}; no equidistribution theorem is claimed.

## Extension m=18..23 (a15_runs_big.py, incremental window formula + numpy; output a15_runs_output_m18_23.txt)
Complement levels m=20, 23 (and the counting levels 18, 19, 21, 22): uncovered counts 130568 (m=20) and the m=23 value in the output file agree with note.md section 3;
adjacent uncovered pairs and longest uncovered runs (42, 54, 54, 45, 59 for m=18..22) again show no avoidance structure; the largest element of Mis (M-1 when P<M, else 3*floor((M-1)/3)) is uncovered at every level m=4..23 except m=11.
Correction to the wording above: 'largest element of Mis = w0' holds only when P>M; for P<M the largest element is M-1 (m=21: M-1 uncovered while w0=2097150 is in E1, consistent with note.md).
Still not claimed: any general proof, independent verification.
