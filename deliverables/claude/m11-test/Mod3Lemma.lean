import Mathlib
import ShortcutSelection

/-!
# Mod-3 lemma for the shortcut map (used in the k*(11)=521 lower-bound counting)

If at least one odd step occurs in the first `k` steps from `r`, then `3 ∤ Tn k r`.
Proof: `2^k · Tn k r = 3^b r + off w` with `b = odd w ≥ 1`, and `off w ≢ 0 (mod 3)`
(only the last odd step contributes a term not divisible by 3).
-/

namespace ShortcutSelection

lemma off_eq_zero_of_odd_zero : ∀ w : List Bool, odd w = 0 → off w = 0
  | [] , _ => by simp [off]
  | false :: w, h => by
      have h' : odd w = 0 := by simpa [odd] using h
      simp [off, off_eq_zero_of_odd_zero w h']
  | true :: w, h => by simp [odd] at h

lemma off_not_dvd_three : ∀ w : List Bool, 1 ≤ odd w → ¬ (3 : ℤ) ∣ off w
  | [] , h => by simp [odd] at h
  | false :: w, h => by
      have h' : 1 ≤ odd w := by simpa [odd] using h
      have ih := off_not_dvd_three w h'
      simp only [off]
      intro hd
      apply ih
      omega
  | true :: w, h => by
      simp only [off]
      by_cases hw : odd w = 0
      · have h0 := off_eq_zero_of_odd_zero w hw
        rw [hw, h0]; norm_num
      · have ih := off_not_dvd_three w (by omega)
        have h3 : (3 : ℤ) ∣ 3 ^ odd w := dvd_pow_self 3 hw
        intro hd
        apply ih
        omega

theorem Tn_not_dvd_three (k : ℕ) (r : ℤ) (h : 1 ≤ odd (itin k r)) : ¬ (3 : ℤ) ∣ Tn k r := by
  have ha := affine_composition (itin k r) r (follows_itin k r)
  rw [itin_length] at ha
  have ho := off_not_dvd_three (itin k r) h
  intro hd
  apply ho
  have h3 : (3 : ℤ) ∣ 3 ^ odd (itin k r) := dvd_pow_self 3 (by omega)
  have e : off (itin k r) = 2 ^ k * Tn k r - 3 ^ odd (itin k r) * r := by linarith
  rw [e]
  exact dvd_sub (dvd_mul_of_dvd_right hd _) (dvd_mul_of_dvd_left h3 _)

end ShortcutSelection

#print axioms ShortcutSelection.Tn_not_dvd_three
