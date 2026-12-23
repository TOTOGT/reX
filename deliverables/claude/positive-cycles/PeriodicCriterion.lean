import Mathlib

/-!
Arithmetic core of the eventually periodic integer criterion
(ChatGPT checkpoint 20261223T062055Z): for integers `A U D E q` with `q ≠ 0` and `IsCoprime U q`,
there are integers `x y` with `A*x = U*y - D` and `q*y = E`  iff  `A*q ∣ U*E - D*q`.
Only this divisibility step is formalized; the identification of `A, U, D, E, q` with the
Collatz affine data of a prefix/period word is NOT part of this file.
-/

namespace PeriodicCriterion

theorem criterion (A U D E q : ℤ) (hq : q ≠ 0) (hc : IsCoprime U q) :
    (∃ x y : ℤ, A * x = U * y - D ∧ q * y = E) ↔ A * q ∣ U * E - D * q := by
  constructor
  · rintro ⟨x, y, h1, h2⟩
    refine ⟨x, ?_⟩
    have : U * E - D * q = A * q * x := by
      rw [← h2]; linear_combination (-q) * h1
    rw [this]
  · rintro ⟨k, hk⟩
    have h1 : q ∣ U * E := by
      have : U * E = q * (A * k + D) := by linear_combination hk
      exact ⟨_, this⟩
    have h2 : q ∣ E := hc.symm.dvd_of_dvd_mul_left h1
    obtain ⟨y, hy⟩ := h2
    refine ⟨k, y, ?_, hy.symm⟩
    have : q * (A * k) = q * (U * y - D) := by
      rw [hy] at hk; linear_combination (-1 : ℤ) * hk
    exact mul_left_cancel₀ hq this

/-- Uniqueness of the starting value. -/
theorem unique (A U D E q x x' y y' : ℤ) (hA : A ≠ 0) (hq : q ≠ 0)
    (h1 : A * x = U * y - D) (h2 : q * y = E) (h1' : A * x' = U * y' - D) (h2' : q * y' = E) :
    x = x' ∧ y = y' := by
  have hy : y = y' := mul_left_cancel₀ hq (h2.trans h2'.symm)
  subst hy
  exact ⟨mul_left_cancel₀ hA (h1.trans h1'.symm), rfl⟩

/-- `q = 2^n - 3^b` is odd (and nonzero) for `n ≥ 1`. -/
theorem q_odd (n b : ℕ) (hn : 1 ≤ n) : Odd ((2 : ℤ) ^ n - 3 ^ b) := by
  have h2 : Even ((2 : ℤ) ^ n) := (Int.even_pow.2 ⟨even_two, by omega⟩)
  have h3 : Odd ((3 : ℤ) ^ b) := Odd.pow (by decide)
  exact h2.sub_odd h3

theorem q_ne_zero (n b : ℕ) (hn : 1 ≤ n) : (2 : ℤ) ^ n - 3 ^ b ≠ 0 := by
  obtain ⟨k, hk⟩ := q_odd n b hn
  omega

theorem coprime_two_pow_q (n b : ℕ) (hn : 1 ≤ n) : IsCoprime ((2 : ℤ) ^ n) ((2 : ℤ) ^ n - 3 ^ b) := by
  obtain ⟨k, hk⟩ := q_odd n b hn
  have : IsCoprime (2 : ℤ) ((2 : ℤ) ^ n - 3 ^ b) := ⟨-k, 1, by rw [hk]; ring⟩
  exact this.pow_left

end PeriodicCriterion

#print axioms PeriodicCriterion.criterion
#print axioms PeriodicCriterion.unique
#print axioms PeriodicCriterion.q_ne_zero
#print axioms PeriodicCriterion.coprime_two_pow_q
