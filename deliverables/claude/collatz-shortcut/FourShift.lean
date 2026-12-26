import Mathlib

namespace FourShift

/-- For v not divisible by 3, some shift 2^j * v with j ≤ 3 lands in {2, 8} mod 9. -/
theorem four_shift (v : ℕ) (h3 : v % 3 ≠ 0) :
    ∃ j : ℕ, j ≤ 3 ∧ ((2 ^ j * v) % 9 = 2 ∨ (2 ^ j * v) % 9 = 8) := by
  have key : ∀ r : Fin 9, (r : ℕ) % 3 ≠ 0 →
      ∃ j : Fin 4, ((2 ^ (j : ℕ) * (r : ℕ)) % 9 = 2 ∨ (2 ^ (j : ℕ) * (r : ℕ)) % 9 = 8) := by
    decide
  have hr : (v % 9) % 3 ≠ 0 := by omega
  obtain ⟨j, hv⟩ := key ⟨v % 9, Nat.mod_lt _ (by norm_num)⟩ hr
  refine ⟨j, by omega, ?_⟩
  have e : (2 ^ (j : ℕ) * v) % 9 = (2 ^ (j : ℕ) * (v % 9)) % 9 := by
    rw [Nat.mul_mod_mod]
  rw [e]
  exact hv

end FourShift
