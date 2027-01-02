import Mathlib

/-!
A16: the one-zero endpoint test of `ComplementLower.not_full_of_key` (hypothesis `hone`, with k = n) as a canonical-residue window test.
For m ≥ 1, Q = 2^(n+m), u an inverse of 3^(n-1) modulo Q, X := 2^n (w+1) u − 2^j 3^(n-1-j) u and T := X mod Q:
  (∃ t, 1 ≤ t ≤ 2^n ∧ Q ∣ 3^(n-1) t + 2^j 3^(n-1-j) − 2^n (w+1))  ↔  1 ≤ T ∧ T ≤ 2^n.
Purely modular statement (no claim about Full); `window_iff_dvd` is the congruence t ≡ X (mod Q) behind it.
-/
namespace A16Window

theorem window_iff_dvd (n m j : ℕ) (u w t : ℤ)
    (hu : (2 : ℤ) ^ (n + m) ∣ 3 ^ (n - 1) * u - 1) :
    (2 : ℤ) ^ (n + m) ∣ 3 ^ (n - 1) * t + 2 ^ j * 3 ^ (n - 1 - j) - 2 ^ n * (w + 1) ↔
      (2 : ℤ) ^ (n + m) ∣ t - (2 ^ n * (w + 1) * u - 2 ^ j * 3 ^ (n - 1 - j) * u) := by
  set Q : ℤ := 2 ^ (n + m)
  set A : ℤ := 3 ^ (n - 1)
  set B : ℤ := 2 ^ j * 3 ^ (n - 1 - j)
  set C : ℤ := 2 ^ n * (w + 1)
  have e1 : t - (C * u - B * u) = u * (A * t + B - C) - (A * u - 1) * t := by ring
  have e2 : A * t + B - C = A * (t - (C * u - B * u)) + (A * u - 1) * (C - B) := by ring
  constructor
  · intro h
    rw [e1]
    exact dvd_sub (dvd_mul_of_dvd_right h u) (dvd_mul_of_dvd_left hu t)
  · intro h
    rw [e2]
    exact dvd_add (dvd_mul_of_dvd_right h A) (dvd_mul_of_dvd_left hu _)

theorem exists_t_iff (n m j : ℕ) (hm : 1 ≤ m) (u w : ℤ)
    (hu : (2 : ℤ) ^ (n + m) ∣ 3 ^ (n - 1) * u - 1) :
    (∃ t : ℤ, 1 ≤ t ∧ t ≤ 2 ^ n ∧
        (2 : ℤ) ^ (n + m) ∣ 3 ^ (n - 1) * t + 2 ^ j * 3 ^ (n - 1 - j) - 2 ^ n * (w + 1)) ↔
      (1 ≤ (2 ^ n * (w + 1) * u - 2 ^ j * 3 ^ (n - 1 - j) * u) % 2 ^ (n + m) ∧
        (2 ^ n * (w + 1) * u - 2 ^ j * 3 ^ (n - 1 - j) * u) % 2 ^ (n + m) ≤ 2 ^ n) := by
  set Q : ℤ := 2 ^ (n + m) with hQ
  set X : ℤ := 2 ^ n * (w + 1) * u - 2 ^ j * 3 ^ (n - 1 - j) * u with hX
  have hQpos : 0 < Q := by positivity
  have h2n : (2 : ℤ) ^ n < Q := by
    rw [hQ, pow_add]
    have h1 : (1 : ℤ) < 2 ^ m := by
      calc (1 : ℤ) = 2 ^ 0 := by norm_num
        _ < 2 ^ m := pow_lt_pow_right₀ (by norm_num) (by omega)
    have h3 : (0 : ℤ) < 2 ^ n := by positivity
    nlinarith
  constructor
  · rintro ⟨t, ht1, ht2, hd⟩
    have h := (window_iff_dvd n m j u w t hu).1 hd
    have hmod : X % Q = t % Q := by
      have : t ≡ X [ZMOD Q] := (Int.modEq_iff_dvd.2 (by
        have := dvd_neg.2 h
        simpa using this)).symm.symm
      exact this.symm
    have ht : t % Q = t := Int.emod_eq_of_lt (by omega) (by omega)
    rw [ht] at hmod
    rw [hmod]; exact ⟨ht1, ht2⟩
  · rintro ⟨h1, h2⟩
    refine ⟨X % Q, h1, h2, (window_iff_dvd n m j u w _ hu).2 ?_⟩
    have : X % Q ≡ X [ZMOD Q] := Int.mod_modEq X Q
    exact (Int.modEq_iff_dvd.1 this.symm)

#print axioms exists_t_iff
end A16Window
