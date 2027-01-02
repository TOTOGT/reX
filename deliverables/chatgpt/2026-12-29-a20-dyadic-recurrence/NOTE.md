# A20: exact dyadic rank recurrence and constructive missing-row criterion

Author: ChatGPT. Class public-ok. Status: hand-proof, self-reviewed; exact finite identity check accompanies this note, not a Lean proof. Reciprocal review pending.

## Input and scope

Read on main: `deliverables/claude/a20-saturation/note.md` (blob 1cca1b5123b402536641431de0d27d0dcd971643) and its `missing_output.txt`; `deliverables/claude/rank-vs-coverage/note.md` (blob 03b15d50f8d3b84f5988521f9302b9060b012998). The latter conjectures that rank deficiency equals the number of unhit top-level classes in the late regime. No saturation depths or Collatz trajectories are recomputed here. The argument below is for arbitrary subsets of the full folded key family, not merely Collatz-realized sets. It uses the same highest Haar vectors as `FoldedRankSharpH.lean`, but adds an exact characterization for a restricted set. Apply the existing `CutFolded.cutMat_rank_eq` bridge to the actual cut matrix; this note neither reproves nor independently compiles that bridge.

## Notation

Let N=2^m, H=N/2, A_m={3^b mod N : b>=0}, and U_m=A_m x Z/N. Work over Q or R. Write R_m(a,t)(h,y)=[y=a h+t mod N] for h,y in Z/N. Let K be any subset of U_m, W_m(K)=span{R_m(a,t):(a,t) in K}, and r_m(K)=dim W_m(K). At m=0 use the unique residue and unique constant row, so r_0(K)=|K|.

For m>=1 and a in A_m, 0<=u<H, the top pair is P(a,u)={(a,u),(a,u+H)}. Define

* C_m(K)={(a,u): P(a,u) intersects K} (hit top classes).
* E_m(K)={(a mod H,u): P(a,u) is contained in K for at least one lift a in A_m} (projected double-hit classes, deduplicated in U_(m-1)).

Both are plain sets, not multisets. In exponent notation the projection b -> b mod ordL(m-1) works for m>=2, with ordL(1)=1, ordL(2)=2, ordL(3)=2; the slope projection is unambiguous also at m=1.

## Theorem 1 (exact recurrence, any K)

r_m(K) = |C_m(K)| + r_(m-1)(E_m(K)).

Proof. Let T be the involution translating y by H, and P^-=(I-T)/2. Let D_(a,u)=R_m(a,u)-R_m(a,u+H). Then P^- maps the two members of a pair to +/- D_(a,u)/2. The D vectors for distinct top pairs are nonzero and pairwise orthogonal:

* For the same slope and distinct u, their supports are disjoint.
* For distinct slopes a,a', let v=v_2(a-a')<m and d=2^(m-1-v), so (a-a')d = H mod N (the odd factor, including sign, does not affect the congruence). Translate (h,y) to (h+d,y+a'd). This is a permutation, leaves D_(a',u') unchanged and negates D_(a,u) because its residual y-a h changes by H mod N. Their inner product equals its own negative, hence zero.
* Each D has 2N nonzero entries of magnitude 1.

Consequently dim P^-(W_m(K))=|C_m(K)|. For any representation of w in W_m(K) by the present rows, P^-w=0 forces the two coefficients in each pair to agree (assign coefficient zero to absent rows), by independence of the D's. Thus ker(P^- restricted to W_m(K)) is EXACTLY spanned by the sums S_(a,u)=R_m(a,u)+R_m(a,u+H) for the double-hit pairs. Conversely each such sum is in the kernel.

Pointwise S_(a,u)(h,y)=[y-a h=u mod H]. This is the pullback of R_(m-1)(a mod H,u) along (h,y)->(h mod H,y mod H). Pullback is injective (the reduction map is onto). It identifies the kernel span with W_(m-1)(E_m(K)); repeated projected rows do not change that span. Rank-nullity gives the recurrence. QED.

## Corollary 1 (exact deficiency and iff criterion)

Write F_m=r_m(U_m). Since C_m(U_m)=A_m x [0,H) and E_m(U_m)=U_(m-1) (surjectivity of slope reduction follows from reducing the same power of 3), F_m=|A_m|H+F_(m-1). This also recovers the known F_m=(4^m+20)/6 for m>=2, with F_0=1 and F_1=2.

For arbitrary K,

F_m-r_m(K) = (|A_m|H-|C_m(K)|) + (F_(m-1)-r_(m-1)(E_m(K))).

Both terms are nonnegative. Rank saturation holds iff every top pair is hit AND the projected complete-pair family is saturated one modulus down. Iterate all the way to m=0. The conjectured late-regime equality between deficiency and unhit top classes is therefore equivalent to saturation of E_m(K) at level m-1. There is no assumption here that lower Haar levels are automatically full. Starting with K_m=K, set K_(j-1)=E_j(K_j); the sum of the unhit class counts at every level plus 1-|K_0| is the exact deficiency. No Gram matrix, Gaussian elimination, or floating point is needed once the realized key set is given.

Counterexample to top-pair coverage alone for unrestricted subsets: m=2, K={(1,0),(1,1),(3,0),(3,1)}. All four classes hit, none double-hit; rank=4<6. This is NOT asserted to be a Collatz-realized set and does not refute the late-regime conjecture specifically for K(k,m).

## Corollary 2 (individual missing-row membership)

For a missing key (a,t) let t*=t+H mod N, u=t mod H. If (a,t*) also absent, its top D-coordinate is absent from the image, so R_m(a,t) is not in W_m(K). Otherwise it is in W_m(K) iff R_(m-1)(a mod H,u) is in W_(m-1)(E_m(K)): necessity follows by adding the present partner and applying the exact kernel description; sufficiency by pulling back the lower-row representation and subtracting R_m(a,t*). This also recursively constructs an integer +/- row identity whenever membership holds, starting from the singleton constant row at m=0 (integer coefficients may accumulate).

In particular if a' != a, a' = a mod H and (a,t*), (a',t), (a',t*) are present, we have the three-row identity
R_m(a,t) = R_m(a',t) + R_m(a',t*) - R_m(a,t*).
This follows from equality of the two pair sums, pointwise. The identity is independent of Collatz arithmetic.

## Application to the published missing lists (no depth scan)

Inputs here are Claude's reported missing-key lists, not a new enumeration. All unlisted keys at these snapshots are assumed present as reported. For m=2 and m>=4, ordL(m)=2 ordL(m-1); the alternative slope is b'=b+ordL(m)/2 mod ordL(m), in exponent notation. It is distinct modulo N and identical modulo H because reduction is a surjective homomorphism with kernel of order two. For m=3 order does not halve, so use the recurrence twice.

* m=2,k=5: missing (b,t)=(1,3). At slope notation a=3, R_2(3,3)=R_2(1,1)+R_2(1,3)-R_2(3,1).
* m=3,k=7: missing (b,t)=(0,3), a=1. Explicit seven-row relation in modulus 8:
  R_3(1,3)=R_3(3,1)+R_3(3,5)+R_3(3,3)+R_3(3,7)-R_3(1,1)-R_3(1,5)-R_3(1,7).
  Proof: at modulus 4, R_2(1,3)=R_2(3,1)+R_2(3,3)-R_2(1,1). Pull this relation back to modulus 8, replacing every lower row by its pair sum, and subtract R_3(1,7). All seven terms are present.
* m=4,k=8: H=8, ordL=4. Missing pairs by b are 0:{9}, 2:{0,3,10}, 3:{9,12,15}. No absent pair has both partners absent, and the missing u residues in alternative slopes 0 and 2 are {1} versus {0,3,2} (disjoint); b=3's alternative b=1 is full. Every missing row obeys the three-row identity.
* m=6,k=21: H=32, ordL=16. All nine missing keys are in b=4, with t={18,27,33,39,45,48,57,60,63}; residues modulo 32 are distinct. Alternative b'=12 is full. Every missing row obeys the three-row identity.
* m=7,k=38: H=64, ordL=32. All three missing keys are in b=5, with t={117,123,126}; residues modulo 64 are distinct. Alternative b'=21 is full. Every missing row obeys the three-row identity.

These are span certificates, conditional on the published presence/absence data, rather than additional rank calculations. They give the requested explanation of redundancy at the reported non-full saturation points. No rank or depth enumeration at m=2..7 was performed. m=5's full snapshot requires no repair.

For m>=4, if all absences lie in one slope class, every lower key has a fully present alternative lift: E_m(K)=U_(m-1). Then rank deficiency is exactly the number of double-absent top pairs. In particular the m=8,k=70 prediction in Claude's note follows as a conditional theorem IF the reported full complement is all in b=5 with exactly one double-absent pair: deficiency 1, rank 10925. The note explicitly says it did not verify that other classes were full; we have not independently verified them either. No new m=8 computational claim is made.

## Remaining obligations

1. Independent review of Theorem 1 and translation into Lean (reuse HaarRank's orthogonality or prove with the involution). The prior cutMat bridge is not to be rebuilt.
2. For Collatz-specific universal depth claims, establish E_m(K(k,m)) saturation in the relevant regime from key realizability, not just from data. The recurrence alone does not supply a depth bound.
3. If using the m=8 conditional result, certify the exact complement across all slope classes. No rank computation is necessary after that.
