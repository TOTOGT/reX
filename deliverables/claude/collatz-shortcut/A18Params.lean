import Mathlib
import IntervalCert

/-!
A18 Lean bridge (claude, 26 Dec 2026): the soundness of the acceptance test of the m=24 interval certificate
and the exact width/overflow inequalities, over the integers.
`certified_ceil`: if lo ≤ X < lo+E and cdiv lo B = cdiv (lo+E) B then cdiv X B is that common value.
This is the only property of the acceptance test that is used; premise X ∈ [lo, lo+E) is NOT proved here.
Numeric facts: E(20) = 1 + Σ_{h<20} 3^h = 1743392201 < 2^31; 2^88·E+E+2^64-1 < 2^128; pm·q < 2^128.
-/
namespace A18Params
open IntervalCert

theorem cdiv_mono {a a' b : ℤ} (hb : 0 < b) (h : a ≤ a') : cdiv a b ≤ cdiv a' b := by
  obtain ⟨h1, h2⟩ := cdiv_spec (a := a) hb
  obtain ⟨h3, h4⟩ := cdiv_spec (a := a') hb
  by_contra hc
  have : cdiv a' b + 1 ≤ cdiv a b := by omega
  have := mul_le_mul_of_nonneg_left this hb.le
  nlinarith

/-- Soundness of the acceptance test. -/
theorem certified_ceil {lo E X B : ℤ} (hB : 0 < B) (h1 : lo ≤ X) (h2 : X < lo + E)
    (hacc : cdiv lo B = cdiv (lo + E) B) : cdiv X B = cdiv lo B := by
  have a := cdiv_mono hB h1
  have b := cdiv_mono hB h2.le
  omega

/-- Sums of powers of 3. -/
def Eerr (z : ℕ) : ℤ := 1 + ∑ h ∈ Finset.range z, 3 ^ h

theorem Eerr_closed (z : ℕ) : 2 * Eerr z = 3 ^ z + 1 := by
  induction z with
  | zero => simp [Eerr]
  | succ n ih => rw [Eerr] at *; rw [Finset.sum_range_succ]; rw [pow_succ]; linarith

theorem Eerr20 : Eerr 20 = 1743392201 := by
  have := Eerr_closed 20; norm_num at this; omega

theorem Emax_lt : Eerr 20 < 2 ^ 31 := by rw [Eerr20]; norm_num

theorem no_overflow128 (z : ℕ) (hz : z ≤ 20) (lo : ℤ) (hlo : lo ≤ 2 ^ 88 * Eerr z) (hlo0 : 0 ≤ lo) :
    lo + Eerr z + (2 ^ 64 - 1) < 2 ^ 128 := by
  have h2 : Eerr z ≤ Eerr 20 := by
    have e1 := Eerr_closed z
    have e2 := Eerr_closed 20
    have : (3:ℤ) ^ z ≤ 3 ^ 20 := pow_le_pow_right₀ (by norm_num) hz
    linarith
  have := Emax_lt
  have h3 : (0:ℤ) ≤ Eerr z := by
    have e := Eerr_closed z
    have p : (0:ℤ) < 3 ^ z := by positivity
    linarith
  nlinarith [show (0:ℤ) < 2 ^ 88 by norm_num]

theorem product_fits (pm q : ℤ) (hpm : 0 ≤ pm) (hq : 0 ≤ q) (h1 : pm < 2 ^ 24) (h2 : q < 2 ^ 55) :
    pm * q < 2 ^ 128 := by
  have : pm * q ≤ 2 ^ 24 * 2 ^ 55 := by nlinarith
  have : (2:ℤ) ^ 24 * 2 ^ 55 < 2 ^ 128 := by norm_num
  linarith

/-- Boundary cases for E = 1743392201, B = 2^64, q = 5 (as in a18_params.py). -/
theorem boundary_rejected_on_grid (q : ℤ) : cdiv (q * 2 ^ 64) (2 ^ 64) ≠ cdiv (q * 2 ^ 64 + 1743392201) (2 ^ 64) := by
  have h1 := cdiv_add_mul 0 (2 ^ 64) q (by norm_num)
  have h2 := cdiv_add_mul 1743392201 (2 ^ 64) q (by norm_num)
  have e1 : cdiv 0 ((2:ℤ) ^ 64) = 0 := by unfold cdiv; norm_num
  have e2 : cdiv 1743392201 ((2:ℤ) ^ 64) = 1 := by unfold cdiv; norm_num
  rw [show q * 2 ^ 64 = 0 + 2 ^ 64 * q by ring] at *
  rw [show 0 + 2 ^ 64 * q + 1743392201 = 1743392201 + 2 ^ 64 * q by ring]
  rw [h1, h2, e1, e2]; omega

/-- The enclosure premise for the floor-truncated sum: if X = c + Σ_h 3^h a_h over ℚ (the a_h, c real values of the
rescaled table entries and class constant) and lo = ⌊c⌋ + Σ_h 3^h ⌊a_h⌋ then lo ≤ X < lo + E with E = 1 + Σ 3^h.
(Only the truncation direction and error bound; that the real values are the true ones is NOT proved here.) -/
theorem enclosure {z : ℕ} (c : ℚ) (a : ℕ → ℚ) :
    ((⌊c⌋ + ∑ h ∈ Finset.range z, 3 ^ h * ⌊a h⌋ : ℤ) : ℚ) ≤ c + ∑ h ∈ Finset.range z, 3 ^ h * a h ∧
    c + ∑ h ∈ Finset.range z, 3 ^ h * a h < ((⌊c⌋ + ∑ h ∈ Finset.range z, 3 ^ h * ⌊a h⌋ : ℤ) : ℚ) + (Eerr z : ℚ) := by
  push_cast
  have e : (Eerr z : ℚ) = 1 + ∑ h ∈ Finset.range z, (3:ℚ) ^ h := by simp [Eerr]
  rw [e]
  constructor
  · have h0 : (⌊c⌋ : ℚ) ≤ c := Int.floor_le c
    have : ∑ h ∈ Finset.range z, (3:ℚ) ^ h * (⌊a h⌋ : ℚ) ≤ ∑ h ∈ Finset.range z, (3:ℚ) ^ h * a h :=
      Finset.sum_le_sum (fun h _ => mul_le_mul_of_nonneg_left (Int.floor_le _) (by positivity))
    linarith
  · have h0 : c < (⌊c⌋ : ℚ) + 1 := Int.lt_floor_add_one c
    have : ∑ h ∈ Finset.range z, (3:ℚ) ^ h * a h ≤ ∑ h ∈ Finset.range z, (3:ℚ) ^ h * ((⌊a h⌋ : ℚ) + 1) :=
      Finset.sum_le_sum (fun h _ => mul_le_mul_of_nonneg_left (Int.lt_floor_add_one _).le (by positivity))
    have e2 : ∑ h ∈ Finset.range z, (3:ℚ) ^ h * ((⌊a h⌋ : ℚ) + 1) =
        ∑ h ∈ Finset.range z, (3:ℚ) ^ h * (⌊a h⌋ : ℚ) + ∑ h ∈ Finset.range z, (3:ℚ) ^ h := by
      rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl (fun h _ => by ring)
    linarith

end A18Params
