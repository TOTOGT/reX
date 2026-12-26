import Mathlib
import RecRankExact
import CutMatWit5
import CutMatMono

namespace CutFolded
open ShortcutSelection RecRank

set_option maxRecDepth 100000 in
/-- At `m = 5`, `k = 12` no start reaches the top-level class `(a, t mod 16) = (27, 15)`. -/
theorem absent_class_5_12 : ∀ r ∈ Finset.Ico (0 : ℤ) (2 ^ 12),
    ¬ ((3 : ZMod (2 ^ 5)) ^ (odd (itin 12 r)) = 27 ∧
       ZMod.castHom (pow_dvd_pow 2 (by norm_num : 4 ≤ 5)) (ZMod (2 ^ 4)) ((Tn 12 r : ℤ) : ZMod (2 ^ 5)) = 15) := by
  decide +kernel

lemma pow3_mem_5 (n : ℕ) :
    (3 : ZMod (2 ^ 5)) ^ n ∈ (Finset.range 8).image (fun b : ℕ => (3 : ZMod (2 ^ 5)) ^ b) := by
  have h8 : orderOf (3 : ZMod (2 ^ 5)) = 8 := by
    rw [Sharp.orderOf_eq_ordL 5 (by norm_num)]; simp [Sharp.ordL]
  have e : (3 : ZMod (2 ^ 5)) ^ n = 3 ^ (n % orderOf (3 : ZMod (2 ^ 5))) := (pow_mod_orderOf _ _).symm
  rw [h8] at e
  rw [e]
  exact Finset.mem_image.mpr ⟨n % 8, Finset.mem_range.mpr (Nat.mod_lt _ (by norm_num)), rfl⟩

theorem classes_5_12 :
    (clsN (2 ^ 5) (2 ^ 4) (pow_dvd_pow 2 (by norm_num)) (keysAt 12 5)).card ≤ 127 := by
  classical
  have hcard : ((((Finset.range 8).image (fun b : ℕ => (3 : ZMod (2 ^ 5)) ^ b)) ×ˢ
      (Finset.univ : Finset (ZMod (2 ^ 4)))).erase ((27 : ZMod (2 ^ 5)), (15 : ZMod (2 ^ 4)))).card = 127 := by
    decide +kernel
  rw [← hcard]
  apply Finset.card_le_card
  intro p hp
  simp only [clsN, keysAt, keyN, Finset.mem_image] at hp
  obtain ⟨κ, ⟨r, hr, rfl⟩, rfl⟩ := hp
  rw [Finset.mem_erase, Finset.mem_product]
  refine ⟨?_, pow3_mem_5 _, Finset.mem_univ _⟩
  intro heq
  apply absent_class_5_12 r hr
  have := Prod.mk.inj heq
  exact ⟨this.1, this.2⟩

lemma rank_le_of_classes (k m j c : ℕ) (hj : 2 ≤ j) (hm : m = j + 1)
    (hc : (clsN (2 ^ m) (2 ^ j) (pow_dvd_pow 2 (by omega)) (keysAt k m)).card ≤ c) :
    (cutMat k m).rank ≤ c + (4 ^ j + 20) / 6 := by
  subst hm
  have := rank_cutMat_le_classes k j hj
  omega

theorem rank_cutMat_12_5_le : (cutMat 12 5).rank ≤ 173 := by
  have h := rank_le_of_classes 12 5 4 127 (by norm_num) rfl classes_5_12
  norm_num at h
  exact h

/-- **Rank saturation threshold at `m = 5` is exactly 13**, in Lean:
`rank (cutMat k 5) = 174 = (4^5+20)/6` for `k ≥ 13` (CutMatWit5) and `≤ 173` for every `k ≤ 12`
(top-level class `(27, 15)` is never reached for `k = 12`, `rank_cutMat_12_5_le`, and monotonicity). -/
theorem rank_saturation_m5 :
    (∀ k ≥ 13, (cutMat k 5).rank = 174) ∧ (∀ k ≤ 12, (cutMat k 5).rank ≤ 173) := by
  refine ⟨rank_cutMat_13_5, fun k hk => ?_⟩
  have hmono : Monotone (fun n => (cutMat n 5).rank) :=
    monotone_nat_of_le_succ (fun n => rank_cutMat_mono n 5)
  exact (hmono hk).trans rank_cutMat_12_5_le

end CutFolded

#print axioms CutFolded.absent_class_5_12
#print axioms CutFolded.classes_5_12
#print axioms CutFolded.rank_cutMat_12_5_le
#print axioms CutFolded.rank_saturation_m5
