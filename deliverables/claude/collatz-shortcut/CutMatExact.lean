import Mathlib
import CutMatFolded

/-!
# Exact identification: `rank (cutMat k m)` equals the rank of the folded matrix on the active rows

The column map `colMap m : (h, q) ↦ (h, y q)` is a bijection, so pulling back along it is injective,
and the row span of `cutMat k m` is the image of the span of the folded rows
`(T^k r, odd (itin k r))`, `0 ≤ r < 2^k` (inactive rows are zero).
Hence (over `ℝ`, entries `[(t + 3^b h) mod 2^m = y]`):
`rank (cutMat k m) = finrank ℝ (span {F r : r ∈ [0,2^k)})`,
where `F r` is the folded row of `(b, t) = (odd (itin k r), T^k r)`.
This justifies that the exact-rank computations done on the folded matrix are computations of the real cut rank.
-/

namespace CutFolded
open ShortcutSelection

/-- The folded row of the start `r` as a real vector. -/
noncomputable def Frow (k m : ℕ) (r : ℤ) : Fin (2 ^ m) × Fin (2 ^ m) → ℝ :=
  gmap (fun c : Fin (2 ^ m) × Fin (2 ^ m) =>
    (if (Tn k r + 3 ^ (odd (itin k r)) * ((c.1 : ℕ) : ℤ)) % 2 ^ m = ((c.2 : ℕ) : ℤ)
      then (1 : ℚ) else 0))

lemma colMap_surjective (m : ℕ) : Function.Surjective (colMap m) := by
  rintro ⟨a, c⟩
  have ha : (0 : ℤ) ≤ (a : ℕ) ∧ ((a : ℕ) : ℤ) < 2 ^ m := ⟨by positivity, by exact_mod_cast a.isLt⟩
  have hc : (0 : ℤ) ≤ (c : ℕ) ∧ ((c : ℕ) : ℤ) < 2 ^ m := ⟨by positivity, by exact_mod_cast c.isLt⟩
  let q : ↥(words m) := ⟨itin m ((c : ℕ) : ℤ), (mem_words m _).2 (itin_length m _)⟩
  have hy : ych m q = ((c : ℕ) : ℤ) := by
    have := (itin_iff_mod m ((c : ℕ) : ℤ) q).1 rfl
    exact this.symm.trans (Int.emod_eq_of_lt hc.1 hc.2)
  refine ⟨(⟨((a : ℕ) : ℤ), Finset.mem_Ico.2 ha⟩, q), ?_⟩
  simp only [colMap]
  refine Prod.ext (Fin.ext ?_) (Fin.ext ?_)
  · simp
  · simp [hy]

theorem cutMat_rank_eq (k m : ℕ) :
    (cutMat k m).rank = Module.finrank ℝ
      (Submodule.span ℝ (Set.range fun r : ↥(Finset.Ico (0:ℤ) (2 ^ k)) => Frow k m r.1)) := by
  set L := LinearMap.funLeft ℝ ℝ (colMap m) with hL
  have hinj : Function.Injective L := LinearMap.funLeft_injective_of_surjective _ _ _ (colMap_surjective m)
  rw [Matrix.rank_eq_finrank_span_row]
  have hmap : Submodule.span ℝ (Set.range (cutMat k m).row) =
      Submodule.map L (Submodule.span ℝ (Set.range fun r : ↥(Finset.Ico (0:ℤ) (2 ^ k)) => Frow k m r.1)) := by
    rw [Submodule.map_span]
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro _ ⟨⟨r, p⟩, rfl⟩
      by_cases hp : p.1 = itin k r.1
      · have hpe : p = ⟨itin k r.1, (mem_words k _).2 (itin_length k _)⟩ := Subtype.ext hp
        subst hpe
        exact Submodule.subset_span ⟨Frow k m r.1, ⟨r, rfl⟩, (cut_row_active k m r.1 r.2).symm⟩
      · have hz : (cutMat k m).row (r, p) = 0 := by
          funext j; exact cut_entry_inactive k m r.1 r.2 p hp j
        rw [hz]; exact Submodule.zero_mem _
    · rw [Submodule.span_le]
      rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
      refine Submodule.subset_span ⟨(r, ⟨itin k r.1, (mem_words k _).2 (itin_length k _)⟩), ?_⟩
      exact cut_row_active k m r.1 r.2
  rw [hmap]
  exact (LinearEquiv.finrank_eq (Submodule.equivMapOfInjective L hinj _)).symm

end CutFolded

#print axioms CutFolded.cutMat_rank_eq
