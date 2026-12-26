import Mathlib
import ShortcutSelection
import FiniteRank
import FoldedRankBoundR

/-!
The real cut matrix `ShortcutSelection.cutMat k m` (over `ℝ`) has rank at most `(4^m + 20)/6` for
`m ≥ 2`.  The active row of `r` is the image, under the linear column map `Lam`, of the folded row
`[(T^k r + 3^b h) mod 2^m = y]`; the bound is then `HaarRankR.folded_rank_le_formula`'s span count.
Not proved here: sharpness; any statement about the rank over other fields.
-/
open ShortcutSelection (itin Tn odd cutMat words mem_words itin_eq_iff_dvd itin_append itin_length)

namespace HaarRankR

lemma itin_mod (m : ℕ) (z : ℤ) : itin m z = itin m (z % 2 ^ m) := by
  rw [itin_eq_iff_dvd]
  exact ⟨z / 2 ^ m, by rw [Int.emod_def]; ring⟩

lemma cutMat_entry (k m : ℕ) (i : ↥(Finset.Ico (0:ℤ) (2 ^ k)) × ↥(words k))
    (j : ↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m)) :
    cutMat k m i j =
      if (i.2 : List Bool) = itin k (i.1 : ℤ) then
        (if (j.2 : List Bool) = itin m (Tn k (i.1 : ℤ) + 3 ^ (odd (itin k (i.1 : ℤ))) * (j.1 : ℤ))
          then 1 else 0)
      else 0 := by
  unfold cutMat
  by_cases hw : (i.2 : List Bool) = itin k (i.1 : ℤ)
  · rw [if_pos hw, hw]
    exact if_congr (FiniteRank.row_entry k m (i.1 : ℤ) (j.1 : ℤ) (j.2 : List Bool)) rfl rfl
  · rw [if_neg hw]
    apply if_neg
    intro h
    have hd : itin k ((i.1 : ℤ) + 2 ^ k * (j.1 : ℤ)) = itin k (i.1 : ℤ) := by
      rw [itin_eq_iff_dvd]; exact ⟨(j.1 : ℤ), by ring⟩
    rw [itin_append, hd] at h
    have hl : (itin k (i.1 : ℤ)).length = (i.2 : List Bool).length := by
      rw [itin_length, (mem_words k _).1 i.2.2]
    exact hw (List.append_inj h hl).1.symm

def hf (m : ℕ) (h : ↥(Finset.Ico (0:ℤ) (2 ^ m))) : Fin (2 ^ m) :=
  ⟨(h : ℤ).toNat, by
    have h0 := (Finset.mem_Ico.1 h.2).1
    have h1 := (Finset.mem_Ico.1 h.2).2
    exact (Int.toNat_lt h0).2 (by exact_mod_cast h1)⟩

lemma hf_cast (m : ℕ) (h : ↥(Finset.Ico (0:ℤ) (2 ^ m))) : (((hf m h : Fin (2 ^ m)) : ℕ) : ℤ) = (h : ℤ) :=
  Int.toNat_of_nonneg (Finset.mem_Ico.1 h.2).1

noncomputable def Lam (m : ℕ) : (Fin (2 ^ m) × Fin (2 ^ m) → ℝ) →ₗ[ℝ]
    (↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m) → ℝ) where
  toFun v j := ∑ y : Fin (2 ^ m),
    (if itin m ((y : ℕ) : ℤ) = (j.2 : List Bool) then (1 : ℝ) else 0) * v (hf m j.1, y)
  map_add' v w := by funext j; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c v := by funext j; simp [Finset.mul_sum, mul_left_comm]

lemma Lam_row (m b : ℕ) (t : ℤ) (j : ↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m)) :
    Lam m (fun c : Fin (2 ^ m) × Fin (2 ^ m) =>
      if (t + 3 ^ b * ((c.1 : ℕ) : ℤ)) % 2 ^ m = ((c.2 : ℕ) : ℤ) then (1 : ℝ) else 0) j =
    if (j.2 : List Bool) = itin m (t + 3 ^ b * (j.1 : ℤ)) then 1 else 0 := by
  show ∑ y : Fin (2 ^ m), (if itin m ((y : ℕ) : ℤ) = (j.2 : List Bool) then (1 : ℝ) else 0) *
      (if (t + 3 ^ b * (((hf m j.1 : Fin (2 ^ m)) : ℕ) : ℤ)) % 2 ^ m = ((y : ℕ) : ℤ) then 1 else 0) = _
  rw [hf_cast]
  generalize hZ : t + 3 ^ b * (j.1 : ℤ) = Z
  have hp : (0 : ℤ) < 2 ^ m := by positivity
  have h0 : 0 ≤ Z % 2 ^ m := Int.emod_nonneg _ hp.ne'
  have h1 : Z % 2 ^ m < 2 ^ m := Int.emod_lt_of_pos _ hp
  let y0 : Fin (2 ^ m) := ⟨(Z % 2 ^ m).toNat, (Int.toNat_lt h0).2 (by exact_mod_cast h1)⟩
  have hy0 : (((y0 : Fin (2 ^ m)) : ℕ) : ℤ) = Z % 2 ^ m := Int.toNat_of_nonneg h0
  rw [Finset.sum_eq_single y0]
  · rw [hy0]
    simp only [if_true, mul_one]
    rw [← itin_mod]
    exact if_congr eq_comm rfl rfl
  · intro y _ hy
    have : ¬ (Z % 2 ^ m = ((y : ℕ) : ℤ)) := by
      intro h
      apply hy
      apply Fin.ext
      show (y : ℕ) = (Z % 2 ^ m).toNat
      rw [h]; exact (Int.toNat_natCast _).symm
    simp [this]
  · intro h; exact absurd (Finset.mem_univ _) h

theorem cut_rank_le (k m : ℕ) (hm : 2 ≤ m) : (cutMat k m).rank ≤ (4 ^ m + 20) / 6 := by
  rw [Matrix.rank_eq_finrank_span_row]
  have hsub : Submodule.span ℝ (Set.range (cutMat k m).row) ≤
      Submodule.map (Lam m) (Submodule.span ℝ ((fam m : Finset _) : Set _)) := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    by_cases hw : (i.2 : List Bool) = itin k (i.1 : ℤ)
    · refine ⟨_, row_mem m (odd (itin k (i.1 : ℤ))) (Tn k (i.1 : ℤ)), ?_⟩
      funext j
      show Lam m _ j = cutMat k m i j
      rw [Lam_row, cutMat_entry, if_pos hw]
    · have h0 : cutMat k m i = 0 := funext fun j => by rw [cutMat_entry, if_neg hw]; rfl
      show cutMat k m i ∈ _
      rw [h0]; exact Submodule.zero_mem _
  have h1 := Submodule.finrank_mono hsub
  have h2 := Submodule.finrank_map_le (Lam m) (Submodule.span ℝ ((fam m : Finset _) : Set _))
  have h3 := finrank_span_finset_le_card (R := ℝ) (fam m)
  rw [← FoldedCount.totalKeys_eq m hm]
  exact h1.trans (h2.trans (h3.trans ((card_fam m).trans (sum_eq m hm).le)))

end HaarRankR

#print axioms HaarRankR.cut_rank_le
