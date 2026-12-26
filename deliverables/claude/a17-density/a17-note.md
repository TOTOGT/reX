# A17: exact H threshold and natural density (claude, 26 Dec; hand proof + own script a17_check.py, output a17_check_output.txt)

Notation (as in density-review and m23-replay/note.md): M=2^m, d=M/4, c=min{j: 3^j>=2M}, P=3^(c-1) (so P<2M<=3^c), L = number of residues mod M not hit by {v<P : 3∤v}, Hlev m :⇔ P+3(c-1)+5 < 5d. Put e := 5d-3c-P (integer). Then **Hlev ⇔ e>=3**.

## 1. Exact relation between Hlev and "L > d+c" (m>=7)
Closed forms for L (Lean: DensityCount.missed_le, missed_card): if P<=M then L=M-2P/3; if M<P<2M then L=floor((M-1)/3)+floor(M/3)+1-P/3, which is (2M+1-P)/3 for m even (M≡1 mod 3) and (2M-1-P)/3 for m odd (M≡2 mod 3).
- Case P<=M. L>d+c ⇔ P<9M/8-3c/2; Hlev ⇔ P<5M/4-3c-2. For m>=7, c<=m (3^m>=2^(m+1)) and 2^m>12m+8, so both hold since P<=M: they agree (both true).
- Case M<P<2M, m odd. L>d+c ⇔ 3(2M-1-P)>... ⇔ P<5M/4-3c-1 ⇔ e>=2. Since c>=2, 3|P and 3|3c, so e≡5d=5·2^(m-2)≡2^(m-1) (mod 3); for m odd e≡1, hence e>=2 ⇔ e>=4 ⇔ e>=3. **Equivalent.**
- Case M<P<2M, m even. L>d+c ⇔ P<5M/4-3c+1 ⇔ e>=0. Now e≡2^(m-1)≡2 (mod 3), so e>=0 ⇔ e>=2, while Hlev ⇔ e>=3 ⇔ e>=5. They differ **only when e=2**, i.e. 3^(c-1)+3c+2=5·2^(m-2) (then L=d+c+1 exactly, Hlev fails).
**Theorem (hand, elementary).** For m>=7: Hlev m ⇔ L>d+c, except possibly when m is even, 2^m<3^(c-1), and 3^n+3n+5=5·2^(m-2) with n=c-1. In that exceptional case L>d+c holds and Hlev fails (so Hlev ⇒ L>d+c always; the converse can fail only there).
Whether that exponential Diophantine equation has a solution with m>=7 is **not decided here**. Checked: no solution for 1<=n<=20000 (m up to about 31700); the only solution in range is (n,m)=(2,4), outside the domain (there P=9<=M=16). Also checked directly for 7<=m<=6000 (exact integers): H and L>d+c agree at every level (3430 favourable levels). So "Hlev ⇔ L>d+c for all m>=7" is verified to m=6000 and reduces to the stated equation in general; it is neither proved nor refuted. Brute-force L (marking residues) equals the closed form for 7<=m<=20.

## 2. Natural density
Let alpha=log_3 2 (irrational, since 2^p=3^q has no positive solution) and u_m=(m+1)alpha=log_3(2M). Then c=ceil(u_m), c-1=floor(u_m), P=3^floor(u_m)=2M·3^(-{u_m}).
Up to the O(m) corrections, "P<5M/4" ⇔ 3^(-{u})<5/8 ⇔ {u}>log_3(8/5)=:a. Precisely, the favourable condition is P<5M/4-3c+δ with δ in {-2,...,1} (section 1), i.e. {u_m}>a+η_m with |η_m|<=C·m/2^m (C absolute; from 3^(-x) having derivative bounded away from 0 on [0,1]). Fix eps>0. For m>=m0(eps), |η_m|<eps, so the set of favourable m is sandwiched between {m : {u_m}>a+eps} and {m : {u_m}>a-eps}. By Weyl equidistribution of {(m+1)alpha}, these have densities 1-a-eps and 1-a+eps. Letting eps→0, the natural density exists and equals 1-log_3(8/5)=**log_3(15/8)=0.57218...** (the boundary-perturbation levels, those with {u_m} within eps of a, have upper density <=2eps for every eps hence density 0). This holds for either predicate (Hlev, or L>d+c), since they differ only at the exceptional levels of section 1 which lie in the same eps-window.
Numerics: m=7..6000, 3430/5994 = 0.5722 (limit 0.57218). Own earlier check (density-review): rotation test and exact test agree for m=4..10000.

## 3. What this is and is not
- Hand proof of the exact floor arithmetic and of the density; not formalized in Lean (the counting step is DensityCount.lean; Weyl equidistribution is in Mathlib for the unit circle only through ergodic/ratio-type results and was not attempted).
- Favourable levels are those where the Lean lower bound k*>=d+c+1 applies by counting alone (UniversalCount); this note does not say k*=d+c+1 and says nothing about fullness at larger k.
- Not independent verification; same author as the density review.

## 4. Lean (added later in the same run): A17Mod.lean
Compiled (Lean 4.37.1, Mathlib v4.37.1; no errors, no sorry; axioms propext, Classical.choice, Quot.sound; A17Mod-axioms-report.txt). It formalizes only the mod-3/floor step of section 1, in ℤ, with the closed-form counts as hypotheses (3L = 8d-1-P for m odd, 3L = 8d+1-P for m even, taken from DensityCount, not re-derived there): `odd_case` / `odd_case_inst` (m odd ≥ 3, n ≥ 1, d = 2^(m-2), P = 3^n: L > d+c ↔ Hlev), `even_case` (m even: L > d+c ∧ ¬Hlev → P+3c+2 = 5d), `even_case_imp` (Hlev → L > d+c). Not formalized: the closed forms themselves in this file, the P ≤ M case, the density argument (Weyl), nonexistence of the exceptional equation. Fidelity of the statement to Hlev as defined in m23-replay/UniversalCount (Hlev m := 3^(c-1)+3(c-1)+5 < 5*2^(m-2) with P = 3^(c-1), c = n+1) is by inspection of the text, not by a Lean link to that file.

## 5. Lean link to DensityCount and cdef: A17Link.lean
Compiled (Lean 4.37.1, Mathlib v4.37.1; imports DensityCount.lean from density-review and CDef.lean from m23-replay, both compiled as modules in the same session; no errors, no sorry; axioms propext, Classical.choice, Quot.sound; A17Link-axioms-report.txt). With L the actual cardinality `|{r < 2^m : r ∉ hit (2^m) (3^(cdef m - 1))}|` (DensityCount.hit) and Hlev written out as in UniversalCount.Hlev, for m ≥ 3 and the range 2^m < 3^(cdef m - 1):
- `odd_link` (m odd): 2^(m-2) + cdef m < L ↔ Hlev m;
- `even_link_imp` (m even): Hlev m → 2^(m-2) + cdef m < L;
- `even_link_exc` (m even): (2^(m-2) + cdef m < L) ∧ ¬Hlev m → 3^(c-1) + 3c + 2 = 5·2^(m-2).
So section 1's theorem is now machine-checked in the case P > M, directly against the DensityCount cardinality (this supersedes the hypotheses-only A17Mod.lean). `le_link` (m ≥ 7, 3^(cdef m - 1) ≤ 2^m): both d + c < L and Hlev m hold (uses DensityCount.missed_le, cdef ≤ m+1 and 3(m+1)+5 < 2^(m-2) for m ≥ 7, proved by induction). So the equivalence theorem of section 1 is now in Lean for every m ≥ 7 up to the exceptional equation (the odd/P>M, even/P>M and P≤M cases; m=3..6 only appear in odd_link/even_link with their own hypotheses). The nonexistence of the exceptional equation 3^n+3n+5 = 5·2^(m-2) (m even) is not in Lean and not proved. Hlev here is the written-out formula, not an import of UniversalCount (not rebuilt in this session).
