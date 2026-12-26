import Mathlib
import UniversalCount
import Sandwich

/-!
Combining the counting lower bound (UniversalCount) with the unconditional upper bound (Sandwich):
on every level `m >= 7` with `Hlev m` the least `k0` with `Full k0 m` exists and
`d + c + 1 <= k0 <= d + 4c - 3` (`d = 2^(m-2)`, `c = cdef m`); this holds for a set of levels of
lower density >= 1/3 (every block `7+3i, 8+3i, 9+3i` contains one).  The window has width `3c - 4 = O(m)`
against `d = 2^(m-2)`.  It does not decide `k* = d + c + 1`.
-/
namespace ThresholdH
open Threshold UniversalCount

theorem threshold_window (m : ℕ) (hm : 7 ≤ m) (hH : Hlev m) :
    ∃ k0, Full k0 m ∧ (∀ k, Full k m → k0 ≤ k) ∧ 2 ^ (m - 2) + cdef m + 1 ≤ k0 ∧
      k0 ≤ 2 ^ (m - 2) + 4 * cdef m - 3 := by
  obtain ⟨k0, h1, h2, h3, h4⟩ := Sandwich.threshold_exists m (by omega)
  refine ⟨k0, h1, h2, ?_, h4⟩
  have hnot := universal_counting m hm hH
  have : 2 ^ (m - 2) + cdef m ≠ k0 := fun h => hnot (h ▸ h1)
  omega

#print axioms threshold_window

end ThresholdH
