import Mathlib
import ShortcutSelection
import OneZero
import Threshold
import TnUpperBound
import Mod3Lemma
import LowerBound

/-!
Counting lower bound k*(m) ≥ d + c + 1 (ChatGPT's density argument, formal core).
If the number of residues w mod 2^m missed by V_b = {1 ≤ x < 3^b, 3 ∤ x} exceeds d + b + 1, then
`Full (d+b+1) m` fails: all keys with odd count ≡ b (mod d) at level k = d+b+1 come from V_b or from
the k words with exactly one zero, and the latter give at most k endpoints.
-/
namespace CountBound
open ShortcutSelection OneZero
open Classical

noncomputable def Missing (m b : ℕ) : Finset ℤ :=
  (Finset.Ico (0 : ℤ) (2 ^ m)).filter (fun w =>
    ∀ x : ℤ, 1 ≤ x → x < 3 ^ b → x % 3 ≠ 0 → ¬ ((2 : ℤ) ^ m ∣ x - w))

noncomputable def S1 (k : ℕ) : Finset ℤ :=
  (Finset.Ico (0 : ℤ) (2 ^ k)).filter (fun s => odd (itin k s) + 1 = k)

lemma false_mem : ∀ l : List Bool, odd l < l.length → false ∈ l
  | [], h => by simp [odd] at h
  | c :: t, h => by
    cases c
    · simp
    · simp only [odd, List.length_cons] at h
      have := false_mem t (by simp at h; omega)
      simp [this]

lemma S1_card (k : ℕ) : (S1 k).card ≤ k := by
  have h : (S1 k).card ≤ (Finset.range k).card := by
    apply Finset.card_le_card_of_injOn (fun s => (itin k s).idxOf false)
    · intro s hs
      simp only [S1, Finset.mem_filter, Finset.coe_filter, Set.mem_setOf_eq] at hs
      have hmem := false_mem (itin k s) (by rw [itin_length]; omega)
      have := List.idxOf_lt_length_iff.2 hmem
      rw [itin_length] at this
      simpa using this
    · intro s hs s' hs' he
      simp only [S1, Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_Ico] at hs hs'
      have hl := one_false (itin k s) (itin k s') (by rw [itin_length, itin_length])
        (by rw [itin_length]; exact hs.2) (by rw [itin_length]; exact hs'.2) he
      have h3 := (itin_eq_iff_dvd k s s').1 hl
      have e : s' % 2 ^ k = s % 2 ^ k := (Int.modEq_iff_dvd).2 (by simpa using h3)
      rw [Int.emod_eq_of_lt hs.1.1 hs.1.2, Int.emod_eq_of_lt hs'.1.1 hs'.1.2] at e
      exact e.symm
  simpa using h

theorem count_lower (m b : ℕ) (hm : 3 ≤ m) (hb1 : 1 ≤ b) (hbd : b < 2 ^ (m - 2))
    (hcount : 2 ^ (m - 2) + b + 1 < (Missing m b).card) :
    ¬ Threshold.Full (2 ^ (m - 2) + b + 1) m := by
  intro hF
  set d := 2 ^ (m - 2) with hd
  have hd2 : 2 ≤ d := by
    have : 2 ^ 1 ≤ 2 ^ (m - 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
    simpa using this
  set k := d + b + 1 with hk
  have H : ∀ w ∈ Missing m b, ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ k ∧ odd (itin k s) % d = b ∧
      ((2 : ℤ) ^ m ∣ Tn k s - w) := fun w _ => hF b w hbd
  choose! s hs using H
  have hmap : ∀ w ∈ Missing m b, s w ∈ S1 k := by
    intro w hw
    obtain ⟨s0, s1, so, st⟩ := hs w hw
    have hwM := hw
    simp only [Missing, Finset.mem_filter] at hwM
    have hle : odd (itin k (s w)) ≤ k := by simpa [itin_length] using odd_le' (itin k (s w))
    have hq : odd (itin k (s w)) / d < 3 := by
      rw [Nat.div_lt_iff_lt_mul (by omega)]; omega
    have hmd := Nat.mod_add_div (odd (itin k (s w))) d
    have hcase : odd (itin k (s w)) = b ∨ odd (itin k (s w)) + 1 = k := by
      interval_cases hq' : (odd (itin k (s w)) / d)
      · left; omega
      · right; omega
      · exfalso; omega
    simp only [S1, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨s0, s1⟩, ?_⟩
    rcases hcase with h | h
    · exfalso
      have hn : 1 ≤ odd (itin k (s w)) := by omega
      have h3 := Tn_not_dvd_three k (s w) hn
      have hup := TnUpperBound.Tn_le k (s w) s0 s1
      have hnn := LowerBound.Tn_nonneg k (s w) s0
      rw [h] at hup
      have hpos : 1 ≤ Tn k (s w) := by
        by_contra hc
        have : Tn k (s w) = 0 := by omega
        exact h3 (by rw [this]; exact dvd_zero _)
      exact hwM.2 (Tn k (s w)) hpos (by omega) (by omega) st
    · exact h
  have hinj : Set.InjOn s (Missing m b : Set ℤ) := by
    intro w hw w' hw' he
    have hw1 := hs w hw
    have hw2 := hs w' hw'
    rw [he] at hw1
    have hdv : (2 : ℤ) ^ m ∣ w - w' := by
      have := dvd_sub hw2.2.2.2 hw1.2.2.2
      simpa using this
    have e : w' % 2 ^ m = w % 2 ^ m := (Int.modEq_iff_dvd).2 hdv
    simp only [Missing, Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_Ico] at hw hw'
    rw [Int.emod_eq_of_lt hw.1.1 hw.1.2, Int.emod_eq_of_lt hw'.1.1 hw'.1.2] at e
    exact e.symm
  have hcard := Finset.card_le_card_of_injOn s hmap hinj
  have := S1_card k
  omega

end CountBound
