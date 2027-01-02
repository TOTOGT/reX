import Mathlib

/-- c(m) = least j with 3^j >= 2*2^m (the c of the threshold formula k* = 2^(m-2) + c + 1). -/
noncomputable def cdef (m : ℕ) : ℕ := Nat.find (⟨m + 1, by
  have : 2 * 2 ^ m ≤ 3 ^ (m + 1) := by
    rw [pow_succ]; have := Nat.one_le_two_pow (n := m); nlinarith [Nat.pow_le_pow_left (show 2 ≤ 3 by norm_num) m]
  exact this⟩ : ∃ j, 2 * 2 ^ m ≤ 3 ^ j)

theorem cdef_spec (m : ℕ) : 2 * 2 ^ m ≤ 3 ^ cdef m := Nat.find_spec (p := fun j => 2 * 2 ^ m ≤ 3 ^ j) _

theorem cdef_min (m j : ℕ) (hj : j < cdef m) : 3 ^ j < 2 * 2 ^ m := by
  have := Nat.find_min (p := fun j => 2 * 2 ^ m ≤ 3 ^ j) _ hj
  omega

/-- c >= 1 (since 3^0 = 1 < 2*2^m). -/
theorem cdef_pos (m : ℕ) : 1 ≤ cdef m := by
  by_contra h
  have h0 : cdef m = 0 := by omega
  have := cdef_spec m
  rw [h0] at this
  have : 1 ≤ 2 ^ m := Nat.one_le_two_pow
  omega

/-- Side condition used by Coverage/transfer: 3^(c-1) < 2*2^m <= 3^c. -/
theorem cdef_bounds (m : ℕ) : 3 ^ (cdef m - 1) < 2 * 2 ^ m ∧ 2 * 2 ^ m ≤ 3 ^ cdef m :=
  ⟨cdef_min m _ (by have := cdef_pos m; omega), cdef_spec m⟩

/-- Characterization: c is the unique j with 3^(j-1) < 2^(m+1) <= 3^j (j >= 1). -/
theorem cdef_unique (m j : ℕ) (hj : 1 ≤ j) (h1 : 3 ^ (j - 1) < 2 * 2 ^ m) (h2 : 2 * 2 ^ m ≤ 3 ^ j) :
    cdef m = j := by
  apply le_antisymm
  · exact Nat.find_min' (p := fun j => 2 * 2 ^ m ≤ 3 ^ j) _ h2
  · by_contra hlt
    push_neg at hlt
    have h3 := cdef_spec m
    have h4 : 3 ^ cdef m ≤ 3 ^ (j - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega

/-- Instances: c(4)=5? check: 2*16=32, 3^3=27<32<=81=3^4 so c(4)=4; c(23)=16 as used in the m=23 certificate. -/
example : cdef 4 = 4 := cdef_unique 4 4 (by norm_num) (by norm_num) (by norm_num)
example : cdef 12 = 9 := cdef_unique 12 9 (by norm_num) (by norm_num) (by norm_num)
example : cdef 23 = 16 := cdef_unique 23 16 (by norm_num) (by norm_num) (by norm_num)

#print axioms cdef_bounds
#print axioms cdef_unique
