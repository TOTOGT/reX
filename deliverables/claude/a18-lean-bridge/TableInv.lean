import Mathlib
import DivThree

/-!
Table recurrence of generate.cpp (A_j = 2^j * Y_j, Y_j = 3^(-j) mod 2^(k+m-j)), formalised from `DivThree.step`.
N = k+m is the total precision.  Y 0 = 1; Y (j+1) = step (N-j-1) (Y j).
-/
namespace TableInv

/-- Y_j table of generate.cpp (precision N, shrinking by one bit per step). -/
def Y (N : ℕ) : ℕ → ℕ
  | 0 => 1
  | j + 1 => step (N - j - 1) (Y N j)

/-- A_j = 2^j * Y_j. -/
def A (N j : ℕ) : ℕ := 2 ^ j * Y N j

theorem Y_inv (N : ℕ) : ∀ j, j ≤ N → (3 ^ j * Y N j) % 2 ^ (N - j) = 1 % 2 ^ (N - j)
  | 0, _ => by simp [Y]
  | j + 1, hj => by
    have ih := Y_inv N j (by omega)
    have h1 : N - j = (N - j - 1) + 1 := by omega
    have h2 : N - (j + 1) = N - j - 1 := by omega
    rw [h1] at ih
    have := step_inv j (N - j - 1) (Y N j) ih
    simp only [Y]
    rw [h2]
    exact this

theorem Y_lt (N : ℕ) : ∀ j, 0 < j → j ≤ N → Y N j < 2 ^ (N - j)
  | 0, h, _ => by omega
  | j + 1, _, hj => by
    have h2 : N - (j + 1) = N - j - 1 := by omega
    simp only [Y]
    rw [h2]
    exact step_lt _ _

/-- A_j = (2/3)^j mod 2^N: 3^j * A_j = 2^j (mod 2^N), for j <= N. -/
theorem A_inv (N j : ℕ) (hj : j ≤ N) : (3 ^ j * A N j) % 2 ^ N = 2 ^ j % 2 ^ N := by
  have h := Y_inv N j hj
  have h0 : 3 ^ j * Y N j ≡ 1 [MOD 2 ^ (N - j)] := h
  have h3 : 2 ^ j * (3 ^ j * Y N j) ≡ 2 ^ j * 1 [MOD 2 ^ j * 2 ^ (N - j)] := Nat.ModEq.mul_left' _ h0
  have h4 : 2 ^ j * 2 ^ (N - j) = 2 ^ N := by rw [← pow_add]; congr 1; omega
  rw [h4] at h3
  have h5 : 3 ^ j * A N j = 2 ^ j * (3 ^ j * Y N j) := by unfold A; ring
  show 3 ^ j * A N j ≡ 2 ^ j [MOD 2 ^ N]
  rw [h5]; simpa using h3

/-- A_j is below 2^N for 0 < j <= N, so it fits the claimed word bounds before rescaling. -/
theorem A_lt (N j : ℕ) (hj0 : 0 < j) (hj : j ≤ N) : A N j < 2 ^ N := by
  have h := Y_lt N j hj0 hj
  have h4 : 2 ^ j * 2 ^ (N - j) = 2 ^ N := by rw [← pow_add]; congr 1; omega
  unfold A
  calc 2 ^ j * Y N j < 2 ^ j * 2 ^ (N - j) := Nat.mul_lt_mul_of_pos_left h (by positivity)
    _ = 2 ^ N := h4

end TableInv

#print axioms TableInv.A_inv
#print axioms TableInv.A_lt
