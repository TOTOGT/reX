import Mathlib
import ShortcutSelection
import FoldedRankBound

/-!
# Link from `cutMat k m` to the folded matrix: the real cut matrix has rank `≤ (4^m+20)/6`

For every `k` and every `m ≥ 2`, `(cutMat k m).rank ≤ (4^m + 20)/6` (rank over `ℝ`).

Proof: a row `(r, p)` of `cutMat` vanishes unless `p = itin k r`; for `p = itin k r` the row is the
pullback, along the column map `(h, q) ↦ (h, y q)` (`y q` the canonical residue of the word `q`), of the
folded row `(t, b) = (T^k r, odd (itin k r))`, because `T^k (r + 2^k h) = T^k r + 3^b h`.
The folded rows lie in the `ℚ`-span of the finite family of `HaarRank.fam m`; the rational vectors
are transported entrywise into `ℝ`, so no rank-equality over field extensions is needed.
Not proved here: sharpness for the actual `cutMat`; independence.
-/

namespace CutFolded
open ShortcutSelection

lemma Tn_add_mul (k : ℕ) (r : ℤ) (n : ℕ) :
    Tn k (r + 2 ^ k * n) = Tn k r + 3 ^ (odd (itin k r)) * n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hd : itin k (r + 2 ^ k * n) = itin k r := by
      rw [itin_eq_iff_dvd]; simp
    have e : r + 2 ^ k * ((n + 1 : ℕ) : ℤ) = (r + 2 ^ k * n) + 2 ^ k := by push_cast; ring
    rw [e, Tn_add_pow, ih, hd]; push_cast; ring

lemma itin_add_mul (k : ℕ) (r : ℤ) (n : ℕ) : itin k (r + 2 ^ k * n) = itin k r := by
  rw [itin_eq_iff_dvd]; simp

noncomputable def ych (m : ℕ) (q : ↥(words m)) : ℤ :=
  Classical.choose (itin_surj m q.1 ((mem_words m _).1 q.2))

lemma ych_spec (m : ℕ) (q : ↥(words m)) :
    0 ≤ ych m q ∧ ych m q < 2 ^ m ∧ itin m (ych m q) = q.1 :=
  Classical.choose_spec (itin_surj m q.1 ((mem_words m _).1 q.2))

lemma itin_iff_mod (m : ℕ) (z : ℤ) (q : ↥(words m)) :
    itin m z = q.1 ↔ z % 2 ^ m = ych m q := by
  obtain ⟨h0, h1, h2⟩ := ych_spec m q
  rw [← h2, itin_eq_iff_dvd]
  have hy : ych m q % 2 ^ m = ych m q := Int.emod_eq_of_lt h0 h1
  have key : (2 ^ m : ℤ) ∣ z - ych m q ↔ ych m q ≡ z [ZMOD 2 ^ m] := by
    rw [Int.modEq_iff_dvd]
  rw [key]
  unfold Int.ModEq
  rw [hy]
  exact ⟨fun h => h.symm, fun h => h.symm⟩


lemma toNat_lt_pow (m : ℕ) {z : ℤ} (h0 : 0 ≤ z) (h1 : z < 2 ^ m) : z.toNat < 2 ^ m := by
  have : ((z.toNat : ℕ) : ℤ) = z := Int.toNat_of_nonneg h0
  have h2 : ((z.toNat : ℕ) : ℤ) < ((2 ^ m : ℕ) : ℤ) := by rw [this]; push_cast; exact h1
  exact_mod_cast h2

/-- Column map from the cut-matrix columns `(h, q)` to the folded columns `(h, y q)`. -/
noncomputable def colMap (m : ℕ) :
    ↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m) → Fin (2 ^ m) × Fin (2 ^ m) := fun j =>
  (⟨j.1.1.toNat, toNat_lt_pow m (Finset.mem_Ico.1 j.1.2).1 (Finset.mem_Ico.1 j.1.2).2⟩,
   ⟨(ych m j.2).toNat, toNat_lt_pow m (ych_spec m j.2).1 (ych_spec m j.2).2.1⟩)

lemma colMap_fst (m : ℕ) (j : ↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m)) :
    (((colMap m j).1 : ℕ) : ℤ) = j.1.1 :=
  Int.toNat_of_nonneg (Finset.mem_Ico.1 j.1.2).1

lemma colMap_snd (m : ℕ) (j : ↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m)) :
    (((colMap m j).2 : ℕ) : ℤ) = ych m j.2 :=
  Int.toNat_of_nonneg (ych_spec m j.2).1

/-- Active rows of `cutMat` are pullbacks of folded rows. -/
lemma cut_entry_active (k m : ℕ) (r : ℤ) (hr : r ∈ Finset.Ico (0:ℤ) (2 ^ k))
    (j : ↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m)) :
    cutMat k m (⟨r, hr⟩, ⟨itin k r, (mem_words k _).2 (itin_length k _)⟩) j =
      (((if (Tn k r + 3 ^ (odd (itin k r)) * (((colMap m j).1 : ℕ) : ℤ)) % 2 ^ m
          = (((colMap m j).2 : ℕ) : ℤ) then (1 : ℚ) else 0 : ℚ)) : ℝ) := by
  simp only [cutMat]
  have hh : ((j.1.1.toNat : ℕ) : ℤ) = j.1.1 := Int.toNat_of_nonneg (Finset.mem_Ico.1 j.1.2).1
  rw [colMap_fst, colMap_snd]
  have e1 : itin (k + m) (r + 2 ^ k * j.1.1) = itin k r ++ itin m (Tn k r + 3 ^ (odd (itin k r)) * j.1.1) := by
    rw [itin_append]
    have := Tn_add_mul k r j.1.1.toNat
    rw [hh] at this
    rw [this, ← hh, itin_add_mul, hh]
  simp only [e1, List.append_cancel_left_eq, itin_iff_mod]
  by_cases h : (Tn k r + 3 ^ (odd (itin k r)) * j.1.1) % 2 ^ m = ych m j.2 <;> simp [h]

/-- Inactive rows vanish. -/
lemma cut_entry_inactive (k m : ℕ) (r : ℤ) (hr : r ∈ Finset.Ico (0:ℤ) (2 ^ k))
    (p : ↥(words k)) (hp : p.1 ≠ itin k r) (j : ↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m)) :
    cutMat k m (⟨r, hr⟩, p) j = 0 := by
  simp only [cutMat]
  have hl1 : (itin k (r + 2 ^ k * j.1.1)).length = p.1.length := by
    rw [itin_length]; exact ((mem_words k _).1 p.2).symm
  have : ¬ itin (k + m) (r + 2 ^ k * j.1.1) = p.1 ++ j.2.1 := by
    intro h
    rw [itin_append] at h
    have h2 := (List.append_inj h (by rw [itin_length]; exact ((mem_words k _).1 p.2).symm)).1
    have h3 : itin k (r + 2 ^ k * j.1.1) = itin k r := by
      rw [itin_eq_iff_dvd]; simp
    exact hp (by rw [← h2, h3])
  simp [this]

/-- Entrywise transport `ℚ → ℝ`. -/
def gmap {X : Type*} (f : X → ℚ) : X → ℝ := fun c => ((f c : ℚ) : ℝ)

lemma gmap_zero {X : Type*} : gmap (0 : X → ℚ) = 0 := by funext c; simp [gmap]
lemma gmap_add {X : Type*} (x y : X → ℚ) : gmap (x + y) = gmap x + gmap y := by
  funext c; simp [gmap]
lemma gmap_smul {X : Type*} (a : ℚ) (x : X → ℚ) : gmap (a • x) = (a : ℝ) • gmap x := by
  funext c; simp [gmap]

lemma gmap_span {X : Type*} (F : Finset (X → ℚ)) (S : Set (X → ℝ)) (hS : ∀ x ∈ F, gmap x ∈ S)
    (v : X → ℚ) (hv : v ∈ Submodule.span ℚ (F : Set (X → ℚ))) :
    gmap v ∈ Submodule.span ℝ S := by
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hv
  · intro x hx
    exact Submodule.subset_span (hS x hx)
  · rw [gmap_zero]; exact Submodule.zero_mem _
  · intro x y _ _ hx hy
    rw [gmap_add]; exact Submodule.add_mem _ hx hy
  · intro a x _ hx
    rw [gmap_smul]; exact Submodule.smul_mem _ _ hx

lemma cut_row_active (k m : ℕ) (r : ℤ) (hr : r ∈ Finset.Ico (0:ℤ) (2 ^ k)) :
    (cutMat k m).row (⟨r, hr⟩, ⟨itin k r, (mem_words k _).2 (itin_length k _)⟩) =
      (LinearMap.funLeft ℝ ℝ (colMap m)) (gmap (fun c : Fin (2 ^ m) × Fin (2 ^ m) =>
          (if (Tn k r + 3 ^ (odd (itin k r)) * ((c.1 : ℕ) : ℤ)) % 2 ^ m = ((c.2 : ℕ) : ℤ)
            then (1 : ℚ) else 0))) := by
  funext j
  rw [LinearMap.funLeft_apply]
  exact cut_entry_active k m r hr j

/-- **Bridge theorem.** For every `k` and `m ≥ 2` the real cut matrix has rank `≤ (4^m+20)/6`. -/
theorem cutMat_rank_le (k m : ℕ) (hm : 2 ≤ m) :
    (cutMat k m).rank ≤ (4 ^ m + 20) / 6 := by
  classical
  set L := LinearMap.funLeft ℝ ℝ (colMap m) with hL
  set S : Finset (Fin (2 ^ m) × Fin (2 ^ m) → ℝ) := (HaarRank.fam m).image gmap
  set T : Finset (↥(Finset.Ico (0:ℤ) (2 ^ m)) × ↥(words m) → ℝ) := S.image L with hTdef
  have hT : (T : Set _) = L '' (S : Set _) := by simp only [T, Finset.coe_image]
  rw [Matrix.rank_eq_finrank_span_row]
  have hsub : Submodule.span ℝ (Set.range (cutMat k m).row) ≤ Submodule.span ℝ (T : Set _) := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    obtain ⟨⟨r, hr⟩, p⟩ := i
    by_cases hp : p.1 = itin k r
    · have hpe : p = ⟨itin k r, (mem_words k _).2 (itin_length k _)⟩ := Subtype.ext hp
      subst hpe
      rw [cut_row_active]
      have h1 := gmap_span (HaarRank.fam m) (S : Set _) (fun x hx => Finset.mem_coe.2 (Finset.mem_image_of_mem _ hx)) _ (HaarRank.row_mem m (odd (itin k r)) (Tn k r))
      have h2 := Submodule.apply_mem_span_image_of_mem_span L h1
      rw [hT]
      exact h2
    · have hz : (cutMat k m).row (⟨r, hr⟩, p) = 0 := by
        funext j; exact cut_entry_inactive k m r hr p hp j
      rw [hz]; exact Submodule.zero_mem _
  have h1 := Submodule.finrank_mono hsub
  have h2 := finrank_span_finset_le_card (R := ℝ) T
  have h3 : T.card ≤ S.card := Finset.card_image_le
  have h4 : S.card ≤ (HaarRank.fam m).card := Finset.card_image_le
  have h5 := (HaarRank.card_fam m).trans (HaarRank.sum_eq m hm).le
  rw [← FoldedCount.totalKeys_eq m hm]
  exact h1.trans (h2.trans (h3.trans (h4.trans h5)))

end CutFolded

#print axioms CutFolded.cutMat_rank_le
