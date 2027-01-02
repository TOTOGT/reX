import Mathlib
import ShortcutSelection
import Threshold
import ThresholdC
import Coverage

/-!
General upper bound: for every m ≥ 5, `Full (2^(m-2) + 4*c(m) - 3) m`. Together with
`ThresholdC.lower_general` this gives 2^(m-2) + c(m) ≤ k*(m) ≤ 2^(m-2) + 4 c(m) - 3 as Lean theorems.
Slope β ≥ c uses b = β; slope β < c uses b = β + d. Both use `Coverage.coverage` (depth 4c-2).
-/
namespace UpperGeneral
open ShortcutSelection ThresholdC

theorem upper_general (m : ℕ) (hm : 5 ≤ m) : Threshold.Full (2 ^ (m - 2) + 4 * cc m - 3) m := by
  intro β w hβ
  have hc2 := cc_ge_two m (by omega)
  have hcd : cc m ≤ 2 ^ (m - 2) := by have := cc_pred_lt m hm; omega
  have hP : 2 * 2 ^ m ≤ 3 ^ cc m := by
    have := cc_spec m
    calc 2 * 2 ^ m = 2 ^ (m + 1) := by ring
      _ ≤ 3 ^ cc m := this
  set d := 2 ^ (m - 2) with hd
  set c := cc m with hc
  by_cases hβc : c ≤ β
  · obtain ⟨s, s0, s1, so, st⟩ := Coverage.coverage m c β (d + 4 * c - 3 - β) (by omega) hP hβc
      (by omega) w
    have e : β + (d + 4 * c - 3 - β) = d + 4 * c - 3 := by omega
    rw [e] at s1 so st
    exact ⟨s, s0, s1, by rw [so]; exact Nat.mod_eq_of_lt hβ, Int.dvd_of_emod_eq_zero st⟩
  · obtain ⟨s, s0, s1, so, st⟩ := Coverage.coverage m c (β + d) (d + 4 * c - 3 - (β + d))
      (by omega) hP (by omega) (by omega) w
    have e : β + d + (d + 4 * c - 3 - (β + d)) = d + 4 * c - 3 := by omega
    rw [e] at s1 so st
    refine ⟨s, s0, s1, ?_, Int.dvd_of_emod_eq_zero st⟩
    rw [so, Nat.add_mod_right]
    exact Nat.mod_eq_of_lt hβ

/-- The universal bracket: the threshold exists, lies in [d+c, d+4c-3], for every m ≥ 5. -/
theorem bracket (m : ℕ) (hm : 5 ≤ m) :
    Threshold.Full (2 ^ (m - 2) + 4 * cc m - 3) m ∧
      ∀ k, Threshold.Full k m → 2 ^ (m - 2) + cc m ≤ k :=
  ⟨upper_general m hm, fun k hk => lower_general m k hm hk⟩

end UpperGeneral
