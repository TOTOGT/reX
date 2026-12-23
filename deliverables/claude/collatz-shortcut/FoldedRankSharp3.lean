import Mathlib
import FoldedCount
import FoldedRankBoundR
import FoldedRankSharp2

/-!
Sharpness of the folded-rank bound, part 4: the exact rank.
For `m ≥ 2` the full-family folded matrix over `ZMod (2^m) × ZMod (2^m)` has rank exactly
`(4^m + 20)/6`.  Lower bound: `Sharp.sharp_ge`.  Upper bound: transported from the
`Fin`-indexed `HaarRankR.folded_rank_le_formula` by a submatrix map (`rank_submatrix_le`).
-/
namespace Sharp

lemma entry_iff' (m b : ℕ) (t c1 c2 : ZMod (2 ^ m)) :
    ((((t.val : ℕ) : ℤ) + 3 ^ b * ((c1.val : ℕ) : ℤ)) % 2 ^ m = ((c2.val : ℕ) : ℤ)) ↔
      (t + 3 ^ b * c1 = c2) := by
  have hx : (((((t.val : ℕ) : ℤ) + 3 ^ b * ((c1.val : ℕ) : ℤ) : ℤ)) : ZMod (2 ^ m)) =
      t + 3 ^ b * c1 := by
    push_cast
    rw [ZMod.natCast_zmod_val, ZMod.natCast_zmod_val]
  have hv := ZMod.val_intCast (n := 2 ^ m) (((t.val : ℕ) : ℤ) + 3 ^ b * ((c1.val : ℕ) : ℤ))
  rw [hx] at hv
  push_cast at hv
  rw [← hv]
  exact ⟨fun h => ZMod.val_injective _ (by exact_mod_cast h), fun h => by rw [h]⟩

theorem sharp_le (m : ℕ) (hm : 2 ≤ m) : (A m (ordL m)).rank ≤ (4 ^ m + 20) / 6 := by
  let F : Matrix (Fin (ordL m) × ZMod (2 ^ m)) (Fin (2 ^ m) × Fin (2 ^ m)) ℝ :=
    Matrix.of fun i c => if (((i.2.val : ℕ) : ℤ) + 3 ^ (i.1 : ℕ) * ((c.1 : ℕ) : ℤ)) % 2 ^ m
      = ((c.2 : ℕ) : ℤ) then 1 else 0
  have hF : F.rank ≤ (4 ^ m + 20) / 6 :=
    HaarRankR.folded_rank_le_formula m hm (fun i : Fin (ordL m) × ZMod (2 ^ m) => (i.1 : ℕ))
      (fun i => ((i.2.val : ℕ) : ℤ))
  let colmap : G m → Fin (2 ^ m) × Fin (2 ^ m) :=
    fun c => (⟨c.1.val, ZMod.val_lt _⟩, ⟨c.2.val, ZMod.val_lt _⟩)
  have hA : A m (ordL m) = F.submatrix id colmap := by
    ext i c
    simp only [A, row, F, Matrix.of_apply, Matrix.submatrix_apply, id, colmap]
    exact if_congr (entry_iff' m i.1 i.2 c.1 c.2).symm rfl rfl
  rw [hA]
  -- Mathlib API drift: newer Mathlib needs `eRank ≠ ⊤` (finite-width variant); older has none.
  first
    | exact (Matrix.rank_submatrix_le_of_finite_width F id colmap).trans hF
    | exact (Matrix.rank_submatrix_le F id colmap).trans hF

theorem sharp_eq (m : ℕ) (hm : 2 ≤ m) : (A m (ordL m)).rank = (4 ^ m + 20) / 6 := by
  apply le_antisymm (sharp_le m hm)
  rw [← FoldedCount.totalKeys_eq m hm]
  exact sharp_ge m hm

end Sharp
