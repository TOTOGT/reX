import Mathlib
import RecRank
import CutMatExact
import FoldedRankBound

/-!
# Bridge: T21 (RecRank) applied to the real cut matrix (claude, 2026-12-24)

`CutFolded.rank_cutMat_le_classes`: for `j >= 2`, `rank (cutMat k (j+1)) <= #{(a, t mod 2^j) met by the level-k keys} + (4^j+20)/6`.
Chain: `cutMat_rank_eq` (real span of folded rows) -> `rank_le_rk` (Q-rank of the key set bounds it) -> `recrankN` (T21) ->
`rk_le_formula` (level-j keys with a power of 3 have rank <= (4^j+20)/6, from FoldedRankBound).
-/

open Finset

namespace RecRank

/-- coordinates of a `Fin n x Fin n` point as residues -/
def e (n : ℕ) (c : Fin n × Fin n) : ZMod n × ZMod n := (((c.1 : ℕ) : ZMod n), ((c.2 : ℕ) : ZMod n))

lemma e_surj (n : ℕ) [NeZero n] : Function.Surjective (e n) := by
  rintro ⟨u, v⟩
  refine ⟨(⟨u.val, ZMod.val_lt u⟩, ⟨v.val, ZMod.val_lt v⟩), ?_⟩
  simp [e]

lemma int_mod_iff (n : ℕ) (z : ℤ) (c : Fin n) :
    z % (n : ℤ) = ((c : ℕ) : ℤ) ↔ (z : ZMod n) = ((c : ℕ) : ZMod n) := by
  have hc : (((c : ℕ) : ℤ) : ZMod n) = ((c : ℕ) : ZMod n) := by simp
  rw [← hc, ZMod.intCast_eq_intCast_iff]
  have hlt : ((c : ℕ) : ℤ) < n := by exact_mod_cast c.isLt
  have h0 : (0 : ℤ) ≤ ((c : ℕ) : ℤ) := by positivity
  unfold Int.ModEq
  rw [Int.emod_eq_of_lt h0 hlt]


/-- generic-modulus versions of `cls`, `Pp` (reduction `ZMod n → ZMod h` for `h ∣ n`). -/
def clsN (n h : ℕ) [NeZero h] (hd : h ∣ n) (S : Finset (ZMod n × ZMod n)) : Finset (ZMod n × ZMod h) :=
  S.image (fun k => (k.1, ZMod.castHom hd (ZMod h) k.2))

def PpN (n h : ℕ) [NeZero h] (hd : h ∣ n) (S : Finset (ZMod n × ZMod n)) : Finset (ZMod h × ZMod h) :=
  (S.filter (fun k : ZMod n × ZMod n => (k.1, k.2 + (h : ZMod n)) ∈ S)).image
    (fun k => (ZMod.castHom hd (ZMod h) k.1, ZMod.castHom hd (ZMod h) k.2))

theorem recrankN (j n : ℕ) (hn : n = 2 * 2 ^ j) (hd : 2 ^ j ∣ n) (S : Finset (ZMod n × ZMod n)) :
    rk n S = (clsN n (2 ^ j) hd S).card + rk (2 ^ j) (PpN n (2 ^ j) hd S) := by
  subst hn
  exact recrank_pow2 j S

end RecRank

namespace CutFolded
open ShortcutSelection RecRank

/-- the key `(3^b, T^k r)` of a start `r`, as residues mod `2^m` -/
noncomputable def keyN (k m : ℕ) (r : ℤ) : ZMod (2 ^ m) × ZMod (2 ^ m) :=
  ((3 : ZMod (2 ^ m)) ^ (odd (itin k r)), ((Tn k r : ℤ) : ZMod (2 ^ m)))

noncomputable def keysAt (k m : ℕ) : Finset (ZMod (2 ^ m) × ZMod (2 ^ m)) :=
  (Finset.Ico (0 : ℤ) (2 ^ k)).image (keyN k m)

lemma Frow_eq (k m : ℕ) (r : ℤ) :
    Frow k m r = gmap (fun c => row (2 ^ m) (keyN k m r) (e (2 ^ m) c)) := by
  funext c
  simp only [Frow, gmap, row, e, keyN]
  have := int_mod_iff (2 ^ m) (Tn k r + 3 ^ (odd (itin k r)) * ((c.1 : ℕ) : ℤ)) c.2
  push_cast at this
  split_ifs with h1 h2 h2
  · simp [h2]
  · exfalso; apply h2; have := this.mp h1; rw [← this]; ring
  · exfalso; apply h1; apply this.mpr; rw [h2]; ring
  · simp [h2]

end CutFolded

namespace CutFolded
open ShortcutSelection RecRank

/-- transport of a `ℚ`-valued function on residues to a real function on `Fin n x Fin n`. -/
noncomputable def Phi (n : ℕ) : (ZMod n × ZMod n → ℚ) →ₗ[ℚ] (Fin n × Fin n → ℝ) :=
  (LinearMap.compLeft (Algebra.linearMap ℚ ℝ) (Fin n × Fin n)).comp (LinearMap.funLeft ℚ ℚ (e n))

lemma Phi_apply (n : ℕ) (v : ZMod n × ZMod n → ℚ) (c : Fin n × Fin n) :
    Phi n v c = ((v (e n c) : ℚ) : ℝ) := by
  simp [Phi]

lemma Frow_eq_Phi (k m : ℕ) (r : ℤ) : Frow k m r = Phi (2 ^ m) (row (2 ^ m) (keyN k m r)) := by
  rw [Frow_eq]; funext c; rw [Phi_apply]; rfl

/-- **Upper bound.** The real cut rank is at most the `ℚ`-rank of the key set. -/
theorem rank_le_rk (k m : ℕ) : (cutMat k m).rank ≤ rk (2 ^ m) (keysAt k m) := by
  classical
  rw [cutMat_rank_eq]
  set V0 := V (2 ^ m) (keysAt k m) with hV0
  let B := Module.finBasis ℚ V0
  let g : Fin (Module.finrank ℚ V0) → (Fin (2 ^ m) × Fin (2 ^ m) → ℝ) := fun i => Phi (2 ^ m) (B i : _)
  have hmem : ∀ v ∈ V0, Phi (2 ^ m) v ∈ Submodule.span ℝ (Set.range g) := by
    intro v hv
    have h1 : v = ∑ i, (B.repr ⟨v, hv⟩ i) • (B i : ZMod (2 ^ m) × ZMod (2 ^ m) → ℚ) := by
      have h0 := congrArg Subtype.val (B.sum_repr ⟨v, hv⟩)
      rw [Submodule.coe_sum] at h0
      simp only [Submodule.coe_smul] at h0
      exact h0.symm
    rw [h1, map_sum]
    refine Submodule.sum_mem _ (fun i _ => ?_)
    rw [map_smul]
    exact Submodule.smul_of_tower_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  have hsub : Submodule.span ℝ (Set.range fun r : ↥(Finset.Ico (0 : ℤ) (2 ^ k)) => Frow k m r.1)
      ≤ Submodule.span ℝ (Set.range g) := by
    rw [Submodule.span_le]
    rintro _ ⟨r, rfl⟩
    show Frow k m r.1 ∈ _
    rw [Frow_eq_Phi]
    apply hmem
    exact Submodule.subset_span ⟨keyN k m r.1, Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨r.1, r.2, rfl⟩), rfl⟩
  calc _ ≤ Module.finrank ℝ (Submodule.span ℝ (Set.range g)) := Submodule.finrank_mono hsub
    _ ≤ Fintype.card (Fin (Module.finrank ℚ V0)) := finrank_range_le_card g
    _ = _ := by rw [Fintype.card_fin]; rfl

end CutFolded

namespace CutFolded
open ShortcutSelection RecRank

/-- Level-`j` keys with `a` a power of three have rank at most `(4^j+20)/6`. -/
theorem rk_le_formula (j : ℕ) (hj : 2 ≤ j) (P : Finset (ZMod (2 ^ j) × ZMod (2 ^ j)))
    (hP : ∀ s ∈ P, ∃ b : ℕ, s.1 = (3 : ZMod (2 ^ j)) ^ b) : rk (2 ^ j) P ≤ (4 ^ j + 20) / 6 := by
  classical
  set L := LinearMap.funLeft ℚ ℚ (e (2 ^ j)) with hL
  have hinj : Function.Injective L := LinearMap.funLeft_injective_of_surjective _ _ _ (e_surj _)
  have hsub : (V (2 ^ j) P).map L ≤ Submodule.span ℚ ((HaarRank.fam j : Finset _) : Set _) := by
    unfold V
    rw [Submodule.map_span, Submodule.span_le]
    rintro _ ⟨_, ⟨s, hs, rfl⟩, rfl⟩
    obtain ⟨b, hb⟩ := hP s hs
    have := HaarRank.row_mem j b (s.2.val : ℤ)
    have heq : L (row (2 ^ j) s) = (fun c : Fin (2 ^ j) × Fin (2 ^ j) =>
        (if ((s.2.val : ℤ) + 3 ^ b * ((c.1 : ℕ) : ℤ)) % 2 ^ j = ((c.2 : ℕ) : ℤ) then (1 : ℚ) else 0)) := by
      funext c
      simp only [hL, LinearMap.funLeft_apply, row, e]
      have h1 := int_mod_iff (2 ^ j) ((s.2.val : ℤ) + 3 ^ b * ((c.1 : ℕ) : ℤ)) c.2
      push_cast at h1
      rw [ZMod.natCast_zmod_val] at h1
      rw [hb]
      have key : ((↑s.2.val + 3 ^ b * ((c.1 : ℕ) : ℤ)) % 2 ^ j = ((c.2 : ℕ) : ℤ)) ↔
          (((c.2 : ℕ) : ZMod (2 ^ j)) = 3 ^ b * ((c.1 : ℕ) : ZMod (2 ^ j)) + s.2) := by
        rw [h1]
        constructor <;> intro h <;> linear_combination (-1 : ZMod (2 ^ j)) * h
      exact if_congr key.symm rfl rfl
    rw [heq]; exact this
  have h1 : Module.finrank ℚ (V (2 ^ j) P) = Module.finrank ℚ ((V (2 ^ j) P).map L) :=
    (LinearEquiv.finrank_eq (Submodule.equivMapOfInjective L hinj _))
  have h2 := Submodule.finrank_mono hsub
  have h3 := finrank_span_finset_le_card (R := ℚ) (HaarRank.fam j)
  unfold rk
  exact h1.trans_le (h2.trans (h3.trans ((HaarRank.card_fam j).trans
    ((HaarRank.sum_eq j hj).le.trans (FoldedCount.totalKeys_eq j hj).le))))

end CutFolded

namespace CutFolded
open ShortcutSelection RecRank

/-- Elements of `PpN` of a level-`k` key set have `a` a power of three. -/
lemma PpN_pow3 (k j : ℕ) (hd : 2 ^ j ∣ 2 ^ (j + 1)) :
    ∀ s ∈ PpN (2 ^ (j + 1)) (2 ^ j) hd (keysAt k (j + 1)),
      ∃ b : ℕ, s.1 = (3 : ZMod (2 ^ j)) ^ b := by
  intro s hs
  simp only [PpN, Finset.mem_image, Finset.mem_filter] at hs
  obtain ⟨κ, ⟨hκ, _⟩, rfl⟩ := hs
  simp only [keysAt, Finset.mem_image] at hκ
  obtain ⟨r, _, rfl⟩ := hκ
  refine ⟨odd (itin k r), ?_⟩
  show ZMod.castHom hd (ZMod (2 ^ j)) ((3 : ZMod (2 ^ (j + 1))) ^ (odd (itin k r))) = _
  rw [map_pow, map_ofNat]

/-- **Top-level law, upper bound.** For `j ≥ 2` (so `m = j+1 ≥ 3`): the real cut rank at level `k`
is at most the number of classes `(a, t mod 2^j)` met by the level-`k` keys plus `(4^j+20)/6`.
Each class missing at the top level lowers the bound by one. -/
theorem rank_cutMat_le_classes (k j : ℕ) (hj : 2 ≤ j) :
    (cutMat k (j + 1)).rank ≤
      (clsN (2 ^ (j + 1)) (2 ^ j) (pow_dvd_pow 2 (Nat.le_succ j)) (keysAt k (j + 1))).card
        + (4 ^ j + 20) / 6 := by
  have h1 := rank_le_rk k (j + 1)
  have h2 := recrankN j (2 ^ (j + 1)) (by ring) (pow_dvd_pow 2 (Nat.le_succ j)) (keysAt k (j + 1))
  have h3 := rk_le_formula j hj _ (PpN_pow3 k j (pow_dvd_pow 2 (Nat.le_succ j)))
  omega

end CutFolded

#print axioms CutFolded.rank_cutMat_le_classes

#print axioms CutFolded.rank_le_rk
#print axioms CutFolded.rk_le_formula
#print axioms RecRank.recrankN
