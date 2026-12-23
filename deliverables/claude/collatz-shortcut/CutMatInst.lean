import Mathlib
import CutMatSharp

/-!
Concrete exact ranks of the real `cutMat k m` at the first full k (fullness decided in the kernel):
`rank (cutMat 6 2) = 6`, `rank (cutMat 8 3) = 14`, `rank (cutMat 9 4) = 46`.
Obstruction: (k,m) = (13,5) fails with `decide +kernel` (kernel deep recursion; with maxRecDepth 200000 the process is killed for memory at ~8 GB). Not attempted by other means.
-/

namespace CutFolded
open ShortcutSelection

/-- Fullness need only be checked for `b < ordL m`. -/
lemma full_of_lt (k m : ℕ) (hm : 2 ≤ m)
    (h : ∀ b < Sharp.ordL m, ∀ t : ZMod (2 ^ m), ∃ r ∈ Finset.Ico (0 : ℤ) (2 ^ k),
      ((Tn k r : ℤ) : ZMod (2 ^ m)) = t ∧ (3 : ZMod (2 ^ m)) ^ (odd (itin k r)) = 3 ^ b) :
    ∀ (b : ℕ) (t : ZMod (2 ^ m)), ∃ r ∈ Finset.Ico (0 : ℤ) (2 ^ k),
      ((Tn k r : ℤ) : ZMod (2 ^ m)) = t ∧ (3 : ZMod (2 ^ m)) ^ (odd (itin k r)) = 3 ^ b := by
  intro b t
  have hR : 0 < Sharp.ordL m := Sharp.ordL_pos m (by omega)
  obtain ⟨r, hr, ht, hb⟩ := h (b % Sharp.ordL m) (Nat.mod_lt _ hR) t
  refine ⟨r, hr, ht, ?_⟩
  rw [hb, ← Sharp.orderOf_eq_ordL m (by omega), pow_mod_orderOf]

theorem rank_cutMat_6_2 : (cutMat 6 2).rank = 6 := by
  have := cutMat_rank_eq_of_full 6 2 (by norm_num) (full_of_lt 6 2 (by norm_num) (by decide +kernel))
  simpa using this

theorem rank_cutMat_8_3 : (cutMat 8 3).rank = 14 := by
  have := cutMat_rank_eq_of_full 8 3 (by norm_num) (full_of_lt 8 3 (by norm_num) (by decide +kernel))
  simpa using this

theorem rank_cutMat_9_4 : (cutMat 9 4).rank = 46 := by
  have := cutMat_rank_eq_of_full 9 4 (by norm_num) (full_of_lt 9 4 (by norm_num) (by decide +kernel))
  simpa using this

end CutFolded
