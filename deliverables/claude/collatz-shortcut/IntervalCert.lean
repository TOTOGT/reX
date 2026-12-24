import Mathlib

/-!
Exact integer arithmetic for interval certificates (no floating point).
`cdiv a b = (a + b - 1) / b` is the exact ceiling of a/b for b > 0 (Int.ediv).
Results: characterisation of cdiv, shift invariance, existence of a multiple of b in an interval iff
`b * cdiv lo b ≤ hi`, existence of a member of every residue class mod M in any integer interval of length ≥ M,
and 
-/
namespace IntervalCert

def cdiv (a b : ℤ) : ℤ := (a + b - 1) / b

theorem cdiv_spec {a b : ℤ} (hb : 0 < b) : a ≤ b * cdiv a b ∧ b * cdiv a b < a + b := by
  unfold cdiv
  have h1 := Int.emod_add_mul_ediv (a + b - 1) b   -- (a+b-1) % b + b * ((a+b-1)/b) = a+b-1
  have h2 := Int.emod_nonneg (a + b - 1) hb.ne'
  have h3 := Int.emod_lt_of_pos (a + b - 1) hb
  constructor <;> nlinarith

theorem cdiv_unique {a b q : ℤ} (hb : 0 < b) (h1 : a ≤ b * q) (h2 : b * q < a + b) : q = cdiv a b := by
  obtain ⟨c1, c2⟩ := cdiv_spec (a := a) hb
  have hlt : b * q < b * (cdiv a b + 1) := by nlinarith
  have hlt' : b * cdiv a b < b * (q + 1) := by nlinarith
  have := lt_of_mul_lt_mul_left hlt hb.le
  have := lt_of_mul_lt_mul_left hlt' hb.le
  omega

/-- Ceiling is invariant under adding a multiple of the denominator. -/
theorem cdiv_add_mul (a b j : ℤ) (hb : 0 < b) : cdiv (a + b * j) b = cdiv a b + j := by
  symm; apply cdiv_unique hb
  · obtain ⟨c1, _⟩ := cdiv_spec (a := a) hb; nlinarith
  · obtain ⟨_, c2⟩ := cdiv_spec (a := a) hb; nlinarith

/-- A multiple of `b` lies in `[lo, hi]` iff `b * cdiv lo b ≤ hi`. -/
theorem multiple_in_interval {lo hi b : ℤ} (hb : 0 < b) :
    (∃ q : ℤ, lo ≤ b * q ∧ b * q ≤ hi) ↔ b * cdiv lo b ≤ hi := by
  obtain ⟨c1, c2⟩ := cdiv_spec (a := lo) hb
  constructor
  · rintro ⟨q, h1, h2⟩
    have : cdiv lo b ≤ q := by
      by_contra h; push Not at h
      have : b * q ≤ b * (cdiv lo b - 1) := mul_le_mul_of_nonneg_left (by omega) hb.le
      nlinarith
    nlinarith
  · intro h; exact ⟨cdiv lo b, c1, h⟩

/-- Every residue class mod M meets every integer interval of length M. -/
theorem residue_in_interval (M : ℕ) (hM : 0 < M) (lo t : ℤ) :
    ∃ e : ℤ, lo ≤ e ∧ e < lo + M ∧ e ≡ t [ZMOD M] := by
  have hM' : (0 : ℤ) < M := by exact_mod_cast hM
  have h0 := Int.emod_nonneg (t - lo) hM'.ne'
  have h1 := Int.emod_lt_of_pos (t - lo) hM'
  have h2 := Int.emod_add_mul_ediv (t - lo) M
  refine ⟨lo + (t - lo) % M, by omega, by omega, ?_⟩
  apply Int.modEq_iff_dvd.2
  exact ⟨(t - lo) / M, by linarith⟩

/-- Longer intervals: any interval of length ≥ M contains a member of each residue class. -/
theorem residue_in_long_interval (M : ℕ) (hM : 0 < M) (lo hi t : ℤ) (h : lo + M ≤ hi + 1) :
    ∃ e : ℤ, lo ≤ e ∧ e ≤ hi ∧ e ≡ t [ZMOD M] := by
  obtain ⟨e, h1, h2, h3⟩ := residue_in_interval M hM lo t
  exact ⟨e, h1, by omega, h3⟩

end IntervalCert
