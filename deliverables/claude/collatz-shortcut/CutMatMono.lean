import Mathlib
import ShortcutSelection

/-!
`rank_cutMat_mono`: `rank (cutMat k m) ≤ rank (cutMat (k+1) m)`.
`cutMat k m` is the row-submatrix of `cutMat (k+1) m` along `(r, w) ↦ (2r, false :: w)`: the extra first step from an even number is
`T (2r) = r`, `par (2r) = false`, so `itin (k+1+m) (2r + 2^(k+1) h) = false :: itin (k+m) (r + 2^k h)`.
-/

namespace CutFolded
open ShortcutSelection

lemma itin_two_mul (n : ℕ) (y : ℤ) : itin (n + 1) (2 * y) = false :: itin n y := by
  have h1 : T (2 * y) = y := by unfold T; split_ifs <;> omega
  have h2 : par (2 * y) = false := by unfold par; simp
  simp [itin, h1, h2]

theorem cutMat_eq_submatrix (k m : ℕ) :
    cutMat k m = (cutMat (k+1) m).submatrix
      (fun i : ↥(Finset.Ico (0:ℤ) (2 ^ k)) × ↥(words k) =>
        ((⟨2 * (i.1 : ℤ), by
            have := Finset.mem_Ico.1 i.1.2
            exact Finset.mem_Ico.2 ⟨by omega, by rw [pow_succ]; omega⟩⟩ : ↥(Finset.Ico (0:ℤ) (2 ^ (k+1)))),
         (⟨false :: (i.2 : List Bool), by
            rw [mem_words]; have := (mem_words k _).1 i.2.2; simp [this]⟩ : ↥(words (k+1)))))
      id := by
  ext ⟨⟨r, hr⟩, ⟨w, hw⟩⟩ ⟨⟨h, hh⟩, ⟨v, hv⟩⟩
  simp only [cutMat, Matrix.submatrix_apply, id]
  have e : (2 * r + 2 ^ (k+1) * h) = 2 * (r + 2 ^ k * h) := by rw [pow_succ]; ring
  have e2 : itin (k + 1 + m) (2 * r + 2 ^ (k+1) * h) = false :: itin (k + m) (r + 2 ^ k * h) := by
    rw [e, show k + 1 + m = (k + m) + 1 by omega]; exact itin_two_mul _ _
  simp [e2]

theorem rank_cutMat_mono (k m : ℕ) : (cutMat k m).rank ≤ (cutMat (k+1) m).rank := by
  rw [cutMat_eq_submatrix k m]
  exact Matrix.rank_submatrix_le_of_finite_height _ _ _

#print axioms rank_cutMat_mono

lemma rank_cutMat_mono_le {k₀ k m : ℕ} (h : k₀ ≤ k) : (cutMat k₀ m).rank ≤ (cutMat k m).rank := by
  induction k, h using Nat.le_induction with
  | base => exact le_rfl
  | succ n _ ih => exact ih.trans (rank_cutMat_mono n m)

#print axioms rank_cutMat_mono_le
end CutFolded
