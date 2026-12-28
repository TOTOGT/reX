import Mathlib
import CutMatPersist

/-!
Concrete exact ranks of the real `cutMat k m` at the first full k (fullness decided in the kernel):
`Full 6 2`, `Full 8 3`, `Full 9 4`, hence for all k at least k0: rank (cutMat k 2) = 6, rank (cutMat k 3) = 14, rank (cutMat k 4) = 46.
(m=5..7: see CutMatWit5/6/7.lean.)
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

theorem full_6_2 : Full 6 2 := full_of_lt 6 2 (by norm_num) (by decide +kernel)

theorem rank_cutMat_6_2 : ∀ k ≥ 6, (cutMat k 2).rank = 6 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_6_2 k hk
  simpa using this

theorem full_8_3 : Full 8 3 := full_of_lt 8 3 (by norm_num) (by decide +kernel)

theorem rank_cutMat_8_3 : ∀ k ≥ 8, (cutMat k 3).rank = 14 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_8_3 k hk
  simpa using this

theorem full_9_4 : Full 9 4 := full_of_lt 9 4 (by norm_num) (by decide +kernel)

theorem rank_cutMat_9_4 : ∀ k ≥ 9, (cutMat k 4).rank = 46 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_9_4 k hk
  simpa using this

end CutFolded
