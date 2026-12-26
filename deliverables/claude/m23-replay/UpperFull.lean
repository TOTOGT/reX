import Mathlib
import Threshold
import Coverage
import CDef

/-!
A2: unconditional upper bound Full (d + 4c - 3) m, assembled from Coverage.coverage alone.
d = 2^(m-2); c any natural with 1 <= c <= d and 2*2^m <= 3^c (c = cdef m for m >= 4, see ConnectC.cdef_lt_d; for tiny m with c > d the class beta < c-d is not covered by this argument).
Slope class beta < d:  if beta >= c use b = beta, z = k - beta;  if beta < c use b = beta + d, z = k - beta - d.
Both satisfy c <= b and 3c-2 <= z (z = d+4c-3-beta >= 3c-2 iff beta <= d+c-1, resp. z = 4c-3-beta >= 3c-2 iff beta <= c-1).
-/
namespace UpperFull
open ShortcutSelection Threshold

theorem full_upper (m c : ℕ) (hc : 1 ≤ c) (hP : 2 * 2 ^ m ≤ 3 ^ c) (hcd : c ≤ 2 ^ (m - 2)) :
    Full (2 ^ (m - 2) + 4 * c - 3) m := by
  intro β w hβ
  set d := 2 ^ (m - 2) with hd
  have key : ∀ b : ℕ, c ≤ b → b % d = β → b ≤ d + 4 * c - 3 - (3 * c - 2) →
      ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (d + 4 * c - 3) ∧ odd (itin (d + 4 * c - 3) s) % d = β ∧
        ((2 : ℤ) ^ m ∣ Tn (d + 4 * c - 3) s - w) := by
    intro b hcb hbm hbz
    have hz : 3 * c - 2 ≤ d + 4 * c - 3 - b := by omega
    obtain ⟨s, s0, s1, so, st⟩ := Coverage.coverage m c b (d + 4 * c - 3 - b) hc hP hcb hz w
    have e : b + (d + 4 * c - 3 - b) = d + 4 * c - 3 := by omega
    rw [e] at s1 so st
    exact ⟨s, s0, s1, by rw [so]; exact hbm, Int.dvd_of_emod_eq_zero st⟩
  by_cases h : c ≤ β
  · exact key β h (Nat.mod_eq_of_lt hβ) (by omega)
  · have hlt : β < c := by omega
    refine key (β + d) (by omega) ?_ (by omega)
    rw [Nat.add_mod_right]; exact Nat.mod_eq_of_lt hβ

theorem full_upper_cdef (m : ℕ) (hcd : cdef m ≤ 2 ^ (m - 2)) : Full (2 ^ (m - 2) + 4 * cdef m - 3) m :=
  full_upper m (cdef m) (cdef_pos m) (cdef_spec m) hcd

#print axioms full_upper_cdef
