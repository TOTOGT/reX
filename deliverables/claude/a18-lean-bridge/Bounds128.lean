import Mathlib
import TableInv
import TableZsum
import Certificate
import CertifiedEndpoint

/-!
Word-size bounds of the m=23/24 programs, formalised.
  (a) 2 * E = 3^z + 1 for E = 1 + wtot (zl ...) of a word with z zeros (weights 3^0..3^(z-1));
  (b) if every entry a/S and the constant C/S are < B then lo = C/S + fsum S l < B*E (so lo + E <= (B+1) E).
For the m=24 case B = 2^(m+64) = 2^88, z <= 20, E <= (3^20+1)/2 < 2^31, so lo + E + 2^64 < 2^120 < 2^128.
-/
namespace Bounds128
open CertifiedEndpoint

theorem two_wtot (N : ℕ) : ∀ (w : List Bool) (i h : ℕ),
    2 * wtot (zl N w i h) + 3 ^ h = 3 ^ (h + w.count false)
  | [], i, h => by simp [zl, wtot]
  | true :: w, i, h => by simpa [zl, List.count_cons] using two_wtot N w (i + 1) h
  | false :: w, i, h => by
    have ih := two_wtot N w (i + 1) (h + 1)
    simp only [zl, wtot, List.count_cons]
    simp at *
    have e : h + 1 + w.count false = h + (w.count false + 1) := by ring
    rw [e] at ih
    rw [pow_succ 3 h] at ih
    linarith [ih]

theorem E_formula (N : ℕ) (w : List Bool) : 2 * (1 + wtot (zl N w 0 0)) = 3 ^ w.count false + 1 := by
  have := two_wtot N w 0 0
  simp at this
  omega

theorem fsum_le_bound (S B : ℕ) : ∀ l : List (ℕ × ℕ), (∀ p ∈ l, p.2 / S < B) → fsum S l ≤ B * wtot l
  | [], _ => by simp [fsum, wtot]
  | (w, a) :: t, h => by
    have h1 : a / S < B := h (w, a) (by simp)
    have ih := fsum_le_bound S B t (fun p hp => h p (by simp [hp]))
    simp only [fsum, wtot]
    calc w * (a / S) + fsum S t ≤ w * B + B * wtot t := Nat.add_le_add (Nat.mul_le_mul_left w h1.le) ih
      _ = B * (w + wtot t) := by ring

theorem lo_bound (S B C : ℕ) (hC : C / S < B) (l : List (ℕ × ℕ)) (h : ∀ p ∈ l, p.2 / S < B) :
    C / S + fsum S l < B * (1 + wtot l) := by
  have := fsum_le_bound S B l h
  calc C / S + fsum S l < B + B * wtot l := by omega
    _ = B * (1 + wtot l) := by ring

/-- m=24 (also m=23) instance: B = 2^88, z <= 20 zeros: lo + E + 2^64 < 2^128, so the __uint128_t arithmetic of
ceil_shift(lo+E, 64) cannot overflow. -/
theorem fits128 (z lo E : ℕ) (hE : 2 * E = 3 ^ z + 1) (hz : z ≤ 20) (hlo : lo < 2 ^ 88 * E) :
    lo + E + 2 ^ 64 < 2 ^ 128 := by
  have h3 : 3 ^ z ≤ 3 ^ 20 := Nat.pow_le_pow_right (by norm_num) hz
  have hE' : E ≤ 1743392201 := by norm_num at h3; omega
  have : 2 ^ 88 * E ≤ 2 ^ 88 * 1743392201 := Nat.mul_le_mul_left _ hE'
  norm_num at this ⊢
  omega

end Bounds128

#print axioms Bounds128.E_formula
#print axioms Bounds128.lo_bound
#print axioms Bounds128.fits128
