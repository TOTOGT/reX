import Mathlib
import ShortcutSelection
import TnUpperBound
import SparseZero

/-!
Mod-3^n form of the endpoint. For a start `r` with 0 ≤ r < 2^k and n odd steps,
the endpoint E = Tn k r is the unique integer in [0,3^n) with 2^k * E ≡ off(itin k r) (mod 3^n).
-/
namespace ModThree
open ShortcutSelection

theorem endpoint_residue (k : ℕ) (r : ℤ) (h0 : 0 ≤ r) (hk : r < 2 ^ k) :
    0 ≤ Tn k r ∧ Tn k r < 3 ^ (odd (itin k r)) ∧
    (3 : ℤ) ^ (odd (itin k r)) ∣ 2 ^ k * Tn k r - off (itin k r) := by
  have hf := follows_itin k r
  have hA := affine_composition (itin k r) r hf
  rw [itin_length] at hA
  have hle := TnUpperBound.Tn_le k r h0 hk
  refine ⟨?_, by omega, ?_⟩
  · exact Tn_nonneg k r h0
  · exact ⟨r, by linarith⟩

/-- Uniqueness: two integers in [0,3^n) with the same residue condition are equal. -/
theorem endpoint_unique (n k : ℕ) (E F D : ℤ) (hE0 : 0 ≤ E) (hE : E < 3 ^ n) (hF0 : 0 ≤ F) (hF : F < 3 ^ n)
    (h1 : (3 : ℤ) ^ n ∣ 2 ^ k * E - D) (h2 : (3 : ℤ) ^ n ∣ 2 ^ k * F - D) : E = F := by
  have hd : (3 : ℤ) ^ n ∣ 2 ^ k * (E - F) := by
    have e : (2:ℤ) ^ k * (E - F) = (2 ^ k * E - D) - (2 ^ k * F - D) := by ring
    rw [e]; exact dvd_sub h1 h2
  have hc : IsCoprime ((3 : ℤ) ^ n) (2 ^ k) :=
    IsCoprime.pow (by norm_num [Int.isCoprime_iff_gcd_eq_one])
  have := hc.dvd_of_dvd_mul_left hd
  obtain ⟨q, hq⟩ := this
  have : q = 0 := by
    have hp : (0 : ℤ) < 3 ^ n := by positivity
    rcases lt_trichotomy q 0 with h | h | h
    · nlinarith
    · exact h
    · nlinarith
  subst this; linarith

/-- Two-zero specialisation: for a start `r < 2^k` whose itinerary is `1^a 0 1^b 0 1^c`,
the endpoint is the unique integer in [0,3^(a+b+c)) with 2^k E ≡ off(tz a b c) mod 3^(a+b+c). -/
theorem endpoint_tz_residue (a b c : ℕ) (r : ℤ) (h0 : 0 ≤ r) (hk : r < 2 ^ (a + b + c + 2))
    (h : itin (a + b + c + 2) r = SparseZero.tz a b c) :
    0 ≤ Tn (a + b + c + 2) r ∧ Tn (a + b + c + 2) r < 3 ^ (a + b + c) ∧
    (3 : ℤ) ^ (a + b + c) ∣ 2 ^ (a + b + c + 2) * Tn (a + b + c + 2) r - off (SparseZero.tz a b c) := by
  have := endpoint_residue (a + b + c + 2) r h0 hk
  rw [h, SparseZero.tz_odd] at this
  exact this
end ModThree

#print axioms ModThree.endpoint_residue
#print axioms ModThree.endpoint_unique
#print axioms ModThree.endpoint_tz_residue
