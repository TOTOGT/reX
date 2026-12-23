import Mathlib
import ShortcutSelection
import AllOddSuffix
import TnUpperBound
import OrderThree
import Mod3Lemma

/-!
Lower bound d + c ≤ k*(m): at level k = d + b with b = c - 1 (d = 2^(m-2), 3^b < 2^(m+1),
1 ≤ b < d) the key (odd count ≡ b mod d, endpoint ≡ w mod 2^m), w = 3⌊(2^m - 1)/3⌋, is not attained.
-/
namespace LowerBound
open ShortcutSelection

lemma Tn_nonneg (k : ℕ) : ∀ r : ℤ, 0 ≤ r → 0 ≤ Tn k r := by
  induction k with
  | zero => intro r h; simpa [Tn] using h
  | succ k ih =>
    intro r h
    have : 0 ≤ T r := by unfold T; split_ifs <;> omega
    exact ih _ this

lemma three_pow_mod8 (b : ℕ) : (3 : ℤ) ^ b % 8 = 1 ∨ (3 : ℤ) ^ b % 8 = 3 := by
  induction b with
  | zero => simp
  | succ b ih => rw [pow_succ]; omega

lemma two_pow_mod3 (m : ℕ) : (2 : ℤ) ^ m % 3 = 1 ∨ (2 : ℤ) ^ m % 3 = 2 := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ]; omega

lemma two_pow_mod8 (m : ℕ) (hm : 3 ≤ m) : (2 : ℤ) ^ m % 8 = 0 := by
  obtain ⟨j, rfl⟩ : ∃ j, m = j + 3 := ⟨m - 3, by omega⟩
  rw [pow_add]; norm_num

/-- The missing residue class: x in V_b is never ≡ w (mod M). -/
lemma key (m b : ℕ) (hm : 3 ≤ m) (hb3 : (3 : ℤ) ^ b < 2 * 2 ^ m) (x : ℤ) (hx1 : 1 ≤ x)
    (hx2 : x < 3 ^ b) (hx3 : x % 3 ≠ 0) (hd : (2 : ℤ) ^ m ∣ x - 3 * (((2 : ℤ) ^ m - 1) / 3)) :
    False := by
  have h8 := two_pow_mod8 m hm
  have h3 := two_pow_mod3 m
  have h38 := three_pow_mod8 b
  have hMpos : (8 : ℤ) ≤ 2 ^ m := by
    have : (2:ℤ) ^ 3 ≤ 2 ^ m := pow_le_pow_right₀ (by norm_num) hm
    simpa using this
  generalize (2 : ℤ) ^ m = M at *
  generalize (3 : ℤ) ^ b = P at *
  obtain ⟨c, hc⟩ := hd
  have hw1 : 3 * ((M - 1) / 3) ≤ M - 1 := by omega
  have hw2 : 3 * ((M - 1) / 3) + M ≥ P := by omega
  have hc0 : c = 0 := by
    rcases lt_trichotomy c 0 with h | h | h
    · nlinarith
    · exact h
    · nlinarith
  subst hc0
  omega

lemma odd_le : ∀ l : List Bool, odd l ≤ l.length
  | [] => by simp [odd]
  | c :: l => by
    have := odd_le l
    simp only [odd, List.length_cons]; split_ifs <;> omega

lemma all_true : ∀ l : List Bool, odd l = l.length → ∀ x ∈ l, x = true
  | [], _, x, hx => by simp at hx
  | c :: l, h, x, hx => by
    have hl := odd_le l
    simp only [odd, List.length_cons] at h
    have hc : c = true := by
      cases c
      · simp at h; omega
      · rfl
    subst hc
    simp only [if_true] at h
    have h' : odd l = l.length := by omega
    rcases List.mem_cons.1 hx with rfl | hx
    · rfl
    · exact all_true l h' x hx

lemma itin_allodd_eq (k : ℕ) : itin k (2 ^ k * 1 - 1) = List.replicate k true := by
  rw [List.eq_replicate_iff]
  refine ⟨itin_length _ _, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := List.mem_iff_getElem?.1 hx
  obtain ⟨hlt, _⟩ := List.getElem?_eq_some_iff.1 hi
  have hik : i < k := by rw [itin_length] at hlt; exact hlt
  rw [itin_getElem? k _ i hik] at hi
  have := AllOddSuffix.par_allodd k 1 i hik
  simp only [Option.some.injEq] at hi
  rw [← hi]; exact this

lemma s_eq (k : ℕ) (s : ℤ) (s0 : 0 ≤ s) (s1 : s < 2 ^ k) (h : odd (itin k s) = k) :
    s = 2 ^ k * 1 - 1 := by
  have h1 : itin k s = List.replicate k true := by
    rw [List.eq_replicate_iff]
    refine ⟨itin_length _ _, all_true _ (by rw [itin_length]; exact h)⟩
  have h2 : itin k s = itin k (2 ^ k * 1 - 1) := by rw [h1, itin_allodd_eq]
  have h3 := (itin_eq_iff_dvd k s _).1 h2
  have e : (2 ^ k * 1 - 1 : ℤ) % 2 ^ k = s % 2 ^ k := (Int.modEq_iff_dvd).2 (by simpa using h3)
  have hp : (0 : ℤ) < 2 ^ k := by positivity
  rw [Int.emod_eq_of_lt s0 s1, Int.emod_eq_of_lt (by omega) (by omega)] at e
  omega

lemma three_pow_d_dvd (m : ℕ) (hm : 3 ≤ m) : (2 : ℤ) ^ m ∣ 3 ^ (2 ^ (m - 2)) - 1 := by
  have h1 := pow_orderOf_eq_one (3 : ZMod (2 ^ m))
  rw [OrderThree.orderOf_three m hm] at h1
  have h2 : (((3 : ℤ) ^ (2 ^ (m - 2)) : ℤ) : ZMod (2 ^ m)) = ((1 : ℤ) : ZMod (2 ^ m)) := by
    push_cast; exact h1
  have h3 := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).1 h2
  have h4 : (((2 ^ m : ℕ)) : ℤ) = 2 ^ m := by push_cast; rfl
  rw [h4] at h3
  have := dvd_neg.2 h3
  simpa using this

theorem lower (m b : ℕ) (hm : 3 ≤ m) (hb1 : 1 ≤ b) (hbd : b < 2 ^ (m - 2))
    (hb3 : (3 : ℤ) ^ b < 2 * 2 ^ m) :
    ∃ w : ℤ, ∀ s : ℤ, 0 ≤ s → s < 2 ^ (2 ^ (m - 2) + b) →
      odd (itin (2 ^ (m - 2) + b) s) % 2 ^ (m - 2) = b →
      ¬ ((2 : ℤ) ^ m ∣ Tn (2 ^ (m - 2) + b) s - w) := by
  refine ⟨3 * (((2 : ℤ) ^ m - 1) / 3), ?_⟩
  intro s s0 s1 hodd hdvd
  set d := 2 ^ (m - 2) with hd
  have hdpos : 0 < d := by positivity
  set k := d + b with hk
  have hle : odd (itin k s) ≤ k := by simpa [itin_length] using odd_le (itin k s)
  have hq : odd (itin k s) / d < 2 := by
    rw [Nat.div_lt_iff_lt_mul hdpos]; omega
  have hmd := Nat.mod_add_div (odd (itin k s)) d
  have hcase : odd (itin k s) = b ∨ odd (itin k s) = k := by
    interval_cases hq' : (odd (itin k s) / d)
    · left; omega
    · right; omega
  rcases hcase with h | h
  · have hn : 1 ≤ odd (itin k s) := by omega
    have h3 := Tn_not_dvd_three k s hn
    have hup := TnUpperBound.Tn_le k s s0 s1
    have hnn := Tn_nonneg k s s0
    rw [h] at hup
    refine key m b hm hb3 (Tn k s) ?_ (by omega) (by omega) hdvd
    by_contra hc
    have : Tn k s = 0 := by omega
    exact h3 (by rw [this]; exact dvd_zero _)
  · have hs := s_eq k s s0 s1 h
    have hT : Tn k s = 3 ^ k * 1 - 1 := by rw [hs]; exact AllOddSuffix.Tn_allodd k 1
    have hM := three_pow_d_dvd m hm
    have hx : (2 : ℤ) ^ m ∣ ((3 : ℤ) ^ b - 1) - 3 * (((2 : ℤ) ^ m - 1) / 3) := by
      have e1 : ((3 : ℤ) ^ k * 1 - 1 - 3 * (((2 : ℤ) ^ m - 1) / 3)) -
          (3 ^ b * (3 ^ d - 1)) = (3 ^ b - 1) - 3 * (((2 : ℤ) ^ m - 1) / 3) := by
        rw [hk, pow_add]; ring
      rw [← e1]
      rw [hT] at hdvd
      exact dvd_sub hdvd (dvd_mul_of_dvd_right hM _)
    have h3b : (3 : ℤ) ^ b % 3 = 0 := by
      obtain ⟨j, rfl⟩ : ∃ j, b = j + 1 := ⟨b - 1, by omega⟩
      rw [pow_succ]; omega
    have h3b' : (3 : ℤ) ≤ 3 ^ b := by
      calc (3 : ℤ) = 3 ^ 1 := by norm_num
        _ ≤ 3 ^ b := pow_le_pow_right₀ (by norm_num) hb1
    exact key m b hm hb3 (3 ^ b - 1) (by omega) (by omega) (by omega) hx

end LowerBound
