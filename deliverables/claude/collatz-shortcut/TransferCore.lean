import Mathlib

/-!
Arithmetic core of the all-odd transfer lemma: if `3 ∤ M`, `0 < M` and `2M ≤ P`, then every residue
class mod `M` has a representative `u ∈ [1,P]` avoiding any prescribed class `c0` mod 3.
(Two representatives `v`, `v+M` lie in `[1,P]`; they differ mod 3 because `3 ∤ M`.)
-/
namespace TransferCore

theorem cover (M P c0 a : ℕ) (hM : M % 3 ≠ 0) (hM0 : 0 < M) (hP : 2 * M ≤ P) :
    ∃ u, 1 ≤ u ∧ u ≤ P ∧ u % 3 ≠ c0 ∧ u % M = a % M := by
  have hr : a % M < M := Nat.mod_lt _ hM0
  by_cases h0 : a % M = 0
  · -- representatives M and 2M
    by_cases hc : M % 3 = c0
    · refine ⟨2 * M, by omega, by omega, ?_, ?_⟩
      · omega
      · rw [h0]; simp
    · refine ⟨M, by omega, by omega, hc, ?_⟩
      rw [h0]; simp
  · -- representatives r and r + M
    by_cases hc : (a % M) % 3 = c0
    · refine ⟨a % M + M, by omega, by omega, ?_, ?_⟩
      · omega
      · rw [Nat.add_mod_right, Nat.mod_mod]
    · refine ⟨a % M, by omega, by omega, hc, Nat.mod_mod _ _⟩

end TransferCore
