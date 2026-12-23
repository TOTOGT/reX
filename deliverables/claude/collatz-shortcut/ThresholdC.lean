import Mathlib
import Threshold

/-!
The constant c(m) = least j with 3^j ≥ 2^(m+1), and the general lower bound d + c(m) ≤ k for every k
with `Full k m`, for all m ≥ 5 (d = 2^(m-2)). Side conditions b = c-1 ≥ 1 and b < d are proved.
-/
namespace ThresholdC
open ShortcutSelection

lemma exists_c (m : ℕ) : ∃ j : ℕ, 2 ^ (m + 1) ≤ 3 ^ j :=
  ⟨m + 1, Nat.pow_le_pow_left (by norm_num) _⟩

noncomputable def cc (m : ℕ) : ℕ := Nat.find (exists_c m)

lemma cc_spec (m : ℕ) : 2 ^ (m + 1) ≤ 3 ^ cc m := Nat.find_spec (exists_c m)

lemma cc_min (m j : ℕ) (hj : j < cc m) : 3 ^ j < 2 ^ (m + 1) := by
  have := Nat.find_min (exists_c m) hj
  omega

lemma two_pow_gt (m : ℕ) (hm : 5 ≤ m) : m < 2 ^ (m - 2) := by
  induction m, hm using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have : 2 ^ (n + 1 - 2) = 2 * 2 ^ (n - 2) := by
      rw [show n + 1 - 2 = (n - 2) + 1 by omega, pow_succ]; ring
    omega

lemma cc_ge_two (m : ℕ) (hm : 1 ≤ m) : 2 ≤ cc m := by
  by_contra h
  have h1 : cc m ≤ 1 := by omega
  have := cc_spec m
  have h3 : 3 ^ cc m ≤ 3 := by
    interval_cases hc : cc m <;> norm_num
  have : 2 ^ (m + 1) ≥ 4 := by
    calc 2 ^ (m + 1) ≥ 2 ^ 2 := Nat.pow_le_pow_right (by norm_num) (by omega)
      _ = 4 := by norm_num
  omega

lemma cc_pred_lt (m : ℕ) (hm : 5 ≤ m) : cc m - 1 < 2 ^ (m - 2) := by
  have hmin := cc_min m (cc m - 1) (by have := cc_ge_two m (by omega); omega)
  have h2 : 2 ^ (cc m - 1) ≤ 3 ^ (cc m - 1) := Nat.pow_le_pow_left (by norm_num) _
  have hlt : cc m - 1 < m + 1 := by
    by_contra h
    have : 2 ^ (m + 1) ≤ 2 ^ (cc m - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  have := two_pow_gt m hm
  omega

/-- The general lower bound: for m ≥ 5, any k with `Full k m` satisfies 2^(m-2) + c(m) ≤ k. -/
theorem lower_general (m k : ℕ) (hm : 5 ≤ m) (hF : Threshold.Full k m) :
    2 ^ (m - 2) + cc m ≤ k := by
  have hc2 := cc_ge_two m (by omega)
  have hb3 : ((3 : ℕ) ^ (cc m - 1) : ℕ) < 2 * 2 ^ m := by
    have := cc_min m (cc m - 1) (by omega)
    calc 3 ^ (cc m - 1) < 2 ^ (m + 1) := this
      _ = 2 * 2 ^ m := by ring
  have h := Threshold.lower_bound m (cc m - 1) k (by omega) (by omega) (cc_pred_lt m hm)
    (by exact_mod_cast hb3) hF
  omega

end ThresholdC
