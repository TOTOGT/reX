import Mathlib
import Threshold
import CDef

/-!
Connects the explicit c(m) of CDef.lean to Threshold.lower_bound: for m >= 4,
`Full k m` forces 2^(m-2) + c(m) <= k  (the literal "d + c <= k*(m)" statement),
with all side conditions of lower_bound discharged from the definition of c.
-/
namespace ConnectC
open Threshold

theorem three_pow_ge (d : ℕ) (hd : 4 ≤ d) : 8 * d ≤ 3 ^ d := by
  induction d, hd using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    rw [pow_succ]
    omega

theorem cdef_lt_d (m : ℕ) (hm : 4 ≤ m) : cdef m - 1 < 2 ^ (m - 2) := by
  by_contra h
  replace h := not_lt.mp h
  have hb := (cdef_bounds m).1
  have hd4 : 4 ≤ 2 ^ (m - 2) := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ (m - 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h1 : 3 ^ (2 ^ (m - 2)) ≤ 3 ^ (cdef m - 1) := Nat.pow_le_pow_right (by norm_num) h
  have h2 := three_pow_ge _ hd4
  have h3 : 2 * 2 ^ m = 8 * 2 ^ (m - 2) := by
    have : 2 ^ m = 2 ^ (m - 2) * 4 := by
      obtain ⟨t, rfl⟩ : ∃ t, m = t + 2 := ⟨m - 2, by omega⟩
      simp [pow_add]
    omega
  omega

theorem cdef_ge_two (m : ℕ) (hm : 4 ≤ m) : 2 ≤ cdef m := by
  by_contra h
  have h1 : cdef m = 1 := by have := cdef_pos m; omega
  have := cdef_spec m
  rw [h1] at this
  have : 16 ≤ 2 ^ m := by
    calc 16 = 2 ^ 4 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  omega

/-- d + c <= k for every k with Full k m, m >= 4, c = cdef m. -/
theorem full_ge_d_add_c (m k : ℕ) (hm : 4 ≤ m) (hk : Full k m) : 2 ^ (m - 2) + cdef m ≤ k := by
  have h := lower_bound m (cdef m - 1) k (by omega) (by have := cdef_ge_two m hm; omega)
    (cdef_lt_d m hm) (by exact_mod_cast (cdef_bounds m).1) hk
  have := cdef_pos m
  omega

#print axioms full_ge_d_add_c
