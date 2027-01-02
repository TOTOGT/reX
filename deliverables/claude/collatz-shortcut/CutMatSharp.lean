import Mathlib
import CutMatExact
import FoldedRankSharp3

/-!
Bridge: fullness of the key set gives the exact rank of the real `cutMat k m`.
`CutFolded.cutMat_rank_eq_of_full`: for `m ≥ 2`, if every pair `(3^b, t)` (b arbitrary, `t ∈ ZMod (2^m)`) occurs as
`(3^(odd (itin k r)), T^k r)` for some `0 ≤ r < 2^k`, then `rank (cutMat k m) = (4^m+20)/6`.
Combines `cutMat_rank_eq` (CutMatExact), the column bijection `phi`, and `Sharp.sharp_eq`.
The fullness hypothesis is a finite check, NOT proved here for any (k, m) (computed: m=2..7 from k=6,8,9,13,22,39).
-/

namespace CutFolded
open ShortcutSelection

def phi (m : ℕ) : Sharp.G m → Fin (2 ^ m) × Fin (2 ^ m) :=
  fun c => (⟨c.1.val, ZMod.val_lt _⟩, ⟨c.2.val, ZMod.val_lt _⟩)

lemma phi_bij (m : ℕ) : Function.Bijective (phi m) := by
  constructor
  · intro a b h
    simp only [phi, Prod.mk.injEq, Fin.mk.injEq] at h
    exact Prod.ext (ZMod.val_injective _ h.1) (ZMod.val_injective _ h.2)
  · rintro ⟨x, y⟩
    refine ⟨(((x : ℕ) : ZMod (2 ^ m)), ((y : ℕ) : ZMod (2 ^ m))), ?_⟩
    simp only [phi, Prod.mk.injEq]
    refine ⟨Fin.ext ?_, Fin.ext ?_⟩
    · simp [ZMod.val_natCast, Nat.mod_eq_of_lt x.isLt]
    · simp [ZMod.val_natCast, Nat.mod_eq_of_lt y.isLt]

lemma Frow_phi (k m : ℕ) (r : ℤ) (c : Sharp.G m) :
    Frow k m r (phi m c) = Sharp.row m (odd (itin k r)) ((Tn k r : ℤ) : ZMod (2 ^ m)) c := by
  simp only [Frow, gmap, Sharp.row]
  have key : (((Tn k r + 3 ^ (odd (itin k r)) * ((((phi m c).1 : ℕ) : ℤ))) % 2 ^ m = (((phi m c).2 : ℕ) : ℤ))) ↔
      (((Tn k r : ℤ) : ZMod (2 ^ m)) + 3 ^ (odd (itin k r)) * c.1 = c.2) := by
    change (((Tn k r + 3 ^ (odd (itin k r)) * (((c.1.val : ℕ) : ℤ))) % 2 ^ m = ((c.2.val : ℕ) : ℤ))) ↔ _
    have h := ZMod.intCast_eq_intCast_iff' (Tn k r + 3 ^ (odd (itin k r)) * (((c.1.val : ℕ) : ℤ)))
      ((c.2.val : ℕ) : ℤ) (2 ^ m)
    have hc2 : (((c.2.val : ℕ) : ℤ)) % ((2 ^ m : ℕ) : ℤ) = ((c.2.val : ℕ) : ℤ) :=
      Int.emod_eq_of_lt (by positivity) (by exact_mod_cast ZMod.val_lt c.2)
    have hx : (((Tn k r + 3 ^ (odd (itin k r)) * (((c.1.val : ℕ) : ℤ)) : ℤ)) : ZMod (2 ^ m)) =
        ((Tn k r : ℤ) : ZMod (2 ^ m)) + 3 ^ (odd (itin k r)) * c.1 := by
      push_cast
      rw [ZMod.natCast_zmod_val]
    have hy : ((((c.2.val : ℕ) : ℤ)) : ZMod (2 ^ m)) = c.2 := by
      push_cast; rw [ZMod.natCast_zmod_val]
    rw [hx, hy] at h
    rw [h, hc2]
    push_cast
    rfl
  split_ifs with h1 h2 h2
  · simp
  · exact absurd (key.1 h1) h2
  · exact absurd (key.2 h2) h1
  · simp

lemma row_congr_pow (m : ℕ) {b b' : ℕ} (h : (3 : ZMod (2 ^ m)) ^ b = 3 ^ b') (t : ZMod (2 ^ m)) :
    Sharp.row m b t = Sharp.row m b' t := by
  funext c; simp only [Sharp.row, h]

theorem cutMat_rank_eq_of_full (k m : ℕ) (hm : 2 ≤ m)
    (hfull : ∀ (b : ℕ) (t : ZMod (2 ^ m)), ∃ r ∈ Finset.Ico (0 : ℤ) (2 ^ k),
      ((Tn k r : ℤ) : ZMod (2 ^ m)) = t ∧ (3 : ZMod (2 ^ m)) ^ (odd (itin k r)) = 3 ^ b) :
    (cutMat k m).rank = (4 ^ m + 20) / 6 := by
  rw [cutMat_rank_eq, ← Sharp.sharp_eq m hm, Matrix.rank_eq_finrank_span_row]
  let e : ((Fin (2 ^ m) × Fin (2 ^ m)) → ℝ) ≃ₗ[ℝ] (Sharp.G m → ℝ) :=
    LinearEquiv.funCongrLeft ℝ ℝ (Equiv.ofBijective (phi m) (phi_bij m))
  have he : ∀ v, e v = fun c => v (phi m c) := fun v => rfl
  rw [← LinearEquiv.finrank_map_eq e]
  refine congrArg (fun S : Submodule ℝ (Sharp.G m → ℝ) => Module.finrank ℝ S) ?_
  rw [Submodule.map_span]
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
    have h1 : e (Frow k m r.1) = Sharp.row m (odd (itin k r.1)) ((Tn k r.1 : ℤ) : ZMod (2 ^ m)) := by
      rw [he]; funext c; exact Frow_phi k m r.1 c
    change e (Frow k m r.1) ∈ _
    rw [h1]
    have hR : 0 < Sharp.ordL m := Sharp.ordL_pos m (by omega)
    have hpow : (3 : ZMod (2 ^ m)) ^ (odd (itin k r.1)) = 3 ^ (odd (itin k r.1) % Sharp.ordL m) := by
      rw [← Sharp.orderOf_eq_ordL m (by omega), pow_mod_orderOf]
    rw [row_congr_pow m hpow]
    exact Submodule.subset_span ⟨(⟨odd (itin k r.1) % Sharp.ordL m, Nat.mod_lt _ hR⟩,
      ((Tn k r.1 : ℤ) : ZMod (2 ^ m))), rfl⟩
  · rw [Submodule.span_le]
    rintro _ ⟨⟨b, t⟩, rfl⟩
    obtain ⟨r, hr, ht, hb⟩ := hfull b.1 t
    have h1 : e (Frow k m r) = Sharp.row m (odd (itin k r)) ((Tn k r : ℤ) : ZMod (2 ^ m)) := by
      rw [he]; funext c; exact Frow_phi k m r c
    refine Submodule.subset_span ⟨Frow k m r, ⟨⟨r, hr⟩, rfl⟩, ?_⟩
    change e (Frow k m r) = _
    rw [h1, ht, row_congr_pow m hb]
    rfl

end CutFolded
