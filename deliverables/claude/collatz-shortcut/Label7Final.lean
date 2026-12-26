import Mathlib
import Label7B7
import CountBound

/-!
# K(11) >= 265: P' label 7 is not full at k = 264, m = 11 (counting step, Lean)

Statement without ZMod: there is a class `t < 1024` such that no two starts `r, r' < 2^264` with the same odd count
`b ≡ 7 (mod 256)` have `Tn 264 r ≡ t` and `Tn 264 r' ≡ t + 1024` (mod 2048).
Real odd counts are 7 or 263 (k = 264).  b = 7: at most 394 classes (Label7B7).  b = 263: the 264 itineraries with one even
step (CountBound.S1_card) give at most 264 classes.  394 + 264 < 1024.
-/

namespace CutFolded
open ShortcutSelection CountBound OneZero

theorem label7_missing :
    ∃ t : ℕ, t < 1024 ∧ ∀ r r' : ℤ, 0 ≤ r → r < 2 ^ 264 → 0 ≤ r' → r' < 2 ^ 264 →
      odd (itin 264 r) % 256 = 7 → odd (itin 264 r') = odd (itin 264 r) →
      Tn 264 r % 2048 = t → Tn 264 r' % 2048 = t + 1024 → False := by
  classical
  let B : Finset ℕ := (S1 264).image (fun s => (Tn 264 s % 1024).toNat)
  have hB : B.card ≤ 264 := le_trans Finset.card_image_le (S1_card 264)
  have hU : (b7Classes ∪ B).card < (Finset.range 1024).card := by
    have := Finset.card_union_le b7Classes B
    rw [b7Classes_card] at this
    simp only [Finset.card_range]; omega
  obtain ⟨t, ht, htU⟩ : ∃ t ∈ Finset.range 1024, t ∉ b7Classes ∪ B := by
    by_contra h
    push Not at h
    exact absurd (Finset.card_le_card (fun t ht => h t ht)) (by omega)
  refine ⟨t, Finset.mem_range.mp ht, ?_⟩
  intro r r' h0 h1 h0' h1' hm hb e e'
  have htlt := Finset.mem_range.mp ht
  have hle : odd (itin 264 r) ≤ 264 := by simpa [itin_length] using odd_le' (itin 264 r)
  have hcase : odd (itin 264 r) = 7 ∨ odd (itin 264 r) = 263 := by omega
  rcases hcase with h7 | h263
  · apply htU
    apply Finset.mem_union_left
    exact pair_b7 h1 h0 h1' h0' h7 (by rw [hb]; exact h7) htlt e e'
  · apply htU
    apply Finset.mem_union_right
    have hr : r ∈ S1 264 := by
      simp only [S1, Finset.mem_filter, Finset.mem_Ico]; exact ⟨⟨h0, h1⟩, by omega⟩
    simp only [B, Finset.mem_image]
    refine ⟨r, hr, ?_⟩
    have := Tn_nonneg 264 r h0
    omega

end CutFolded
#print axioms CutFolded.label7_missing
