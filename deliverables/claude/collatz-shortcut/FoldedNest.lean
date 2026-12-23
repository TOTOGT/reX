import Mathlib

/-!
Nesting of the folded key sets in `k`: for the shortcut map `T`, `T^[k+1] (2*r) = T^[k] r` and the number of
odd steps along the first `k+1` steps from `2r` equals that of the first `k` steps from `r`
(the extra first step is even).  Hence `R_{k,m} ⊆ R_{k+1,m}` for `R_{k,m} = {(3^b mod 2^m, T^k r mod 2^m)}`
(r < 2^k), and the folded cut-rank is non-decreasing in `k`.
-/

namespace FoldedNest

def T (x : ℤ) : ℤ := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

/-- number of odd steps among the first `k` steps from `x` -/
def odds : ℕ → ℤ → ℕ
  | 0, _ => 0
  | k + 1, x => (if x % 2 = 1 then 1 else 0) + odds k (T x)

theorem T_two_mul (r : ℤ) : T (2 * r) = r := by unfold T; split_ifs <;> omega

theorem iter_two_mul (k : ℕ) (r : ℤ) : T^[k + 1] (2 * r) = T^[k] r := by
  rw [Function.iterate_succ_apply, T_two_mul]

theorem odds_two_mul (k : ℕ) (r : ℤ) : odds (k + 1) (2 * r) = odds k r := by
  simp [odds, T_two_mul]

/-- the key pair of `r` at level `k` reappears at level `k+1` from `2r < 2^(k+1)`. -/
theorem key_nested (k : ℕ) (r : ℤ) (hr : 0 ≤ r ∧ r < 2 ^ k) :
    ∃ r' : ℤ, 0 ≤ r' ∧ r' < 2 ^ (k + 1) ∧ T^[k + 1] r' = T^[k] r ∧ odds (k + 1) r' = odds k r :=
  ⟨2 * r, by omega, by rw [pow_succ]; omega, iter_two_mul k r, odds_two_mul k r⟩

end FoldedNest

#print axioms FoldedNest.key_nested
