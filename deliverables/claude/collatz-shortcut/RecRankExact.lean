import Mathlib
import RecRank
import RecRankBridge
import FoldedRankSharp3

/-!
# Exact form (claude, 2026-12-24)

`CutFolded.rank_cutMat_eq_rk`: `rank (cutMat k m) = rk (2^m) (keysAt k m)` for all k, m (real rank = rational rank of the key set,
via `linearIndependent_algebraMap_comp_iff`).  `CutFolded.rank_cutMat_eq_of_full`: if the pair set `P'` of the level-k keys contains every
level-j key `(3^b, t)`, then `rank (cutMat k (j+1)) = #classes + (4^j+20)/6` exactly (uses `Sharp.sharp_eq`).
-/

open Finset

namespace RecRank

variable {X Y : Type*} [Finite X] [Finite Y]

/-- `ℚ → ℝ` transport along a map `g : Y → X`. -/
noncomputable def Psi (g : Y → X) : (X → ℚ) →ₗ[ℚ] (Y → ℝ) :=
  (LinearMap.compLeft (Algebra.linearMap ℚ ℝ) Y).comp (LinearMap.funLeft ℚ ℚ g)

lemma Psi_apply (g : Y → X) (v : X → ℚ) (y : Y) : Psi g v y = ((v (g y) : ℚ) : ℝ) := by
  simp [Psi]

lemma Psi_mem_span (g : Y → X) (F : Set (X → ℚ)) (v : X → ℚ) (hv : v ∈ Submodule.span ℚ F) :
    Psi g v ∈ Submodule.span ℝ (Psi g '' F) := by
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hv
  · intro x hx; exact Submodule.subset_span ⟨x, hx, rfl⟩
  · rw [map_zero]; exact Submodule.zero_mem _
  · intro x y _ _ hx hy; rw [map_add]; exact Submodule.add_mem _ hx hy
  · intro a x _ hx; rw [map_smul]; exact Submodule.smul_of_tower_mem _ _ hx

/-- The real rank of the transported vectors equals the rational rank (`g` surjective). -/
theorem real_span_finrank (g : Y → X) (hg : Function.Surjective g) (F : Set (X → ℚ)) :
    Module.finrank ℝ (Submodule.span ℝ (Psi g '' F)) = Module.finrank ℚ (Submodule.span ℚ F) := by
  classical
  have : Fintype X := Fintype.ofFinite X
  have : Fintype Y := Fintype.ofFinite Y
  set V0 := Submodule.span ℚ F with hV0
  let B := Module.finBasis ℚ V0
  let d := Module.finrank ℚ V0
  let gv : Fin d → (Y → ℝ) := fun i => Psi g (B i : X → ℚ)
  apply le_antisymm
  · -- ≤
    have hsub : Submodule.span ℝ (Psi g '' F) ≤ Submodule.span ℝ (Set.range gv) := by
      rw [Submodule.span_le]
      rintro _ ⟨v, hv, rfl⟩
      have h1 : v = ∑ i, (B.repr ⟨v, Submodule.subset_span hv⟩ i) • (B i : X → ℚ) := by
        have h0 := congrArg Subtype.val (B.sum_repr ⟨v, Submodule.subset_span hv⟩)
        rw [Submodule.coe_sum] at h0
        simp only [Submodule.coe_smul] at h0
        exact h0.symm
      rw [SetLike.mem_coe, h1, map_sum]
      refine Submodule.sum_mem _ (fun i _ => ?_)
      rw [map_smul]
      exact Submodule.smul_of_tower_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
    calc _ ≤ Module.finrank ℝ (Submodule.span ℝ (Set.range gv)) := Submodule.finrank_mono hsub
      _ ≤ Fintype.card (Fin d) := finrank_range_le_card gv
      _ = d := Fintype.card_fin d
  · -- ≥
    have hli : LinearIndependent ℚ (fun i : Fin d => ((B i : X → ℚ) ∘ g)) := by
      have h1 : LinearIndependent ℚ (fun i : Fin d => (B i : X → ℚ)) :=
        B.linearIndependent.map' V0.subtype (by simp)
      have hinj : LinearMap.ker (LinearMap.funLeft ℚ ℚ g) = ⊥ :=
        LinearMap.ker_eq_bot.mpr (LinearMap.funLeft_injective_of_surjective _ _ _ hg)
      exact h1.map' (LinearMap.funLeft ℚ ℚ g) hinj
    have hli' : LinearIndependent ℝ gv := by
      have := (linearIndependent_algebraMap_comp_iff (R := ℚ) (S := ℝ)
        (v := fun i : Fin d => ((B i : X → ℚ) ∘ g))).mpr hli
      convert this using 1
      funext i y
      simp [gv, Psi_apply]
    have hmem : ∀ i, gv i ∈ Submodule.span ℝ (Psi g '' F) := fun i =>
      Psi_mem_span g F _ (B i).2
    have hsub : Submodule.span ℝ (Set.range gv) ≤ Submodule.span ℝ (Psi g '' F) := by
      rw [Submodule.span_le]; rintro _ ⟨i, rfl⟩; exact hmem i
    have := finrank_span_eq_card hli'
    calc d = Fintype.card (Fin d) := (Fintype.card_fin d).symm
      _ = _ := this.symm
      _ ≤ _ := Submodule.finrank_mono hsub


end RecRank

namespace CutFolded
open ShortcutSelection RecRank

lemma Phi_eq_Psi (n : ℕ) : Phi n = Psi (e n) := rfl

/-- **Exact identification.** The real cut rank equals the rational rank of the key set. -/
theorem rank_cutMat_eq_rk (k m : ℕ) : (cutMat k m).rank = rk (2 ^ m) (keysAt k m) := by
  classical
  rw [cutMat_rank_eq]
  have hset : Set.range (fun r : ↥(Finset.Ico (0 : ℤ) (2 ^ k)) => Frow k m r.1)
      = Psi (e (2 ^ m)) '' (row (2 ^ m) '' ((keysAt k m : Finset _) : Set _)) := by
    ext v
    constructor
    · rintro ⟨r, rfl⟩
      refine ⟨row (2 ^ m) (keyN k m r.1), ⟨keyN k m r.1, ?_, rfl⟩, ?_⟩
      · exact Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨r.1, r.2, rfl⟩)
      · exact (Frow_eq_Phi k m r.1).symm
    · rintro ⟨_, ⟨κ, hκ, rfl⟩, rfl⟩
      obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hκ)
      exact ⟨⟨r, hr⟩, Frow_eq_Phi k m r⟩
  rw [hset]
  have := real_span_finrank (e (2 ^ m)) (e_surj _) (row (2 ^ m) '' ((keysAt k m : Finset _) : Set _))
  exact this

/-- If the level-`j` pair set contains every key `(3^b, t)`, the rank is exactly
`#classes + (4^j+20)/6`. -/
theorem rank_cutMat_eq_of_full (k j : ℕ) (hj : 2 ≤ j)
    (hfull : ∀ (b : ℕ) (t : ZMod (2 ^ j)),
      ((3 : ZMod (2 ^ j)) ^ b, t) ∈ PpN (2 ^ (j + 1)) (2 ^ j) (pow_dvd_pow 2 (Nat.le_succ j)) (keysAt k (j + 1))) :
    (cutMat k (j + 1)).rank =
      (clsN (2 ^ (j + 1)) (2 ^ j) (pow_dvd_pow 2 (Nat.le_succ j)) (keysAt k (j + 1))).card
        + (4 ^ j + 20) / 6 := by
  classical
  have hup := rank_cutMat_le_classes k j hj
  have h1 := rank_cutMat_eq_rk k (j + 1)
  have h2 := recrankN j (2 ^ (j + 1)) (by ring) (pow_dvd_pow 2 (Nat.le_succ j)) (keysAt k (j + 1))
  set P := PpN (2 ^ (j + 1)) (2 ^ j) (pow_dvd_pow 2 (Nat.le_succ j)) (keysAt k (j + 1)) with hP
  -- lower bound: rk P >= (4^j+20)/6
  have hlow : (4 ^ j + 20) / 6 ≤ rk (2 ^ j) P := by
    have hA := Sharp.sharp_eq j hj
    rw [Matrix.rank_eq_finrank_span_row] at hA
    let F : Set (ZMod (2 ^ j) × ZMod (2 ^ j) → ℚ) :=
      row (2 ^ j) '' ((Finset.univ.image (fun p : Fin (Sharp.ordL j) × ZMod (2 ^ j) =>
        ((3 : ZMod (2 ^ j)) ^ (p.1 : ℕ), p.2)) : Finset _) : Set _)
    have hset : Set.range (Sharp.A j (Sharp.ordL j)).row = Psi (id : ZMod (2 ^ j) × ZMod (2 ^ j) → _) '' F := by
      ext v
      constructor
      · rintro ⟨i, rfl⟩
        refine ⟨row (2 ^ j) ((3 : ZMod (2 ^ j)) ^ (i.1 : ℕ), i.2), ⟨_, ?_, rfl⟩, ?_⟩
        · exact Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩)
        · funext c
          rw [Psi_apply]
          simp only [Sharp.A, Matrix.of_apply, Matrix.row_apply, Sharp.row, row, id]
          split_ifs with a1 a2 a2 <;> first | rfl | (exfalso; simp_all [add_comm, eq_comm]) 
      · rintro ⟨_, ⟨κ, hκ, rfl⟩, rfl⟩
        obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hκ)
        refine ⟨i, ?_⟩
        funext c
        rw [Psi_apply]
        simp only [Sharp.A, Matrix.of_apply, Matrix.row_apply, Sharp.row, row, id]
        split_ifs with a1 a2 a2 <;> first | rfl | (exfalso; simp_all [add_comm, eq_comm])
    rw [hset, real_span_finrank id Function.surjective_id F] at hA
    have hsub : Submodule.span ℚ F ≤ V (2 ^ j) P := by
      unfold V
      apply Submodule.span_mono
      apply Set.image_mono
      intro κ hκ
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hκ)
      exact Finset.mem_coe.mpr (hfull _ _)
    have := Submodule.finrank_mono hsub
    unfold rk
    omega
  omega

end CutFolded

#print axioms CutFolded.rank_cutMat_eq_rk
#print axioms CutFolded.rank_cutMat_eq_of_full
