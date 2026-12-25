import Mathlib
import CountLevels
import CDef

/-!
General-m instance of the counting lower bound (case `3^(c-1) <= 2^m`).

For EVERY `m >= 7` with `3^(c-1) <= 2^m`, where `c = cdef m` is the least `j` with `3^j >= 2*2^m`,
the level-`(2^(m-2) + c)` key set is not full, i.e. `k*(m) >= 2^(m-2) + c + 1`.
This is the general-m content of the counting argument on the levels where `P = 3^(c-1) <= M = 2^m`;
the remaining levels (`2^m < 3^(c-1) < 2*2^m`) need the second closed form (`counting_lower_gt`)
and a density argument that is NOT done here.
-/
namespace UniversalCount

lemma m_lt_pow (m : ℕ) (hm : 7 ≤ m) : 3 * (m + 2) < 2 ^ (m - 2) := by
  induction m, hm using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have e : 2 ^ (n + 1 - 2) = 2 * 2 ^ (n - 2) := by
      rw [show n + 1 - 2 = (n - 2) + 1 by omega, pow_succ]; ring
    rw [e]; omega

theorem universal_counting_le (m : ℕ) (hm : 7 ≤ m) (hcase : 3 ^ (cdef m - 1) ≤ 2 ^ m) :
    ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m := by
  obtain ⟨hb_lt, hb_ge⟩ := cdef_bounds m
  have hc1 := cdef_pos m
  set c := cdef m with hc
  have hx := m_lt_pow m hm
  have h4 : 2 ^ m = 4 * 2 ^ (m - 2) := by
    rw [show m = (m - 2) + 2 by omega, pow_add]; simp; ring
  have h128 : 128 ≤ 2 ^ m := by
    calc 128 = 2 ^ 7 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  have hc2 : 2 ≤ c := by
    by_contra h
    have : c = 1 := by omega
    rw [this] at hb_ge; omega
  have hbm : c - 1 ≤ m := by
    by_contra h
    have h1 : 2 ^ (m + 1) ≤ 2 ^ (c - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 2 ^ (c - 1) ≤ 3 ^ (c - 1) := Nat.pow_le_pow_left (by norm_num) _
    rw [pow_succ] at h1
    omega
  have e3 : 3 ^ (c - 1) = 3 * 3 ^ (c - 2) := by
    rw [show c - 1 = (c - 2) + 1 by omega, pow_succ]; ring
  have hbd : c - 1 < 2 ^ (m - 2) := by omega
  have key := CountLevels.counting_lower_le m (c - 1) (by omega) (by omega) hbd hcase (by
    rw [show c - 1 - 1 = c - 2 by omega]
    omega)
  rwa [show 2 ^ (m - 2) + (c - 1) + 1 = 2 ^ (m - 2) + c by omega] at key

/-- Case `2^m < 3^(c-1)`: the second closed form. -/
theorem universal_counting_gt (m : ℕ) (hm : 7 ≤ m) (hcase : 2 ^ m < 3 ^ (cdef m - 1))
    (hH : 3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2)) :
    ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m := by
  obtain ⟨hb_lt, hb_ge⟩ := cdef_bounds m
  have hc1 := cdef_pos m
  set c := cdef m with hc
  have hx := m_lt_pow m hm
  have h4 : 2 ^ m = 4 * 2 ^ (m - 2) := by
    rw [show m = (m - 2) + 2 by omega, pow_add]; simp; ring
  have h128 : 128 ≤ 2 ^ m := by
    calc 128 = 2 ^ 7 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  have hc2 : 2 ≤ c := by
    by_contra h
    have : c = 1 := by omega
    rw [this] at hb_ge; omega
  have hbm : c - 1 ≤ m := by
    by_contra h
    have h1 : 2 ^ (m + 1) ≤ 2 ^ (c - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : 2 ^ (c - 1) ≤ 3 ^ (c - 1) := Nat.pow_le_pow_left (by norm_num) _
    rw [pow_succ] at h1
    omega
  have e3 : 3 ^ (c - 1) = 3 * 3 ^ (c - 2) := by
    rw [show c - 1 = (c - 2) + 1 by omega, pow_succ]; ring
  have hbd : c - 1 < 2 ^ (m - 2) := by omega
  have key := CountLevels.counting_lower_gt m (c - 1) (by omega) (by omega) hbd hcase hb_lt (by
    rw [show c - 1 - 1 = c - 2 by omega]
    omega)
  rwa [show 2 ^ (m - 2) + (c - 1) + 1 = 2 ^ (m - 2) + c by omega] at key

/-- Single statement: for `m >= 7`, if `3^(c-1) + 3(c-1) + 5 < 5 * 2^(m-2)` (`c = cdef m`), then
`k*(m) >= 2^(m-2) + c + 1`.  Both closed forms of the counting bound are covered. -/
theorem universal_counting (m : ℕ) (hm : 7 ≤ m)
    (hH : 3 ^ (cdef m - 1) + 3 * (cdef m - 1) + 5 < 5 * 2 ^ (m - 2)) :
    ¬ Threshold.Full (2 ^ (m - 2) + cdef m) m := by
  by_cases h : 3 ^ (cdef m - 1) ≤ 2 ^ m
  · exact universal_counting_le m hm h
  · exact universal_counting_gt m hm (by omega) hH

/-- Instance m = 8: cdef 8 = 6, 3^5 = 243 <= 256, so k*(8) >= 2^6 + 6 + 1 = 71 (the recorded value). -/
example : ¬ Threshold.Full (2 ^ (8 - 2) + 6) 8 := by
  have h : cdef 8 = 6 := cdef_unique 8 6 (by norm_num) (by norm_num) (by norm_num)
  have := universal_counting_le 8 (by norm_num) (by rw [h]; norm_num)
  rwa [h] at this

#print axioms universal_counting_le
#print axioms universal_counting

end UniversalCount
