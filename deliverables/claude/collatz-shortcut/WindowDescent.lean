import Mathlib
import ShortcutSelection

/-!
Size-conditioned window descent (hand proof in `c2e-window-descent/c2e-note.md`).
For `x : ℤ`, the `L`-step window of the shortcut map `T` with `b = odd (itin L x)` odd steps satisfies
`2^L * T^L x = 3^b x + off`, with `0 ≤ off` and `2^b * off ≤ 2^L (3^b - 2^b)`.
Consequences proved here (no `sorry`):
* `3^b < 2^L` and `2^L (3^b - 2^b) < 2^b (2^L - 3^b) x`  ⟹  `T^L x < x`;
* the same under `x ≥ 2^L` and the gap inequality `3^b - 2^b < 2^b (2^L - 3^b)`;
* `0 < x` and `2^L < 3^b`  ⟹  `x < T^L x`.
Not proved here: that the gap inequality holds for all `b` (checked for `b ≤ 20000` only).
-/
namespace WindowDescent
open ShortcutSelection

lemma off_nonneg : ∀ w : List Bool, 0 ≤ off w
  | [] => by simp [off]
  | false :: w => by have := off_nonneg w; simp [off]; omega
  | true :: w => by have := off_nonneg w; simp only [off]; positivity

lemma off_le : ∀ w : List Bool,
    (2 : ℤ) ^ (odd w) * off w ≤ 2 ^ w.length * (3 ^ (odd w) - 2 ^ (odd w))
  | [] => by simp [off, odd]
  | false :: w => by
    have ih := off_le w
    have h1 : odd (false :: w) = odd w := by simp [odd]
    have h2 : (false :: w).length = w.length + 1 := rfl
    have h3 : off (false :: w) = 2 * off w := rfl
    rw [h1, h2, h3, pow_succ]; nlinarith
  | true :: w => by
    have ih := off_le w
    have hb := odd_le_length w
    have h1 : odd (true :: w) = odd w + 1 := by simp [odd]; omega
    have h2 : (true :: w).length = w.length + 1 := rfl
    have h3 : off (true :: w) = 3 ^ (odd w) + 2 * off w := rfl
    have hp : (2:ℤ) ^ (odd w) ≤ 2 ^ w.length := pow_le_pow_right₀ (by norm_num) hb
    have h3p : (0:ℤ) < 3 ^ (odd w) := by positivity
    rw [h1, h2, h3]
    simp only [pow_succ]
    nlinarith [mul_le_mul_of_nonneg_left hp h3p.le]

lemma window (L : ℕ) (x : ℤ) :
    2 ^ L * Tn L x = 3 ^ (odd (itin L x)) * x + off (itin L x) ∧ 0 ≤ off (itin L x) ∧
    (2 : ℤ) ^ (odd (itin L x)) * off (itin L x) ≤ 2 ^ L * (3 ^ (odd (itin L x)) - 2 ^ (odd (itin L x))) := by
  have h := affine_composition (itin L x) x (follows_itin L x)
  rw [itin_length] at h
  have h2 := off_le (itin L x)
  rw [itin_length] at h2
  exact ⟨h, off_nonneg _, h2⟩

theorem descent_of_threshold (L : ℕ) (x : ℤ)
    (h3 : (3 : ℤ) ^ (odd (itin L x)) < 2 ^ L)
    (hx : (2 : ℤ) ^ L * (3 ^ (odd (itin L x)) - 2 ^ (odd (itin L x))) <
          2 ^ (odd (itin L x)) * (2 ^ L - 3 ^ (odd (itin L x))) * x) :
    Tn L x < x := by
  obtain ⟨h, _, hle⟩ := window L x
  set b := odd (itin L x)
  have hpb : (0:ℤ) < 2 ^ b := by positivity
  have hpL : (0:ℤ) < 2 ^ L := by positivity
  have : (2:ℤ) ^ b * off (itin L x) < 2 ^ b * ((2 ^ L - 3 ^ b) * x) := by nlinarith
  have h4 : off (itin L x) < (2 ^ L - 3 ^ b) * x := lt_of_mul_lt_mul_left this hpb.le
  have : (2:ℤ) ^ L * Tn L x < 2 ^ L * x := by nlinarith
  exact lt_of_mul_lt_mul_left this hpL.le

theorem descent_of_size (L : ℕ) (x : ℤ) (hxL : (2 : ℤ) ^ L ≤ x)
    (h3 : (3 : ℤ) ^ (odd (itin L x)) < 2 ^ L)
    (hgap : (3 : ℤ) ^ (odd (itin L x)) - 2 ^ (odd (itin L x)) <
            2 ^ (odd (itin L x)) * (2 ^ L - 3 ^ (odd (itin L x)))) :
    Tn L x < x := by
  apply descent_of_threshold L x h3
  set b := odd (itin L x)
  have hpL : (0:ℤ) < 2 ^ L := by positivity
  have hg : (0:ℤ) < 2 ^ b * (2 ^ L - 3 ^ b) := by
    have : (0:ℤ) < 2 ^ L - 3 ^ b := by linarith
    positivity
  calc (2:ℤ) ^ L * (3 ^ b - 2 ^ b) < 2 ^ L * (2 ^ b * (2 ^ L - 3 ^ b)) :=
        mul_lt_mul_of_pos_left hgap hpL
    _ = (2 ^ b * (2 ^ L - 3 ^ b)) * 2 ^ L := by ring
    _ ≤ (2 ^ b * (2 ^ L - 3 ^ b)) * x := mul_le_mul_of_nonneg_left hxL hg.le

theorem ascent (L : ℕ) (x : ℤ) (hx : 0 < x) (h3 : (2 : ℤ) ^ L < 3 ^ (odd (itin L x))) :
    x < Tn L x := by
  obtain ⟨h, h0, _⟩ := window L x
  set b := odd (itin L x)
  have hpL : (0:ℤ) < 2 ^ L := by positivity
  have : (2:ℤ) ^ L * x < 2 ^ L * Tn L x := by nlinarith
  exact lt_of_mul_lt_mul_left this hpL.le

end WindowDescent

#print axioms WindowDescent.descent_of_threshold
#print axioms WindowDescent.descent_of_size
#print axioms WindowDescent.ascent
