import Mathlib
import ShortcutSelection

/-!
All-odd suffix: if `y + 1 = 2^L * u` then the first `L` steps from `y` are all odd and
`T^L y = 3^L * u - 1`.  (Core endpoint formula of the all-odd transfer lemma.)
-/
namespace AllOddSuffix
open ShortcutSelection

lemma Tn_succ_right' (k : ℕ) (x : ℤ) : Tn (k + 1) x = T (Tn k x) := by
  induction k generalizing x with
  | zero => simp [Tn]
  | succ k ih => rw [show Tn (k + 1 + 1) x = Tn (k + 1) (T x) from rfl, ih]; rfl

/-- One odd step from `y = 2^(L+1) u - 1`. -/
lemma T_allodd_step (L : ℕ) (u : ℤ) : T (2 ^ (L + 1) * u - 1) = 3 * (2 ^ L * u) - 1 := by
  have e : (2:ℤ) ^ (L + 1) * u = 2 * (2 ^ L * u) := by ring
  rw [e]
  have hodd : (2 * (2 ^ L * u) - 1) % 2 = 1 := by omega
  have h := T_odd hodd
  linarith

theorem Tn_allodd (L : ℕ) : ∀ u : ℤ, Tn L (2 ^ L * u - 1) = 3 ^ L * u - 1 := by
  induction L with
  | zero => intro u; simp [Tn]
  | succ L ih =>
    intro u
    have : Tn (L + 1) (2 ^ (L + 1) * u - 1) = Tn L (T (2 ^ (L + 1) * u - 1)) := rfl
    rw [this, T_allodd_step, show (3:ℤ) * (2 ^ L * u) = 2 ^ L * (3 * u) by ring, ih (3 * u)]
    ring

/-- Every one of the first `L` steps is odd. -/
theorem par_allodd (L : ℕ) : ∀ u : ℤ, ∀ i < L, par (Tn i (2 ^ L * u - 1)) = true := by
  intro u i hi
  -- Tn i (2^L u - 1) = 3^i 2^(L-i) u - 1, odd since L - i >= 1
  have key : ∀ j : ℕ, ∀ w : ℤ, Tn j (2 ^ (j + 1) * w - 1) = 3 ^ j * (2 * w) - 1 := by
    intro j w
    have := Tn_allodd j (2 * w)
    rw [show (2:ℤ) ^ (j + 1) * w = 2 ^ j * (2 * w) by ring]
    exact this
  obtain ⟨d, rfl⟩ : ∃ d, L = i + 1 + d := ⟨L - (i + 1), by omega⟩
  have e : (2:ℤ) ^ (i + 1 + d) * u - 1 = 2 ^ (i + 1) * (2 ^ d * u) - 1 := by ring
  rw [e, key]
  unfold par
  have h3 : (3:ℤ) ^ i % 2 = 1 := by
    have := Int.emod_emod_of_dvd (3 ^ i) (by norm_num : (2:ℤ) ∣ 2)
    rcases Int.emod_two_eq_zero_or_one ((3:ℤ) ^ i) with h | h
    · exfalso
      have : (2:ℤ) ∣ 3 ^ i := Int.dvd_of_emod_eq_zero h
      have h2 : Prime (2:ℤ) := Int.prime_two
      have := h2.dvd_of_dvd_pow this
      omega
    · exact h
  have : (3 ^ i * (2 * (2 ^ d * u)) - 1 : ℤ) % 2 = 1 := by
    have : (3 ^ i * (2 * (2 ^ d * u)) : ℤ) = 2 * (3 ^ i * (2 ^ d * u)) := by ring
    omega
  simp [this]

end AllOddSuffix
