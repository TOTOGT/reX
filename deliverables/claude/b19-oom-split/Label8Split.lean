import Mathlib
import Label7Persist
import NonFullGenericBase
import NonFullGeneric16

/-!
# K(12) >= 522 for the P' route (Lean): m = 12, label 8, k = 521

Odd counts `b = 8 (mod 512)` with `b <= 521` are 8 and 520.  b = 8: endpoint `< 6587`, not divisible by 3, so at most
`b8Classes.card` pair classes; b = 520 = k-1: at most 521 itineraries (CountBound.S1_card).  1513 + 521 = 2034 < 2048.
Then the same linking/persistence steps as for m = 11.
-/

namespace CutFolded
open ShortcutSelection CountBound OneZero RecRank

theorem tn_b8 {k : ℕ} {r : ℤ} (h1 : r < 2 ^ k) (hr0 : 0 ≤ r) (hb : odd (itin k r) = 8) :
    ∃ v : ℕ, Tn k r = (v : ℤ) ∧ v < 6587 ∧ ¬ 3 ∣ v := by
  have hlt : Tn k r < 6587 := Tn_lt_of_count h1 hr0 hb (by norm_num)
  have hnn : 0 ≤ Tn k r := Tn_nonneg k r hr0
  have h3 : ¬ (3 : ℤ) ∣ Tn k r := Tn_not_dvd_three k r (by omega)
  refine ⟨(Tn k r).toNat, by omega, by omega, ?_⟩
  intro h
  apply h3
  have : ((3 : ℕ) : ℤ) ∣ (((Tn k r).toNat : ℕ) : ℤ) := Int.natCast_dvd_natCast.mpr h
  rwa [show (((Tn k r).toNat : ℕ) : ℤ) = Tn k r by omega] at this

def okRes8 (u : ℕ) : Bool := (u % 3 != 0) || (u + 4096 < 6587 && (u + 4096) % 3 != 0)

def b8Classes : Finset ℕ := (Finset.range 2048).filter (fun t => okRes8 t && okRes8 (t + 2048))

theorem b8Classes_card : b8Classes.card = 1513 := by
  unfold b8Classes okRes8; decide +kernel

lemma okRes8_of {v u : ℕ} (hv : v < 6587) (h3 : ¬ 3 ∣ v) (hu : v % 4096 = u) : okRes8 u = true := by
  unfold okRes8
  have : v = u ∨ v = u + 4096 := by omega
  rcases this with h | h
  · subst h; simp; omega
  · subst h; simp; right; omega

theorem label8_missing :
    ∃ t : ℕ, t < 2048 ∧ ∀ r r' : ℤ, 0 ≤ r → r < 2 ^ 521 → 0 ≤ r' → r' < 2 ^ 521 →
      odd (itin 521 r) % 512 = 8 → odd (itin 521 r') = odd (itin 521 r) →
      Tn 521 r % 4096 = t → Tn 521 r' % 4096 = t + 2048 → False := by
  classical
  let B : Finset ℕ := (S1 521).image (fun s => (Tn 521 s % 2048).toNat)
  have hB : B.card ≤ 521 := le_trans Finset.card_image_le (S1_card 521)
  have hU : (b8Classes ∪ B).card < (Finset.range 2048).card := by
    have := Finset.card_union_le b8Classes B
    rw [b8Classes_card] at this
    simp only [Finset.card_range]; omega
  obtain ⟨t, ht, htU⟩ : ∃ t ∈ Finset.range 2048, t ∉ b8Classes ∪ B := by
    by_contra h
    push Not at h
    exact absurd (Finset.card_le_card (fun t ht => h t ht)) (by omega)
  refine ⟨t, Finset.mem_range.mp ht, ?_⟩
  intro r r' h0 h1 h0' h1' hm hb e e'
  have htlt := Finset.mem_range.mp ht
  have hle : odd (itin 521 r) ≤ 521 := by simpa [itin_length] using odd_le' (itin 521 r)
  have hcase : odd (itin 521 r) = 8 ∨ odd (itin 521 r) = 520 := by omega
  rcases hcase with h8 | h520
  · apply htU
    apply Finset.mem_union_left
    unfold b8Classes
    rw [Finset.mem_filter, Bool.and_eq_true]
    obtain ⟨v, hv, hv1, hv2⟩ := tn_b8 h1 h0 h8
    obtain ⟨w, hw, hw1, hw2⟩ := tn_b8 h1' h0' (by rw [hb]; exact h8)
    refine ⟨Finset.mem_range.mpr htlt, okRes8_of hv1 hv2 ?_, okRes8_of hw1 hw2 ?_⟩
    · rw [hv] at e; omega
    · rw [hw] at e'; omega
  · apply htU
    apply Finset.mem_union_right
    have hr : r ∈ S1 521 := by
      simp only [S1, Finset.mem_filter, Finset.mem_Ico]; exact ⟨⟨h0, h1⟩, by omega⟩
    simp only [B, Finset.mem_image]
    refine ⟨r, hr, ?_⟩
    have := Tn_nonneg 521 r h0
    omega

-- Memory-limited split: the quadratic nested `decide +kernel` of the original is replaced by
-- `pow3_inj_of_ord` (NonFullGenericBase) with a linear Bool loop `ordOK` (NonFullGeneric16), and a Bool loop for the label.
lemma pow3_inj12 : ∀ b < 522, ∀ b' < 522, 3 ^ b % 4096 = 3 ^ b' % 4096 → b = b' :=
  pow3_inj_of_ord 11 521 (ordOK_spec 11 521 (by decide +kernel))

def labOK12 : Bool := (List.range 522).all fun b => 3 ^ b % 2048 != 3 ^ 8 % 2048 || b % 512 == 8
lemma pow3_lab12 : ∀ b < 522, 3 ^ b % 2048 = 3 ^ 8 % 2048 → b % 512 = 8 := by
  have h : labOK12 = true := by decide +kernel
  intro b hb he
  simp only [labOK12, List.all_eq_true, List.mem_range, Bool.or_eq_true, bne_iff_ne, ne_eq, beq_iff_eq] at h
  rcases h b hb with h | h
  · exact absurd he h
  · exact h

theorem not_pfull_12_521 :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 11)),
      ((3 : ZMod (2 ^ 11)) ^ b, t) ∈ PpN (2 ^ (11 + 1)) (2 ^ 11) (pow_dvd_pow 2 (Nat.le_succ 11)) (keysAt 521 (11 + 1))) := by
  classical
  intro hfull
  obtain ⟨t, ht, hmiss⟩ := label8_missing
  have hmem := hfull 8 (t : ZMod (2 ^ 11))
  simp only [PpN, Finset.mem_image, Finset.mem_filter, keysAt, Finset.mem_Ico, Prod.exists, Prod.mk.injEq] at hmem
  obtain ⟨x1, x2, ⟨⟨r, ⟨hr0, hr1⟩, hrk⟩, ⟨r', ⟨hr0', hr1'⟩, hrk'⟩⟩, hc1, hc2⟩ := hmem
  simp only [keyN, Prod.mk.injEq] at hrk hrk'
  obtain ⟨hk1, hk2⟩ := hrk
  obtain ⟨hk1', hk2'⟩ := hrk'
  subst hk2
  subst hk1
  have hle : ∀ x : ℤ, odd (itin 521 x) < 522 := fun x => by
    have := OneZero.odd_le' (itin 521 x); rw [itin_length] at this; omega
  have hodd : odd (itin 521 r') = odd (itin 521 r) := by
    have h2 : ((3 ^ odd (itin 521 r') : ℕ) : ZMod (2 ^ (11 + 1))) = ((3 ^ odd (itin 521 r) : ℕ) : ZMod (2 ^ (11 + 1))) := by
      push_cast; exact hk1'
    rw [ZMod.natCast_eq_natCast_iff'] at h2
    norm_num at h2
    exact pow3_inj12 _ (hle r') _ (hle r) h2
  have hlab : odd (itin 521 r) % 512 = 8 := by
    have h1 : (3 : ZMod (2 ^ 11)) ^ odd (itin 521 r) = 3 ^ 8 := by
      have h3 : (ZMod.castHom (pow_dvd_pow 2 (Nat.le_succ 11)) (ZMod (2 ^ 11))) (3 : ZMod (2 ^ (11 + 1))) = 3 := map_ofNat _ 3
      rw [map_pow, h3] at hc1
      exact hc1
    have h2 : ((3 ^ odd (itin 521 r) : ℕ) : ZMod (2 ^ 11)) = ((3 ^ 8 : ℕ) : ZMod (2 ^ 11)) := by
      push_cast; exact h1
    rw [ZMod.natCast_eq_natCast_iff'] at h2
    norm_num at h2
    exact pow3_lab12 _ (hle r) h2
  have e1 : Tn 521 r % 2048 = (t : ℤ) := by
    have h : ((Tn 521 r : ℤ) : ZMod (2 ^ 11)) = (((t : ℕ) : ℤ) : ZMod (2 ^ 11)) := by
      have := hc2
      simpa [map_intCast] using this
    have := (ZMod.intCast_eq_intCast_iff _ _ _).1 h
    unfold Int.ModEq at this
    norm_num at this
    omega
  have e2 : Tn 521 r' % 4096 = (Tn 521 r + 2048) % 4096 := by
    have h : ((Tn 521 r' : ℤ) : ZMod (2 ^ (11 + 1))) = ((Tn 521 r + 2048 : ℤ) : ZMod (2 ^ (11 + 1))) := by
      push_cast; simpa using hk2'
    have := (ZMod.intCast_eq_intCast_iff _ _ _).1 h
    unfold Int.ModEq at this
    norm_num at this
    omega
  have hcase : (Tn 521 r % 4096 = t ∧ Tn 521 r' % 4096 = t + 2048) ∨
      (Tn 521 r' % 4096 = t ∧ Tn 521 r % 4096 = t + 2048) := by omega
  rcases hcase with ⟨a, b⟩ | ⟨a, b⟩
  · exact hmiss r r' hr0 hr1 hr0' hr1' hlab hodd a b
  · exact hmiss r' r hr0' hr1' hr0 hr1 (by rw [hodd]; exact hlab) hodd.symm a b

theorem not_pfull_12_le {k : ℕ} (hk : k ≤ 521) :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 11)),
      ((3 : ZMod (2 ^ 11)) ^ b, t) ∈ PpN (2 ^ (11 + 1)) (2 ^ 11) (pow_dvd_pow 2 (Nat.le_succ 11)) (keysAt k (11 + 1))) := by
  intro hfull
  apply not_pfull_12_521
  intro b t
  exact PpN_mono _ (keysAt_mono_le hk (11 + 1)) (hfull b t)

end CutFolded
#print axioms CutFolded.not_pfull_12_le
