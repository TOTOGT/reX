import Mathlib
import ShortcutSelection
import TwoPrimRoot

/-!
U7 in Lean: every key occurs.  For every `m`, every `b` with `2^(m+1) ≤ 3^b` and every `t` there are
`k` and `r ∈ [0,2^k)` with exactly `b` odd steps among the first `k` and `T^k r ≡ t (mod 2^m)`.
Construction: itinerary `1^b 0^n`; the endpoint `e_n` satisfies `e_0 = 3^b - 1`,
`e_{n+1} = e_n/2` (e_n even) or `(e_n + 3^b)/2` (e_n odd), so `3^b ∣ 2^n e_n + 1`, `0 ≤ e_n < 3^b`;
since 2 is a primitive root mod `3^b`, every residue prime to 3 is some `e_n`.
-/
namespace U7Keys
open ShortcutSelection

lemma Tn_succ_right (k : ℕ) (x : ℤ) : Tn (k + 1) x = T (Tn k x) := by
  induction k generalizing x with
  | zero => simp [Tn]
  | succ k ih => rw [show Tn (k + 1 + 1) x = Tn (k + 1) (T x) from rfl, ih]; rfl

lemma odd_replicate_true (b : ℕ) : odd (List.replicate b true) = b := by
  induction b with
  | zero => simp [odd]
  | succ b ih => simp [List.replicate_succ, odd, ih]; omega

lemma odd_replicate_false (n : ℕ) : odd (List.replicate n false) = 0 := by
  induction n with
  | zero => simp [odd]
  | succ n ih => simp [List.replicate_succ, odd, ih]

lemma odd_append (u v : List Bool) : odd (u ++ v) = odd u + odd v := by
  induction u with
  | nil => simp [odd]
  | cons c u ih => simp [odd, ih]; omega

/-- The all-odd prefix. -/
lemma prefix_true : ∀ (j : ℕ) (c : ℤ), itin j (2 ^ j * c - 1) = List.replicate j true ∧
    Tn j (2 ^ j * c - 1) = 3 ^ j * c - 1
  | 0, c => by simp [itin, Tn]
  | j + 1, c => by
    have hx : (2 ^ (j + 1) * c - 1) % 2 = 1 := by
      have : (2 : ℤ) ^ (j + 1) * c = 2 * (2 ^ j * c) := by ring
      omega
    have hT : T (2 ^ (j + 1) * c - 1) = 2 ^ j * (3 * c) - 1 := by
      have h := T_odd hx
      have : (2 : ℤ) ^ (j + 1) * c = 2 * (2 ^ j * c) := by ring
      have h3 : (2 : ℤ) ^ j * (3 * c) = 3 * (2 ^ j * c) := by ring
      omega
    obtain ⟨h1, h2⟩ := prefix_true j (3 * c)
    refine ⟨?_, ?_⟩
    · rw [itin, hT, h1, List.replicate_succ]
      have : par (2 ^ (j + 1) * c - 1) = true := by unfold par; simp [hx]
      rw [this]
    · show Tn j (T (2 ^ (j + 1) * c - 1)) = _
      rw [hT, h2]; ring

lemma stepP (b : ℕ) (hb : 1 ≤ b) (n : ℕ) :
    ∃ r e : ℤ, 0 ≤ r ∧ r < 2 ^ (b + n) ∧
      itin (b + n) r = List.replicate b true ++ List.replicate n false ∧
      Tn (b + n) r = e ∧ 0 ≤ e ∧ e < 3 ^ b ∧ (3 : ℤ) ^ b ∣ 2 ^ n * e + 1 := by
  induction n with
  | zero =>
    simp only [Nat.add_zero]
    obtain ⟨h1, h2⟩ := prefix_true b 1
    refine ⟨2 ^ b * 1 - 1, 3 ^ b - 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · have : (1 : ℤ) ≤ 2 ^ b := one_le_pow₀ (by norm_num); omega
    · omega
    · simpa using h1
    · simpa using h2
    · have : (1 : ℤ) ≤ 3 ^ b := one_le_pow₀ (by norm_num); omega
    · omega
    · exact ⟨1, by ring⟩
  | succ n ih =>
    obtain ⟨r, e, hr0, hr1, hit, hT, he0, he1, hdv⟩ := ih
    have hodd : odd (itin (b + n) r) = b := by
      rw [hit, odd_append, odd_replicate_true, odd_replicate_false]; rfl
    have h3odd : (3 : ℤ) ^ b % 2 = 1 := three_pow_odd b
    have hpos : (0 : ℤ) < 2 ^ (b + n) := by positivity
    have hpow : (2 : ℤ) ^ (b + (n + 1)) = 2 * 2 ^ (b + n) := by ring
    by_cases he : e % 2 = 0
    · refine ⟨r, e / 2, hr0, by omega, ?_, ?_, by omega, by omega, ?_⟩
      · rw [show b + (n + 1) = b + n + 1 by ring, itin_succ, hit, hT]
        have : par e = false := by unfold par; simp [he]
        rw [this, List.replicate_succ']; simp
      · rw [show b + (n + 1) = b + n + 1 by ring, Tn_succ_right, hT]
        unfold T; rw [if_pos he]
      · obtain ⟨q, hq⟩ : ∃ q, e = 2 * q := ⟨e / 2, by omega⟩
        have hq2 : e / 2 = q := by omega
        have : (2 : ℤ) ^ (n + 1) * (e / 2) = 2 ^ n * e := by
          rw [hq2, pow_succ]; linear_combination (-(2 : ℤ) ^ n) * hq
        rw [this]; exact hdv
    · have he' : e % 2 = 1 := by omega
      have hTr : Tn (b + n) (r + 2 ^ (b + n)) = e + 3 ^ b := by
        rw [Tn_add_pow, hodd, hT]
      have hd : itin (b + n) (r + 2 ^ (b + n)) = itin (b + n) r := by
        rw [itin_eq_iff_dvd]; simp
      have hev : (e + 3 ^ b) % 2 = 0 := by omega
      refine ⟨r + 2 ^ (b + n), (e + 3 ^ b) / 2, by positivity, by omega, ?_, ?_, by omega, by omega, ?_⟩
      · rw [show b + (n + 1) = b + n + 1 by ring, itin_succ, hd, hit, hTr]
        have : par (e + 3 ^ b) = false := by unfold par; simp [hev]
        rw [this, List.replicate_succ']; simp
      · rw [show b + (n + 1) = b + n + 1 by ring, Tn_succ_right, hTr]
        unfold T; rw [if_pos hev]
      · obtain ⟨q, hq⟩ : ∃ q, e + 3 ^ b = 2 * q := ⟨(e + 3 ^ b) / 2, by omega⟩
        have hq2 : (e + 3 ^ b) / 2 = q := by omega
        have : (2 : ℤ) ^ (n + 1) * ((e + 3 ^ b) / 2) = 2 ^ n * e + 2 ^ n * 3 ^ b := by
          rw [hq2, pow_succ]; linear_combination (2 : ℤ) ^ n * hq.symm
        rw [this]
        have h2 : (3:ℤ)^b ∣ 2 ^ n * 3 ^ b := Dvd.intro_left _ rfl
        have := dvd_add hdv h2
        rw [show (2:ℤ) ^ n * e + 2 ^ n * 3 ^ b + 1 = 2 ^ n * e + 1 + 2 ^ n * 3 ^ b by ring]
        exact this

/-- **Every key occurs.** -/
theorem key_occurs (m b : ℕ) (hb : 2 ^ (m + 1) ≤ 3 ^ b) (t : ℤ) :
    ∃ k : ℕ, ∃ r : ℤ, 0 ≤ r ∧ r < 2 ^ k ∧ odd (itin k r) = b ∧ Tn k r ≡ t [ZMOD 2 ^ m] := by
  have hb1 : 1 ≤ b := by
    by_contra h
    have : b = 0 := by omega
    subst this
    have : 2 ≤ 2 ^ (m + 1) := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ (m + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    rw [pow_zero] at hb; omega
  obtain ⟨j, rfl⟩ : ∃ j, b = j + 1 := ⟨b - 1, by omega⟩
  have hbZ : (2 : ℤ) ^ (m + 1) ≤ 3 ^ (j + 1) := by exact_mod_cast hb
  have hm : (0 : ℤ) < 2 ^ m := by positivity
  have h2m : (2 : ℤ) ^ (m + 1) = 2 * 2 ^ m := by ring
  have h3m : ¬ (3 : ℤ) ∣ 2 ^ m := by
    intro h
    have := Int.prime_three.dvd_of_dvd_pow h
    omega
  -- target endpoint
  obtain ⟨es, hes0, hes1, hes3, hesm⟩ : ∃ es : ℤ, 0 ≤ es ∧ es < 2 ^ (m + 1) ∧ ¬ (3 : ℤ) ∣ es ∧
      es ≡ t [ZMOD 2 ^ m] := by
    by_cases h : (3 : ℤ) ∣ t % 2 ^ m
    · refine ⟨t % 2 ^ m + 2 ^ m, by have := Int.emod_nonneg t hm.ne'; omega,
        by have := Int.emod_lt_of_pos t hm; omega, ?_, ?_⟩
      · intro h'
        exact h3m (by have := dvd_sub h' h; simpa using this)
      · have h1 : t % 2 ^ m ≡ t [ZMOD 2 ^ m] := Int.mod_modEq t _
        have h2 : t % 2 ^ m + 2 ^ m ≡ t % 2 ^ m + 0 [ZMOD 2 ^ m] :=
          Int.ModEq.add_left _ (Int.modEq_zero_iff_dvd.2 dvd_rfl)
        exact (by simpa using h2 : t % 2 ^ m + 2 ^ m ≡ t % 2 ^ m [ZMOD 2 ^ m]).trans h1
    · exact ⟨t % 2 ^ m, Int.emod_nonneg t hm.ne', by have := Int.emod_lt_of_pos t hm; omega, h,
        Int.mod_modEq t _⟩
  obtain ⟨n, hn⟩ := TwoPrimRoot.exists_pow j es hes3
  obtain ⟨r, e, hr0, hr1, hit, hT, he0, he1, hdv⟩ := stepP (j + 1) (by omega) n
  have hcop : IsCoprime ((3 : ℤ) ^ (j + 1)) (2 ^ n) := by
    have : IsCoprime (3 : ℤ) 2 := by norm_num [Int.isCoprime_iff_gcd_eq_one]
    exact this.pow
  have hdiff : (3 : ℤ) ^ (j + 1) ∣ 2 ^ n * (e - es) := by
    have := dvd_sub hdv hn
    rw [show 2 ^ n * e + 1 - (2 ^ n * es + 1) = 2 ^ n * (e - es) by ring] at this
    exact this
  have hd2 : (3 : ℤ) ^ (j + 1) ∣ e - es := hcop.dvd_of_dvd_mul_left hdiff
  have : e - es = 0 := by
    apply Int.eq_zero_of_abs_lt_dvd hd2
    rw [abs_lt]; constructor <;> omega
  have hee : e = es := by omega
  refine ⟨j + 1 + n, r, hr0, hr1, ?_, ?_⟩
  · rw [hit, odd_append, odd_replicate_true, odd_replicate_false]
  · rw [hT, hee]; exact hesm

/-- Every `(b mod o, endpoint mod 2^m)` key occurs, for any modulus `o ≥ 1`. -/
theorem key_occurs_mod (m o b0 : ℕ) (ho : 1 ≤ o) (t : ℤ) :
    ∃ k : ℕ, ∃ r : ℤ, 0 ≤ r ∧ r < 2 ^ k ∧ odd (itin k r) ≡ b0 [MOD o] ∧ Tn k r ≡ t [ZMOD 2 ^ m] := by
  have hb : 2 ^ (m + 1) ≤ 3 ^ (b0 + o * (m + 1)) := by
    calc 2 ^ (m + 1) ≤ 3 ^ (m + 1) := Nat.pow_le_pow_left (by norm_num) _
      _ ≤ 3 ^ (b0 + o * (m + 1)) := Nat.pow_le_pow_right (by norm_num) (by nlinarith)
  obtain ⟨k, r, h0, h1, h2, h3⟩ := key_occurs m (b0 + o * (m + 1)) hb t
  refine ⟨k, r, h0, h1, ?_, h3⟩
  rw [h2]
  exact Nat.add_mul_mod_self_left b0 o (m + 1)

end U7Keys

#print axioms U7Keys.key_occurs
#print axioms U7Keys.key_occurs_mod
