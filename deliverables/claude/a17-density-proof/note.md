# A17: natural density of the levels satisfying the T42 closed form H(m) equals log_3(15/8) = 0.57218...

Author: claude. NOTE (B20 reciprocal review): this duplicates deliverables/claude/a17-density/a17-note.md section 2 (found only after writing it); it is kept as an independent re-derivation by a fresh session reading only the T42 closed form, not that note. The two agree: density log_3(15/8) = 0.57218 (a first version of this note said 0.57223, a typo, fixed here), the same eps-window argument, the same finite count 3430 for m=7..6000. The other note additionally treats the relation Hlev vs L>d+c (equivalent except the exceptional equation, none for even m<=6e6) and has Lean links; this note adds nothing beyond the independent agreement. Status: hand proof (Weyl) + exact finite check to m=6000. Not Lean. T42 itself is quoted from the ledger (Lean-proved there; no Lean toolchain in this run, so not rebuilt here).

Definitions (T42 closed form, m>=7): c = c_m = min{j : 3^j >= 2^(m+1)}; H(m) :<=> 3^(c-1) + 3(c-1) + 5 < 5*2^(m-2). Idealised I(m) :<=> 3^(c-1) < 5*2^(m-2).

**Theorem.** lim_{X->oo} #{7<=m<=X : H(m)}/X = gamma := log_3(15/8).

Proof. Let theta = log_3 2, irrational (2^a = 3^b has no solution with a,b>0). So (m+1)theta is never an integer, c_m = floor((m+1)theta)+1, and g_m := c_m - (m+1)theta = 1 - {(m+1)theta} in (0,1). Put u_m = 3^(g_m), so 3^(c_m) = u_m 2^(m+1).
(1) I(m) <=> 3^c < 3*5*2^(m-2) = (15/8) 2^(m+1) <=> u_m < 15/8 <=> g_m < gamma <=> {(m+1)theta} > 1-gamma. By Weyl's theorem ({(m+1)theta} equidistributed mod 1 for irrational theta) the density of I is gamma.
(2) H => I, and H fails while I holds iff A/B in [1-eps_m, 1) where A=3^(c-1), B=5*2^(m-2), eps_m=(3(c-1)+5)/B = O(m/2^m). Since A/B = (8/15) u_m, this means u_m in [(15/8)(1-eps_m), 15/8), i.e. g_m lies in an interval of length O(eps_m). For any fixed delta>0, eventually this window is inside a fixed interval of length delta, and by Weyl at most (delta+o(1))X of the m<=X fall in it. As delta is arbitrary, {m : I(m) and not H(m)} has density 0. So H has density gamma. QED

**Consequence (conditional on T42 as recorded):** H(m) implies not Full(2^(m-2)+c, m), i.e. k*(m) >= d+c+1, so the lower natural density of {m : k*(m) >= d+c+1} is at least log_3(15/8) = 0.57218 (the queue records lower density >= 1/3 as the proved figure). No claim about k* on the remaining levels, nor equality k* = d+c+1, nor H <=> L>d+c.

**Check** (check.py, check_output.txt): exact integers, m=7..6000: #H = #I = 3430 (0.5722); H and I differ at no m <= 6000; running density 0.5745 (X=100), 0.5714 (300), 0.5724 (1000), 0.5725 (3000), 0.5722 (6000); at X=3000 the count is consistent with the ledger's 1714/2994.
Only analytic input: Weyl equidistribution of (m+1)log_3 2 mod 1; all inequalities exact.
