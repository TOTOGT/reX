import Mathlib
import DivThree
import TableInv

/-!
Chunk starts of generate.cpp.  Each thread starts at j = begin from Z = (3^(-1))^begin mod 2^(N-begin) (mpz_powm)
and runs the same `step` recurrence.  We show this reproduces the sequential table: any Z with 3^j Z = 1 (mod 2^(N-j))
is congruent to Y N j, and the chunk sequence then equals Y N (j+t) exactly for t >= 1.
-/
namespace ChunkStart
open TableInv

theorem inv_unique (N j Z : ℕ) (hj : j ≤ N) (hZ : (3 ^ j * Z) % 2 ^ (N - j) = 1 % 2 ^ (N - j)) :
    Z ≡ Y N j [MOD 2 ^ (N - j)] := by
  have h1 : 3 ^ j * Z ≡ 1 [MOD 2 ^ (N - j)] := hZ
  have h2 : 3 ^ j * Y N j ≡ 1 [MOD 2 ^ (N - j)] := Y_inv N j hj
  calc Z = 1 * Z := by ring
    _ ≡ (3 ^ j * Y N j) * Z [MOD 2 ^ (N - j)] := (h2.symm).mul_right Z
    _ = Y N j * (3 ^ j * Z) := by ring
    _ ≡ Y N j * 1 [MOD 2 ^ (N - j)] := h1.mul_left _
    _ = Y N j := by ring

/-- step depends only on Y mod 2^e. -/
theorem step_congr (e Y Y' : ℕ) (h : Y ≡ Y' [MOD 2 ^ e]) : step e Y = step e Y' := by
  have : Y % 2 ^ e = Y' % 2 ^ e := h
  unfold step
  simp only [this]

/-- chunk sequence started at j0 from Z. -/
def Ych (N j0 Z : ℕ) : ℕ → ℕ
  | 0 => Z
  | t + 1 => step (N - (j0 + t) - 1) (Ych N j0 Z t)

theorem Ych_eq (N j0 Z : ℕ) (hZ : Z ≡ Y N j0 [MOD 2 ^ (N - j0)]) :
    ∀ t, j0 + t ≤ N → Ych N j0 Z (t + 1) = Y N (j0 + t + 1)
  | 0, ht => by
    
    simp only [Ych, Y]
    have hh : Z ≡ Y N j0 [MOD 2 ^ (N - j0 - 1)] :=
      Nat.ModEq.of_dvd (pow_dvd_pow 2 (by omega)) hZ
    simpa using step_congr (N - j0 - 1) Z (Y N j0) hh
  | t + 1, ht => by
    have ih := Ych_eq N j0 Z hZ t (by omega)
    
    have e : Ych N j0 Z (t + 1 + 1) = step (N - (j0 + (t + 1)) - 1) (Ych N j0 Z (t + 1)) := rfl
    rw [e, ih]
    have : j0 + (t + 1) + 1 = (j0 + t + 1) + 1 := by ring
    rw [this]
    simp only [Y]
    have e2 : N - (j0 + (t + 1)) - 1 = N - (j0 + t + 1) - 1 := by omega
    rw [e2]

/-- Final statement: a thread started at j0 from any inverse of 3^j0 (e.g. the powm result) reproduces the sequential table
for all later j (with j <= N). -/
theorem chunk_matches (N j0 Z : ℕ) (hj0 : j0 ≤ N) (hZ : (3 ^ j0 * Z) % 2 ^ (N - j0) = 1 % 2 ^ (N - j0)) (t : ℕ)
    (ht : j0 + t + 1 ≤ N) : Ych N j0 Z (t + 1) = Y N (j0 + t + 1) :=
  Ych_eq N j0 Z (inv_unique N j0 Z hj0 hZ) t (by omega)

/-- The stored 64-bit table entry: `Y >> (s-j)` (j <= s) or `Y << (j-s)` (j > s), with s = k-64, equals floor(A_j / 2^s). -/
theorem entry_shift_le (s j Y : ℕ) (hj : j ≤ s) : (2 ^ j * Y) / 2 ^ s = Y / 2 ^ (s - j) := by
  have : 2 ^ s = 2 ^ j * 2 ^ (s - j) := by rw [← pow_add]; congr 1; omega
  rw [this, Nat.mul_div_mul_left _ _ (by positivity)]

theorem entry_shift_gt (s j Y : ℕ) (hj : s ≤ j) : (2 ^ j * Y) / 2 ^ s = Y * 2 ^ (j - s) := by
  have : 2 ^ j = 2 ^ s * 2 ^ (j - s) := by rw [← pow_add]; congr 1; omega
  rw [this, mul_assoc, Nat.mul_div_cancel_left _ (by positivity), mul_comm]

/-- Word-size bound of the stored entries: floor(A_j / 2^s) < 2^(N - s) (N = k+m, s = k-64 gives 2^(m+64)). -/
theorem entry_lt (N s j : ℕ) (hj0 : 0 < j) (hj : j ≤ N) : A N j / 2 ^ s < 2 ^ (N - s) ∨ N < s := by
  by_cases hs : N < s
  · exact Or.inr hs
  · left
    have h := A_lt N j hj0 hj
    have : 2 ^ N = 2 ^ s * 2 ^ (N - s) := by rw [← pow_add]; congr 1; omega
    apply Nat.div_lt_of_lt_mul
    rw [← this]; exact h

end ChunkStart

#print axioms ChunkStart.chunk_matches
#print axioms ChunkStart.entry_lt
#print axioms ChunkStart.entry_shift_le
#print axioms ChunkStart.entry_shift_gt
