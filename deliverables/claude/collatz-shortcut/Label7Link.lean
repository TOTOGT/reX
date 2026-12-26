import Mathlib
import Label7Final
import RecRankExact

/-!
# Linking `label7_missing` to the repository's P' definition

`CutFolded.not_pfull_11_264`: the hypothesis of `rank_cutMat_eq_of_full` at level `j = 10` (every `(3^b, t)` lies in
`PpN 2048 1024 (keysAt 264 11)`) FAILS for k = 264.  So the K(11) >= 265 counting argument is stated against the very
definition used by RecRankExact.  (Only k = 264; persistence to smaller k is the Lean nesting lemma, not re-derived here.)
-/

namespace CutFolded
open ShortcutSelection RecRank

lemma pow3_inj : ∀ b < 265, ∀ b' < 265, 3 ^ b % 2048 = 3 ^ b' % 2048 → b = b' := by decide +kernel
lemma pow3_lab : ∀ b < 265, 3 ^ b % 1024 = 3 ^ 7 % 1024 → b % 256 = 7 := by decide +kernel

theorem not_pfull_11_264 :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 10)),
      ((3 : ZMod (2 ^ 10)) ^ b, t) ∈ PpN (2 ^ (10 + 1)) (2 ^ 10) (pow_dvd_pow 2 (Nat.le_succ 10)) (keysAt 264 (10 + 1))) := by
  classical
  intro hfull
  obtain ⟨t, ht, hmiss⟩ := label7_missing
  have hmem := hfull 7 (t : ZMod (2 ^ 10))
  simp only [PpN, Finset.mem_image, Finset.mem_filter, keysAt, Finset.mem_Ico, Prod.exists, Prod.mk.injEq] at hmem
  obtain ⟨x1, x2, ⟨⟨r, ⟨hr0, hr1⟩, hrk⟩, ⟨r', ⟨hr0', hr1'⟩, hrk'⟩⟩, hc1, hc2⟩ := hmem
  simp only [keyN, Prod.mk.injEq] at hrk hrk'
  obtain ⟨hk1, hk2⟩ := hrk
  obtain ⟨hk1', hk2'⟩ := hrk'
  subst hk2
  subst hk1
  have hle : ∀ x : ℤ, odd (itin 264 x) < 265 := fun x => by
    have := OneZero.odd_le' (itin 264 x); rw [itin_length] at this; omega
  have hodd : odd (itin 264 r') = odd (itin 264 r) := by
    have h2 : ((3 ^ odd (itin 264 r') : ℕ) : ZMod (2 ^ (10 + 1))) = ((3 ^ odd (itin 264 r) : ℕ) : ZMod (2 ^ (10 + 1))) := by
      push_cast; exact hk1'
    rw [ZMod.natCast_eq_natCast_iff'] at h2
    norm_num at h2
    exact pow3_inj _ (hle r') _ (hle r) h2
  have hlab : odd (itin 264 r) % 256 = 7 := by
    have h1 : (3 : ZMod (2 ^ 10)) ^ odd (itin 264 r) = 3 ^ 7 := by
      have h3 : (ZMod.castHom (pow_dvd_pow 2 (Nat.le_succ 10)) (ZMod (2 ^ 10))) (3 : ZMod (2 ^ (10 + 1))) = 3 := map_ofNat _ 3
      rw [map_pow, h3] at hc1
      exact hc1
    have h2 : ((3 ^ odd (itin 264 r) : ℕ) : ZMod (2 ^ 10)) = ((3 ^ 7 : ℕ) : ZMod (2 ^ 10)) := by
      push_cast; exact h1
    rw [ZMod.natCast_eq_natCast_iff'] at h2
    norm_num at h2
    exact pow3_lab _ (hle r) h2
  have e1 : Tn 264 r % 1024 = (t : ℤ) := by
    have h : ((Tn 264 r : ℤ) : ZMod (2 ^ 10)) = (((t : ℕ) : ℤ) : ZMod (2 ^ 10)) := by
      have := hc2
      simpa [map_intCast] using this
    have := (ZMod.intCast_eq_intCast_iff _ _ _).1 h
    unfold Int.ModEq at this
    norm_num at this
    omega
  have e2 : Tn 264 r' % 2048 = (Tn 264 r + 1024) % 2048 := by
    have h : ((Tn 264 r' : ℤ) : ZMod (2 ^ (10 + 1))) = ((Tn 264 r + 1024 : ℤ) : ZMod (2 ^ (10 + 1))) := by
      push_cast; simpa using hk2'
    have := (ZMod.intCast_eq_intCast_iff _ _ _).1 h
    unfold Int.ModEq at this
    norm_num at this
    omega
  have hcase : (Tn 264 r % 2048 = t ∧ Tn 264 r' % 2048 = t + 1024) ∨
      (Tn 264 r' % 2048 = t ∧ Tn 264 r % 2048 = t + 1024) := by omega
  rcases hcase with ⟨a, b⟩ | ⟨a, b⟩
  · exact hmiss r r' hr0 hr1 hr0' hr1' hlab hodd a b
  · exact hmiss r' r hr0' hr1' hr0 hr1 (by rw [hodd]; exact hlab) hodd.symm a b

end CutFolded
#print axioms CutFolded.not_pfull_11_264
