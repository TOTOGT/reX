import Mathlib

namespace OddLift

/-- odd lift of an endpoint t at slope level n (P = 3^n). -/
def olift (P t : ℕ) : ℕ := (3 * (t + P * (1 - t % 2)) + 1) / 2

/-- Forward: V_n maps into S_{n+1}. -/
theorem fwd (P t : ℕ) (hP3 : P % 3 = 0) (hP2 : P % 2 = 1) (ht : 1 ≤ t) (htP : t < P)
    (h3 : t % 3 ≠ 0) :
    olift P t < 3 * P ∧ (olift P t % 9 = 2 ∨ olift P t % 9 = 8) := by
  unfold olift
  by_cases h : t % 2 = 0
  · rw [show 1 - t % 2 = 1 by omega, mul_one]
    omega
  · rw [show 1 - t % 2 = 0 by omega, mul_zero]
    omega

/-- Surjective: every v < 3P with v mod 9 in {2,8} is the lift of some t in V_n. -/
theorem surj (P v : ℕ) (hP3 : P % 3 = 0) (hP2 : P % 2 = 1) (hP : 3 ≤ P) (hv : v < 3 * P)
    (h9 : v % 9 = 2 ∨ v % 9 = 8) :
    ∃ t, 1 ≤ t ∧ t < P ∧ t % 3 ≠ 0 ∧ olift P t = v := by
  by_cases hw : (2 * v - 1) / 3 < P
  · refine ⟨(2 * v - 1) / 3, ?_, hw, ?_, ?_⟩
    · omega
    · omega
    · unfold olift
      rw [show 1 - ((2 * v - 1) / 3) % 2 = 0 by omega, mul_zero]
      omega
  · refine ⟨(2 * v - 1) / 3 - P, ?_, ?_, ?_, ?_⟩
    · omega
    · omega
    · omega
    · unfold olift
      rw [show 1 - ((2 * v - 1) / 3 - P) % 2 = 1 by omega, mul_one]
      omega

end OddLift
