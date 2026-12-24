import Mathlib
import RecRankExact
import CutMatWit5
import CutMatMono

namespace CutFolded
open ShortcutSelection RecRank

set_option maxRecDepth 100000 in
theorem pfull_8_4 : ∀ b ∈ Finset.range 2, ∀ t : ZMod (2 ^ 3),
    ((3 : ZMod (2 ^ 3)) ^ b, t) ∈ PpN (2 ^ (3 + 1)) (2 ^ 3) (pow_dvd_pow 2 (Nat.le_succ 3)) (keysAt 8 (3 + 1)) := by
  decide +kernel

set_option maxRecDepth 100000 in
theorem cls_8_4 :
    (clsN (2 ^ (3 + 1)) (2 ^ 3) (pow_dvd_pow 2 (Nat.le_succ 3)) (keysAt 8 (3 + 1))).card = 32 := by
  decide +kernel

lemma pow3_reduce_8 (b : ℕ) : (3 : ZMod (2 ^ 3)) ^ b = 3 ^ (b % 2) := by
  have h2 : orderOf (3 : ZMod (2 ^ 3)) = 2 := by
    rw [Sharp.orderOf_eq_ordL 3 (by norm_num)]; simp [Sharp.ordL]
  have e : (3 : ZMod (2 ^ 3)) ^ b = 3 ^ (b % orderOf (3 : ZMod (2 ^ 3))) := (pow_mod_orderOf _ _).symm
  rw [h2] at e; exact e

theorem rank_cutMat_8_4' : (cutMat 8 (3 + 1)).rank = 46 := by
  have hfull : ∀ (b : ℕ) (t : ZMod (2 ^ 3)),
      ((3 : ZMod (2 ^ 3)) ^ b, t) ∈ PpN (2 ^ (3 + 1)) (2 ^ 3) (pow_dvd_pow 2 (Nat.le_succ 3)) (keysAt 8 (3 + 1)) := by
    intro b t
    rw [pow3_reduce_8]
    exact pfull_8_4 (b % 2) (Finset.mem_range.mpr (Nat.mod_lt _ (by norm_num))) t
  have h := rank_cutMat_eq_of_full 8 3 (by norm_num) hfull
  rw [cls_8_4] at h
  rw [h]
  norm_num

set_option maxRecDepth 100000 in
theorem absent_classes_4_7 : ∀ r ∈ Finset.Ico (0 : ℤ) (2 ^ 7),
    (((3 : ZMod (2 ^ 4)) ^ (odd (itin 7 r)),
      ZMod.castHom (pow_dvd_pow 2 (by norm_num : 3 ≤ 4)) (ZMod (2 ^ 3)) ((Tn 7 r : ℤ) : ZMod (2 ^ 4))) ∉
      ({(1, 3), (3, 5), (9, 3), (11, 7)} : Finset (ZMod (2 ^ 4) × ZMod (2 ^ 3)))) := by
  decide +kernel

lemma pow3_mem_4 (n : ℕ) :
    (3 : ZMod (2 ^ 4)) ^ n ∈ (Finset.range 4).image (fun b : ℕ => (3 : ZMod (2 ^ 4)) ^ b) := by
  have h4 : orderOf (3 : ZMod (2 ^ 4)) = 4 := by
    rw [Sharp.orderOf_eq_ordL 4 (by norm_num)]; simp [Sharp.ordL]
  have e : (3 : ZMod (2 ^ 4)) ^ n = 3 ^ (n % orderOf (3 : ZMod (2 ^ 4))) := (pow_mod_orderOf _ _).symm
  rw [h4] at e
  rw [e]
  exact Finset.mem_image.mpr ⟨n % 4, Finset.mem_range.mpr (Nat.mod_lt _ (by norm_num)), rfl⟩

theorem classes_4_7 :
    (clsN (2 ^ 4) (2 ^ 3) (pow_dvd_pow 2 (by norm_num)) (keysAt 7 4)).card ≤ 28 := by
  classical
  have hcard : ((((Finset.range 4).image (fun b : ℕ => (3 : ZMod (2 ^ 4)) ^ b)) ×ˢ
      (Finset.univ : Finset (ZMod (2 ^ 3)))) \
      ({(1, 3), (3, 5), (9, 3), (11, 7)} : Finset (ZMod (2 ^ 4) × ZMod (2 ^ 3)))).card = 28 := by
    decide +kernel
  rw [← hcard]
  apply Finset.card_le_card
  intro p hp
  simp only [clsN, keysAt, keyN, Finset.mem_image] at hp
  obtain ⟨κ, ⟨r, hr, rfl⟩, rfl⟩ := hp
  rw [Finset.mem_sdiff, Finset.mem_product]
  exact ⟨⟨pow3_mem_4 _, Finset.mem_univ _⟩, absent_classes_4_7 r hr⟩

lemma rank_le_of_classes' (k m j c : ℕ) (hj : 2 ≤ j) (hm : m = j + 1)
    (hc : (clsN (2 ^ m) (2 ^ j) (pow_dvd_pow 2 (by omega)) (keysAt k m)).card ≤ c) :
    (cutMat k m).rank ≤ c + (4 ^ j + 20) / 6 := by
  subst hm
  have := rank_cutMat_le_classes k j hj
  omega

theorem rank_cutMat_7_4_le : (cutMat 7 4).rank ≤ 42 := by
  have h := rank_le_of_classes' 7 4 3 28 (by norm_num) rfl classes_4_7
  norm_num at h
  exact h

/-- **Rank saturation threshold at `m = 4` is exactly 8** (below the fullness threshold 9), in Lean. -/
theorem rank_saturation_m4 :
    (∀ k ≥ 8, (cutMat k 4).rank = 46) ∧ (∀ k ≤ 7, (cutMat k 4).rank ≤ 42) := by
  have hmono : Monotone (fun n => (cutMat n 4).rank) :=
    monotone_nat_of_le_succ (fun n => rank_cutMat_mono n 4)
  refine ⟨fun k hk => ?_, fun k hk => (hmono hk).trans rank_cutMat_7_4_le⟩
  have h8 : (cutMat 8 4).rank = 46 := rank_cutMat_8_4'
  have hle : (cutMat k 4).rank ≤ 46 := by
    have := cutMat_rank_le k 4 (by norm_num)
    simpa using this
  have hge : 46 ≤ (cutMat k 4).rank := h8 ▸ hmono hk
  omega

end CutFolded

#print axioms CutFolded.rank_cutMat_8_4'
#print axioms CutFolded.rank_cutMat_7_4_le
#print axioms CutFolded.rank_saturation_m4
