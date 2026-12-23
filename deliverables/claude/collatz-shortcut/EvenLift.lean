import Mathlib

namespace EvenLift

/-- even lift of an endpoint t at slope level n (P = 3^n). -/
def elift (P t : ℕ) : ℕ := (t + P * (t % 2)) / 2

/-- It is halving mod P: 2 * elift t = t (mod P), with result below P. -/
theorem halve (P t : ℕ) (hP2 : P % 2 = 1) (htP : t < P) :
    elift P t < P ∧ (2 * elift P t) % P = t % P := by
  unfold elift
  by_cases h : t % 2 = 0
  · rw [h, mul_zero]
    refine ⟨by omega, ?_⟩
    have : 2 * ((t + 0) / 2) = t := by omega
    rw [this]
  · rw [show t % 2 = 1 by omega, mul_one]
    refine ⟨by omega, ?_⟩
    have : 2 * ((t + P) / 2) = t + P := by omega
    rw [this]
    simp

/-- The even lift preserves V_n: t in [1,P), 3 does not divide t, 3 | P. -/
theorem preserves (P t : ℕ) (hP3 : P % 3 = 0) (hP2 : P % 2 = 1) (ht : 1 ≤ t) (htP : t < P)
    (h3 : t % 3 ≠ 0) :
    1 ≤ elift P t ∧ elift P t < P ∧ elift P t % 3 ≠ 0 := by
  unfold elift
  by_cases h : t % 2 = 0
  · rw [h, mul_zero]; omega
  · rw [show t % 2 = 1 by omega, mul_one]; omega

end EvenLift
