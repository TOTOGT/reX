import Mathlib
import ShortcutSelection
import OneZero
import OneZeroEndpoint
import Threshold
import TnUpperBound
import Mod3Lemma
import LowerBound
import CountBound

/-!
Lower bound `¬ Full (d+b+1) m` by an explicit missing key, for levels where the counting argument fails
(complement levels, L ≤ d + c).  General theorem `not_full_of_key`: if w is missed by V_b = {1 ≤ x < 3^b, 3 ∤ x} mod 2^m
and no word with exactly one even step at depth k = d+b+1 ends ≡ w (mod 2^m), then `Full k m` fails.
The one-zero side is reduced (OneZeroEndpoint.endpoint_oz_mod) to `no_t`, a finite modular check per zero position, done by
`decide +kernel` with an explicit inverse u of 3^(k-1) modulo 2^(k+m).  Instances at the end.
-/
namespace ComplementLower
open ShortcutSelection OneZero OneZeroEndpoint CountBound
open Classical

/-- A word with exactly one `false` is `1^j 0 1^c`. -/
lemma word_oz : ∀ l : List Bool, odd l + 1 = l.length →
    l = oz (l.idxOf false) (l.length - 1 - l.idxOf false)
  | [], h => by simp [odd] at h
  | c :: t, h => by
    cases c
    · have ht : odd t = t.length := by simp [odd] at h; omega
      have hr := all_true' t ht
      have e : (false :: t).idxOf false = 0 := by simp
      rw [e, show (false :: t).length - 1 - 0 = t.length by simp]
      simp [oz, ← hr]
    · have ht : odd t + 1 = t.length := by simp [odd] at h; omega
      have ih := word_oz t ht
      have hlt : t.idxOf false < t.length := by
        have : false ∈ t := false_mem t (by omega)
        exact List.idxOf_lt_length_iff.2 this
      have e : (true :: t).idxOf false = t.idxOf false + 1 := by simp [List.idxOf_cons]
      rw [e]
      have e2 : (true :: t).length - 1 - (t.idxOf false + 1) = t.length - 1 - t.idxOf false := by
        simp only [List.length_cons]; omega
      rw [e2]
      conv_lhs => rw [ih]
      simp [oz, List.replicate_succ]

/-- Finite check: no `t ∈ [1, 2^K]` with `2^(K+m) ∣ 3^(K-1) t + C` when the residue `r = -uC mod 2^(K+m)` lies outside `[1,2^K]`. -/
lemma no_t (K m : ℕ) (hm : 1 ≤ m) (u C : ℤ) (hu : (2 : ℤ) ^ (K + m) ∣ u * 3 ^ (K - 1) - 1)
    (hr : ¬ (0 < (-(u * C)) % 2 ^ (K + m) ∧ (-(u * C)) % 2 ^ (K + m) ≤ 2 ^ K))
    (t : ℤ) (ht1 : 1 ≤ t) (ht2 : t ≤ 2 ^ K) : ¬ (2 : ℤ) ^ (K + m) ∣ 3 ^ (K - 1) * t + C := by
  intro hd
  have h1 : (2 : ℤ) ^ (K + m) ∣ u * (3 ^ (K - 1) * t + C) := dvd_mul_of_dvd_right hd u
  have h2 : (2 : ℤ) ^ (K + m) ∣ t + u * C := by
    have : t + u * C = u * (3 ^ (K - 1) * t + C) - (u * 3 ^ (K - 1) - 1) * t := by ring
    rw [this]; exact dvd_sub h1 (dvd_mul_of_dvd_left hu t)
  have hlt : t < 2 ^ (K + m) := by
    have : (2 : ℤ) ^ K < 2 ^ (K + m) := pow_lt_pow_right₀ (by norm_num) (by omega)
    omega
  have h3 : t % 2 ^ (K + m) = (-(u * C)) % 2 ^ (K + m) := by
    apply (Int.modEq_iff_dvd).2
    have : -(u * C) - t = -(t + u * C) := by ring
    rw [this]; exact (dvd_neg).2 h2
  rw [Int.emod_eq_of_lt (by omega) hlt] at h3
  exact hr ⟨by omega, by omega⟩

/-- Lower bound by an explicit missing key: `w` is missed by `V_b` and no one-zero word ends at `w` (mod 2^m). -/
theorem not_full_of_key (m b k : ℕ) (hm : 3 ≤ m) (hb1 : 1 ≤ b) (hbd : b < 2 ^ (m - 2))
    (hk : k = 2 ^ (m - 2) + b + 1) (w : ℤ) (hw : w ∈ Missing m b)
    (hone : ∀ j c : ℕ, j + c + 1 = k → ∀ t : ℤ, 1 ≤ t → t ≤ 2 ^ k →
      ¬ (2 : ℤ) ^ (k + m) ∣ 3 ^ (j + c) * t + 2 ^ j * 3 ^ c - 2 ^ k * (w + 1)) :
    ¬ Threshold.Full k m := by
  intro hF
  have hd2 : 2 ≤ 2 ^ (m - 2) := by
    have : 2 ^ 1 ≤ 2 ^ (m - 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
    simpa using this
  have hwM := hw
  simp only [Missing, Finset.mem_filter] at hwM
  obtain ⟨s, s0, s1, so, st⟩ := hF b w hbd
  clear hF
  generalize 2 ^ (m - 2) = d at hbd hk hd2 so
  have hle : odd (itin k s) ≤ k := by simpa [itin_length] using odd_le' (itin k s)
  have hq : odd (itin k s) / d < 3 := by
    rw [Nat.div_lt_iff_lt_mul (by omega)]; omega
  have hmd := Nat.mod_add_div (odd (itin k s)) d
  have hcase : odd (itin k s) = b ∨ odd (itin k s) + 1 = k := by
    interval_cases hq' : (odd (itin k s) / d)
    · left; omega
    · right; omega
    · exfalso; omega
  rcases hcase with h | h
  · have hn : 1 ≤ odd (itin k s) := by omega
    have h3 := Tn_not_dvd_three k s hn
    have hup := TnUpperBound.Tn_le k s s0 s1
    have hnn := LowerBound.Tn_nonneg k s s0
    rw [h] at hup
    have hpos : 1 ≤ Tn k s := by
      by_contra hc
      have : Tn k s = 0 := by omega
      exact h3 (by rw [this]; exact dvd_zero _)
    exact hwM.2 (Tn k s) hpos (by omega) (by omega) st
  · have hl := word_oz (itin k s) (by rw [itin_length]; exact h)
    rw [itin_length] at hl
    have hmem : false ∈ itin k s := false_mem _ (by rw [itin_length]; omega)
    have hj : (itin k s).idxOf false < k := by
      have := List.idxOf_lt_length_iff.2 hmem
      rwa [itin_length] at this
    set j := (itin k s).idxOf false with hjdef
    have hjc : j + (k - 1 - j) + 1 = k := by omega
    have hitin : itin (j + (k - 1 - j) + 1) s = oz j (k - 1 - j) := by rw [hjc]; exact hl
    have hdiv := endpoint_oz_mod j (k - 1 - j) m s w hitin (by rw [hjc]; exact st)
    rw [hjc] at hdiv
    apply hone j (k - 1 - j) hjc (s + 1) (by omega) (by omega)
    have : 3 ^ (j + (k - 1 - j)) * (s + 1) + 2 ^ j * 3 ^ (k - 1 - j) - 2 ^ k * (w + 1)
        = 3 ^ (j + (k - 1 - j)) * (s + 1) + 2 ^ j * 3 ^ (k - 1 - j) - 2 ^ k * (w + 1) := rfl
    exact hdiv

end ComplementLower
