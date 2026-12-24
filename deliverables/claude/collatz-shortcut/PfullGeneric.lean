import Mathlib
import RecRankExact
import OneZero

/-!
# Generic form of the P' non-fullness link (replaces the per-m copies in Label7Link / Label8 / Label9)

`CutFolded.not_pfull_of_missing`: for any level `j`, depth `k` and label-class `(l, t)`, if no pair of starts
`r, r' < 2^k` with `3^(odd r) = 3^l (mod 2^j)`, equal odd counts, `T^k r = t` and `T^k r' = t + 2^j` (mod `2^(j+1)`) exists,
and `3^b` is injective mod `2^(j+1)` on `b <= k`, then the hypothesis of `rank_cutMat_eq_of_full` (P' full at level j)
fails at depth k.  No counting is done here; the counting lemma (such a `t` exists) is supplied per instance.
-/

namespace CutFolded
open ShortcutSelection RecRank

theorem not_pfull_of_missing (j k l : ℕ) (t : ℤ) (ht0 : 0 ≤ t) (ht1 : t < 2 ^ j)
    (hinj : ∀ b < k + 1, ∀ b' < k + 1, 3 ^ b % 2 ^ (j + 1) = 3 ^ b' % 2 ^ (j + 1) → b = b')
    (hmiss : ∀ r r' : ℤ, 0 ≤ r → r < 2 ^ k → 0 ≤ r' → r' < 2 ^ k →
      3 ^ odd (itin k r) % 2 ^ j = 3 ^ l % 2 ^ j → odd (itin k r') = odd (itin k r) →
      Tn k r % 2 ^ j = t → Tn k r' % 2 ^ j = t → Tn k r % 2 ^ (j + 1) = Tn k r' % 2 ^ (j + 1)) :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ j)),
      ((3 : ZMod (2 ^ j)) ^ b, t) ∈ PpN (2 ^ (j + 1)) (2 ^ j) (pow_dvd_pow 2 (Nat.le_succ j)) (keysAt k (j + 1))) := by
  classical
  intro hfull
  have hmem := hfull l ((t : ℤ) : ZMod (2 ^ j))
  simp only [PpN, Finset.mem_image, Finset.mem_filter, keysAt, Finset.mem_Ico, Prod.exists, Prod.mk.injEq] at hmem
  obtain ⟨x1, x2, ⟨⟨r, ⟨hr0, hr1⟩, hrk⟩, ⟨r', ⟨hr0', hr1'⟩, hrk'⟩⟩, hc1, hc2⟩ := hmem
  simp only [keyN, Prod.mk.injEq] at hrk hrk'
  obtain ⟨hk1, hk2⟩ := hrk
  obtain ⟨hk1', hk2'⟩ := hrk'
  subst hk2
  subst hk1
  have hle : ∀ x : ℤ, odd (itin k x) < k + 1 := fun x => by
    have := OneZero.odd_le' (itin k x); rw [itin_length] at this; omega
  have hodd : odd (itin k r') = odd (itin k r) := by
    have h2 : ((3 ^ odd (itin k r') : ℕ) : ZMod (2 ^ (j + 1))) = ((3 ^ odd (itin k r) : ℕ) : ZMod (2 ^ (j + 1))) := by
      push_cast; exact hk1'
    rw [ZMod.natCast_eq_natCast_iff'] at h2
    exact hinj _ (hle r') _ (hle r) h2
  have hlab : 3 ^ odd (itin k r) % 2 ^ j = 3 ^ l % 2 ^ j := by
    have h1 : (3 : ZMod (2 ^ j)) ^ odd (itin k r) = 3 ^ l := by
      have h3 : (ZMod.castHom (pow_dvd_pow 2 (Nat.le_succ j)) (ZMod (2 ^ j))) (3 : ZMod (2 ^ (j + 1))) = 3 := map_ofNat _ 3
      rw [map_pow, h3] at hc1
      exact hc1
    have h2 : ((3 ^ odd (itin k r) : ℕ) : ZMod (2 ^ j)) = ((3 ^ l : ℕ) : ZMod (2 ^ j)) := by
      push_cast; exact h1
    rw [ZMod.natCast_eq_natCast_iff'] at h2
    exact h2
  have e1 : Tn k r % 2 ^ j = t := by
    have h : ((Tn k r : ℤ) : ZMod (2 ^ j)) = ((t : ℤ) : ZMod (2 ^ j)) := by
      simpa [map_intCast] using hc2
    have := (ZMod.intCast_eq_intCast_iff _ _ _).1 h
    unfold Int.ModEq at this
    push_cast at this
    rw [this]; exact Int.emod_eq_of_lt ht0 ht1
  have e2 : Tn k r' ≡ Tn k r + 2 ^ j [ZMOD 2 ^ (j + 1)] := by
    have h := (ZMod.intCast_eq_intCast_iff _ _ _).1 (show ((Tn k r' : ℤ) : ZMod (2 ^ (j + 1))) = ((Tn k r + 2 ^ j : ℤ) : ZMod (2 ^ (j + 1))) by push_cast; simpa using hk2')
    simpa using h
  have e3 : Tn k r' % 2 ^ j = t := by
    have h1 : Tn k r' ≡ Tn k r + 2 ^ j [ZMOD 2 ^ j] :=
      Int.ModEq.of_dvd (pow_dvd_pow 2 (Nat.le_succ j)) (by simpa using e2)
    have h2 : Tn k r + 2 ^ j ≡ Tn k r [ZMOD 2 ^ j] := by
      unfold Int.ModEq; simp
    have h3 := h1.trans h2
    unfold Int.ModEq at h3; rw [h3]; exact e1
  have hne := hmiss r r' hr0 hr1 hr0' hr1' hlab hodd e1 e3
  have hpos : (0 : ℤ) < 2 ^ j := by positivity
  have h4 : Tn k r' ≡ Tn k r [ZMOD 2 ^ (j + 1)] := by
    unfold Int.ModEq; exact hne.symm
  have h5 : Tn k r + 2 ^ j ≡ Tn k r + 0 [ZMOD 2 ^ (j + 1)] := by
    simpa using e2.symm.trans h4
  have h6 := Int.ModEq.add_left_cancel' (Tn k r) h5
  have h7 : (2 : ℤ) ^ (j + 1) ∣ 2 ^ j := (Int.modEq_zero_iff_dvd).1 h6
  have h8 := Int.le_of_dvd hpos h7
  have : (2 : ℤ) ^ (j + 1) = 2 * 2 ^ j := by ring
  omega

end CutFolded
