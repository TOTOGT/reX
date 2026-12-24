import Mathlib
import IntervalCert

/-!
A7 (application). Exact arithmetic behind ChatGPT's m>=17 interval-accelerated certificates
(reX m17-interval-certificate.md): the endpoint residue is (P mod M) * ceil(Q/2^k) mod M, with Q only known modulo K = 2^k * M,
and ceil(Q/2^k) is bracketed using high parts floor(v/S), S = 2^(k-g), G = 2^g.
Formal content: ceiling monotone; ceiling of a scaled fraction; the sandwich ceil(lo/G) <= ceil(X/2^k) <= ceil((lo+u)/G);
exactness when both ends agree; independence of the endpoint residue from the choice of representative of Q mod K;
and the high-part sum bound S*sum floor(v_i/S) <= sum v_i < S*(sum floor(v_i/S) + n).
No floating point.
-/
namespace IntervalSandwich
open IntervalCert

theorem cdiv_mono {a a' b : ℤ} (hb : 0 < b) (h : a ≤ a') : cdiv a b ≤ cdiv a' b := by
  obtain ⟨c1, c2⟩ := cdiv_spec (a := a) hb
  obtain ⟨d1, d2⟩ := cdiv_spec (a := a') hb
  by_contra hn; push Not at hn
  have : b * cdiv a' b + b ≤ b * cdiv a b := by nlinarith
  linarith

theorem cdiv_mul_left (a b S : ℤ) (hb : 0 < b) (hS : 0 < S) : cdiv (S * a) (S * b) = cdiv a b := by
  symm; apply cdiv_unique (mul_pos hS hb)
  · obtain ⟨c1, _⟩ := cdiv_spec (a := a) hb; nlinarith
  · obtain ⟨_, c2⟩ := cdiv_spec (a := a) hb; nlinarith

/-- The sandwich: S*lo <= X < S*(lo+u)  gives  ceil(lo/G) <= ceil(X/(G*S)) <= ceil((lo+u)/G). -/
theorem sandwich {G S lo u X : ℤ} (hG : 0 < G) (hS : 0 < S)
    (h1 : S * lo ≤ X) (h2 : X < S * (lo + u)) :
    cdiv lo G ≤ cdiv X (S * G) ∧ cdiv X (S * G) ≤ cdiv (lo + u) G := by
  have hSG : 0 < S * G := mul_pos hS hG
  constructor
  · calc cdiv lo G = cdiv (S * lo) (S * G) := (cdiv_mul_left lo G S hG hS).symm
      _ ≤ cdiv X (S * G) := cdiv_mono hSG h1
  · calc cdiv X (S * G) ≤ cdiv (S * (lo + u)) (S * G) := cdiv_mono hSG h2.le
      _ = cdiv (lo + u) G := cdiv_mul_left _ G S hG hS

/-- Exactness: when both bracket ends agree the exact ceiling is determined. -/
theorem sandwich_exact {G S lo u X q : ℤ} (hG : 0 < G) (hS : 0 < S)
    (h1 : S * lo ≤ X) (h2 : X < S * (lo + u))
    (hl : cdiv lo G = q) (hr : cdiv (lo + u) G = q) : cdiv X (S * G) = q := by
  obtain ⟨a, b⟩ := sandwich hG hS h1 h2
  omega

/-- Reducing Q modulo K = 2^k * M changes ceil(Q/2^k) by a multiple of M, hence not the endpoint residue (P * ceil) mod M. -/
theorem endpoint_residue_rep_indep (k M : ℕ) (P Q j : ℤ) :
    P * cdiv (Q - 2 ^ k * M * j) (2 ^ k) ≡ P * cdiv Q (2 ^ k) [ZMOD M] := by
  have h2k : (0 : ℤ) < 2 ^ k := by positivity
  have : cdiv (Q - 2 ^ k * M * j) (2 ^ k) = cdiv Q (2 ^ k) + (-(M * j)) := by
    rw [← cdiv_add_mul Q (2 ^ k) (-(M * j)) h2k]; congr 1; ring
  rw [this]
  apply Int.modEq_iff_dvd.2
  exact ⟨P * j, by ring⟩

/-- High-part bound for a finite sum (weak form, all lists). -/
theorem sum_highpart_le (S : ℤ) (hS : 0 < S) (v : List ℤ) :
    S * (v.map (fun x => x / S)).sum ≤ v.sum ∧
    v.sum ≤ S * ((v.map (fun x => x / S)).sum + v.length) := by
  induction v with
  | nil => simp
  | cons x t ih =>
    obtain ⟨i1, i2⟩ := ih
    have a := Int.emod_add_mul_ediv x S
    have b0 := Int.emod_nonneg x hS.ne'
    have b1 := Int.emod_lt_of_pos x hS
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    constructor <;> push_cast <;> nlinarith

/-- Strict form for a nonempty list (the case used by the certificates: z+1 >= 1 summands). -/
theorem sum_highpart (S : ℤ) (hS : 0 < S) (x : ℤ) (t : List ℤ) :
    S * ((x :: t).map (fun y => y / S)).sum ≤ (x :: t).sum ∧
    (x :: t).sum < S * (((x :: t).map (fun y => y / S)).sum + (x :: t).length) := by
  obtain ⟨i1, i2⟩ := sum_highpart_le S hS t
  have a := Int.emod_add_mul_ediv x S
  have b0 := Int.emod_nonneg x hS.ne'
  have b1 := Int.emod_lt_of_pos x hS
  simp only [List.map_cons, List.sum_cons, List.length_cons]
  constructor <;> push_cast <;> nlinarith

end IntervalSandwich
#print axioms IntervalSandwich.sandwich
#print axioms IntervalSandwich.endpoint_residue_rep_indep
#print axioms IntervalSandwich.sum_highpart
#print axioms IntervalSandwich.sandwich_exact
