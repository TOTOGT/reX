import Mathlib
import Label8

/-!
# K(13) >= 1034 for the P' route (Lean): m = 13, label 8, k = 1033

Odd counts `b = 8 (mod 1024)` with `b <= 1033` are 8 and 1032.  b = 8: endpoint `< 6587`, not divisible by 3, so at most
`b9Classes.card` pair classes; b = 1032 = k-1: at most 1033 itineraries (CountBound.S1_card).  830 + 1033 = 2034 < 4096.
Then the same linking/persistence steps as for m = 11.
-/

set_option maxRecDepth 100000
namespace CutFolded
open ShortcutSelection CountBound OneZero RecRank

def okRes9 (u : ℕ) : Bool := (u < 6587 && u % 3 != 0) || (u + 8192 < 6587 && (u + 8192) % 3 != 0)

def b9Classes : Finset ℕ := (Finset.range 4096).filter (fun t => okRes9 t && okRes9 (t + 4096))

set_option maxRecDepth 200000 in
theorem b9Classes_card : b9Classes.card = 830 := by
  unfold b9Classes okRes9; decide +kernel

lemma okRes9_of {v u : ℕ} (hv : v < 6587) (h3 : ¬ 3 ∣ v) (hu : v % 8192 = u) : okRes9 u = true := by
  unfold okRes9
  have : v = u ∨ v = u + 8192 := by omega
  rcases this with h | h
  · subst h; simp; omega
  · subst h; simp; omega

theorem label9_missing :
    ∃ t : ℕ, t < 4096 ∧ ∀ r r' : ℤ, 0 ≤ r → r < 2 ^ 1033 → 0 ≤ r' → r' < 2 ^ 1033 →
      odd (itin 1033 r) % 1024 = 8 → odd (itin 1033 r') = odd (itin 1033 r) →
      Tn 1033 r % 8192 = t → Tn 1033 r' % 8192 = t + 4096 → False := by
  classical
  let B : Finset ℕ := (S1 1033).image (fun s => (Tn 1033 s % 4096).toNat)
  have hB : B.card ≤ 1033 := le_trans Finset.card_image_le (S1_card 1033)
  have hU : (b9Classes ∪ B).card < (Finset.range 4096).card := by
    have := Finset.card_union_le b9Classes B
    rw [b9Classes_card] at this
    simp only [Finset.card_range]; omega
  obtain ⟨t, ht, htU⟩ : ∃ t ∈ Finset.range 4096, t ∉ b9Classes ∪ B := by
    by_contra h
    push Not at h
    exact absurd (Finset.card_le_card (fun t ht => h t ht)) (by omega)
  refine ⟨t, Finset.mem_range.mp ht, ?_⟩
  intro r r' h0 h1 h0' h1' hm hb e e'
  have htlt := Finset.mem_range.mp ht
  have hle : odd (itin 1033 r) ≤ 1033 := by simpa [itin_length] using odd_le' (itin 1033 r)
  have hcase : odd (itin 1033 r) = 8 ∨ odd (itin 1033 r) = 1032 := by omega
  rcases hcase with h8 | h1032
  · apply htU
    apply Finset.mem_union_left
    unfold b9Classes
    rw [Finset.mem_filter, Bool.and_eq_true]
    obtain ⟨v, hv, hv1, hv2⟩ := tn_b8 h1 h0 h8
    obtain ⟨w, hw, hw1, hw2⟩ := tn_b8 h1' h0' (by rw [hb]; exact h8)
    refine ⟨Finset.mem_range.mpr htlt, okRes9_of hv1 hv2 ?_, okRes9_of hw1 hw2 ?_⟩
    · rw [hv] at e; omega
    · rw [hw] at e'; omega
  · apply htU
    apply Finset.mem_union_right
    have hr : r ∈ S1 1033 := by
      simp only [S1, Finset.mem_filter, Finset.mem_Ico]; exact ⟨⟨h0, h1⟩, by omega⟩
    simp only [B, Finset.mem_image]
    refine ⟨r, hr, ?_⟩
    have := Tn_nonneg 1033 r h0
    clear h1 h1' hr
    omega

lemma pow3_order13 : ∀ d < 1034, 0 < d → 3 ^ d % 8192 ≠ 1 := by decide +kernel

lemma pow3_lt13 {b d : ℕ} (hd : 0 < d) (hd2 : d < 1034) (h : 3 ^ b % 8192 = 3 ^ (b + d) % 8192) : False := by
  have hc : Nat.gcd 8192 (3 ^ b) = 1 := Nat.Coprime.pow_right b (by norm_num)
  have h1 : 3 ^ b * 1 ≡ 3 ^ b * 3 ^ d [MOD 8192] := by
    rw [← pow_add]; simpa [Nat.ModEq] using h
  have h2 := Nat.ModEq.cancel_left_of_coprime hc h1
  exact pow3_order13 d hd2 hd (by simpa [Nat.ModEq] using h2.symm)

lemma pow3_inj13 : ∀ b < 1034, ∀ b' < 1034, 3 ^ b % 8192 = 3 ^ b' % 8192 → b = b' := by
  intro b hb b' hb' h
  by_contra ne
  rcases lt_or_gt_of_ne ne with h1 | h1
  · obtain ⟨d, rfl⟩ : ∃ d, b' = b + d := ⟨b' - b, by omega⟩
    exact pow3_lt13 (b := b) (d := d) (by omega) (by omega) h
  · obtain ⟨d, rfl⟩ : ∃ d, b = b' + d := ⟨b - b', by omega⟩
    exact pow3_lt13 (b := b') (d := d) (by omega) (by omega) h.symm

lemma pow3_lab13 : ∀ b < 1034, 3 ^ b % 4096 = 3 ^ 8 % 4096 → b % 1024 = 8 := by decide +kernel

theorem not_pfull_13_1033 :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 12)),
      ((3 : ZMod (2 ^ 12)) ^ b, t) ∈ PpN (2 ^ (12 + 1)) (2 ^ 12) (pow_dvd_pow 2 (Nat.le_succ 12)) (keysAt 1033 (12 + 1))) := by
  classical
  intro hfull
  obtain ⟨t, ht, hmiss⟩ := label9_missing
  have hmem := hfull 8 (t : ZMod (2 ^ 12))
  simp only [PpN, Finset.mem_image, Finset.mem_filter, keysAt, Finset.mem_Ico, Prod.exists, Prod.mk.injEq] at hmem
  obtain ⟨x1, x2, ⟨⟨r, ⟨hr0, hr1⟩, hrk⟩, ⟨r', ⟨hr0', hr1'⟩, hrk'⟩⟩, hc1, hc2⟩ := hmem
  simp only [keyN, Prod.mk.injEq] at hrk hrk'
  obtain ⟨hk1, hk2⟩ := hrk
  obtain ⟨hk1', hk2'⟩ := hrk'
  subst hk2
  subst hk1
  have hle : ∀ x : ℤ, odd (itin 1033 x) < 1034 := fun x => by
    have := OneZero.odd_le' (itin 1033 x); rw [itin_length] at this; omega
  have hodd : odd (itin 1033 r') = odd (itin 1033 r) := by
    have h2 : ((3 ^ odd (itin 1033 r') : ℕ) : ZMod (2 ^ (12 + 1))) = ((3 ^ odd (itin 1033 r) : ℕ) : ZMod (2 ^ (12 + 1))) := by
      push_cast; exact hk1'
    rw [ZMod.natCast_eq_natCast_iff'] at h2
    norm_num at h2
    exact pow3_inj13 _ (hle r') _ (hle r) h2
  have hlab : odd (itin 1033 r) % 1024 = 8 := by
    have h1 : (3 : ZMod (2 ^ 12)) ^ odd (itin 1033 r) = 3 ^ 8 := by
      have h3 : (ZMod.castHom (pow_dvd_pow 2 (Nat.le_succ 12)) (ZMod (2 ^ 12))) (3 : ZMod (2 ^ (12 + 1))) = 3 := map_ofNat _ 3
      rw [map_pow, h3] at hc1
      exact hc1
    have h2 : ((3 ^ odd (itin 1033 r) : ℕ) : ZMod (2 ^ 12)) = ((3 ^ 8 : ℕ) : ZMod (2 ^ 12)) := by
      push_cast; exact h1
    rw [ZMod.natCast_eq_natCast_iff'] at h2
    norm_num at h2
    exact pow3_lab13 _ (hle r) h2
  have e1 : Tn 1033 r % 4096 = (t : ℤ) := by
    have h : ((Tn 1033 r : ℤ) : ZMod (2 ^ 12)) = (((t : ℕ) : ℤ) : ZMod (2 ^ 12)) := by
      have := hc2
      simpa [map_intCast] using this
    have := (ZMod.intCast_eq_intCast_iff _ _ _).1 h
    unfold Int.ModEq at this
    norm_num at this
    omega
  have e2 : Tn 1033 r' % 8192 = (Tn 1033 r + 4096) % 8192 := by
    have h : ((Tn 1033 r' : ℤ) : ZMod (2 ^ (12 + 1))) = ((Tn 1033 r + 4096 : ℤ) : ZMod (2 ^ (12 + 1))) := by
      push_cast; simpa using hk2'
    have := (ZMod.intCast_eq_intCast_iff _ _ _).1 h
    unfold Int.ModEq at this
    norm_num at this
    omega
  have hcase : (Tn 1033 r % 8192 = t ∧ Tn 1033 r' % 8192 = t + 4096) ∨
      (Tn 1033 r' % 8192 = t ∧ Tn 1033 r % 8192 = t + 4096) := by
    clear hr1 hr1' hmiss hfull
    omega
  rcases hcase with ⟨a, b⟩ | ⟨a, b⟩
  · exact hmiss r r' hr0 hr1 hr0' hr1' hlab hodd a b
  · exact hmiss r' r hr0' hr1' hr0 hr1 (by rw [hodd]; exact hlab) hodd.symm a b

theorem not_pfull_13_le {k : ℕ} (hk : k ≤ 1033) :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 12)),
      ((3 : ZMod (2 ^ 12)) ^ b, t) ∈ PpN (2 ^ (12 + 1)) (2 ^ 12) (pow_dvd_pow 2 (Nat.le_succ 12)) (keysAt k (12 + 1))) := by
  intro hfull
  apply not_pfull_13_1033
  intro b t
  exact PpN_mono _ (keysAt_mono_le hk (12 + 1)) (hfull b t)

end CutFolded
#print axioms CutFolded.not_pfull_13_le
