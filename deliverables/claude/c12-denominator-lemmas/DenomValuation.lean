import Mathlib

/-!
C12 lemma L1 in Lean, self-contained (no lifting-the-exponent API, so it does not depend on the Mathlib version):
for `D a = 2^(2*3^(a-1)) - 1`, a >= 1:  `3^a ∣ D a`, `¬ 3^(a+1) ∣ D a`, i.e. v_3(D a) = a exactly (stated in divisibility form, so independent of the padicValNat/multiplicity API churn).
Also `D (a-1) ∣ D a` for a >= 2 (the cofactor C_a is an integer).
Proof: 4^(3^n) = 1 + 3^(n+1) u with 3 ∤ u, by induction using x^3 - 1 = (x-1)(x^2+x+1),
and x^2+x+1 = 3(1 + 3^(n+1) u + 3^(2n+1) u^2) with the bracket ≡ 1 mod 3.
-/
namespace DenomVal

def D (a : ℕ) : ℕ := 2 ^ (2 * 3 ^ (a - 1)) - 1

lemma D_eq (a : ℕ) : D a = 4 ^ (3 ^ (a - 1)) - 1 := by
  unfold D
  rw [pow_mul]; norm_num

lemma pow4 (n : ℕ) : ∃ u : ℕ, ¬ 3 ∣ u ∧ 4 ^ (3 ^ n) = 1 + 3 ^ (n + 1) * u := by
  induction n with
  | zero => exact ⟨1, by norm_num, by norm_num⟩
  | succ n ih =>
    obtain ⟨u, hu, h⟩ := ih
    refine ⟨u * (1 + 3 ^ (n + 1) * u + 3 ^ (2 * n + 1) * u ^ 2), ?_, ?_⟩
    · intro hd
      rcases (Nat.Prime.dvd_mul Nat.prime_three).1 hd with h1 | h1
      · exact hu h1
      · have h2 : 3 ∣ 3 ^ (n + 1) * u := Dvd.dvd.mul_right (dvd_pow_self 3 (by omega)) _
        have h3 : 3 ∣ 3 ^ (2 * n + 1) * u ^ 2 := Dvd.dvd.mul_right (dvd_pow_self 3 (by omega)) _
        omega
    · rw [pow_succ, pow_mul, h]
      ring

theorem three_dvd_D (a : ℕ) (ha : 1 ≤ a) : 3 ^ a ∣ D a := by
  obtain ⟨u, -, h⟩ := pow4 (a - 1)
  rw [D_eq, h, show a - 1 + 1 = a by omega]
  exact ⟨u, by omega⟩

theorem not_three_dvd_D (a : ℕ) (ha : 1 ≤ a) : ¬ 3 ^ (a + 1) ∣ D a := by
  obtain ⟨u, hu, h⟩ := pow4 (a - 1)
  rw [D_eq, h, show a - 1 + 1 = a by omega]
  intro hd
  have : 3 ^ (a + 1) ∣ 3 ^ a * u := by simpa using hd
  rw [pow_succ] at this
  exact hu (Nat.dvd_of_mul_dvd_mul_left (by positivity) this)

theorem D_pred_dvd (a : ℕ) (ha : 2 ≤ a) : D (a - 1) ∣ D a := by
  rw [D_eq, D_eq, show a - 1 - 1 = a - 2 by omega]
  have e : 3 ^ (a - 1) = 3 ^ (a - 2) * 3 := by
    rw [← pow_succ]; congr 1; omega
  rw [e, pow_mul]
  obtain ⟨y, hy⟩ : ∃ y, 4 ^ 3 ^ (a - 2) = y + 1 :=
    ⟨4 ^ 3 ^ (a - 2) - 1, by have := Nat.one_le_pow (3 ^ (a - 2)) 4 (by norm_num); omega⟩
  rw [hy]
  refine ⟨y ^ 2 + 3 * y + 3, ?_⟩
  have : (y + 1) ^ 3 = 1 + y * (y ^ 2 + 3 * y + 3) := by ring
  rw [this]
  simp

end DenomVal
