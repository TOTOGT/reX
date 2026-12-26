import Mathlib

/-- The shrinking-modulus step of generate.cpp: from Y (known mod 2^(e+1)) compute Y/3 mod 2^e. -/
def step (e Y : ℕ) : ℕ :=
  let y := Y % 2 ^ e
  let inv := if e % 2 = 1 then 2 else 1
  let h := (3 - ((y % 3) * inv) % 3) % 3
  (y + h * 2 ^ e) / 3

theorem pow2_mod3 (e : ℕ) : 2 ^ e % 3 = if e % 2 = 1 then 2 else 1 := by
  induction e with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Nat.mul_mod, ih]
    rcases Nat.mod_two_eq_zero_or_one n with h | h
    · have : (n + 1) % 2 = 1 := by omega
      simp [h, this]
    · have : (n + 1) % 2 = 0 := by omega
      simp [h, this]

theorem step_div (e Y : ℕ) : 3 ∣ (Y % 2 ^ e + ((3 - (((Y % 2 ^ e) % 3) * (if e % 2 = 1 then 2 else 1)) % 3) % 3) * 2 ^ e) := by
  have hp := pow2_mod3 e
  rw [Nat.dvd_iff_mod_eq_zero]
  set y := Y % 2 ^ e with hy
  have hu : y % 3 < 3 := Nat.mod_lt _ (by norm_num)
  rcases Nat.mod_two_eq_zero_or_one e with h | h
  · have h' : ¬ (e % 2 = 1) := by omega
    simp only [h', ite_false] at hp ⊢
    rw [Nat.add_mod, Nat.mul_mod ((3 - _) % 3) (2 ^ e) 3, hp]
    interval_cases hv : y % 3 <;> simp
  · simp only [h, ite_true] at hp ⊢
    rw [Nat.add_mod, Nat.mul_mod ((3 - _) % 3) (2 ^ e) 3, hp]
    interval_cases hv : y % 3 <;> simp

/-- Core: 3 * step e Y = (Y mod 2^e) + h 2^e, hence 3 * step e Y ≡ Y (mod 2^e). -/
theorem three_mul_step (e Y : ℕ) : (3 * step e Y) % 2 ^ e = Y % 2 ^ e := by
  unfold step
  simp only
  have hd := step_div e Y
  rw [Nat.mul_div_cancel' hd]
  set y := Y % 2 ^ e
  have : (y + ((3 - ((y % 3) * (if e % 2 = 1 then 2 else 1)) % 3) % 3) * 2 ^ e) % 2 ^ e = y % 2 ^ e := by
    rw [Nat.add_mul_mod_self_right]
  rw [this]
  exact Nat.mod_mod _ _

theorem step_lt (e Y : ℕ) : step e Y < 2 ^ e := by
  unfold step
  simp only
  have hy : Y % 2 ^ e < 2 ^ e := Nat.mod_lt _ (by positivity)
  have hh : (3 - (((Y % 2 ^ e) % 3) * (if e % 2 = 1 then 2 else 1)) % 3) % 3 ≤ 2 := by omega
  have h3 := Nat.add_lt_add_of_lt_of_le hy (Nat.mul_le_mul_right (2 ^ e) hh)
  apply Nat.div_lt_of_lt_mul
  omega

/-- Invariant: if 3^j * Y ≡ 1 (mod 2^(e+1)) then 3^(j+1) * step e Y ≡ 1 (mod 2^e). -/
theorem step_inv (j e Y : ℕ) (h : (3 ^ j * Y) % 2 ^ (e + 1) = 1 % 2 ^ (e + 1)) :
    (3 ^ (j + 1) * step e Y) % 2 ^ e = 1 % 2 ^ e := by
  have h0 : 3 ^ j * Y ≡ 1 [MOD 2 ^ (e + 1)] := h
  have h1 : 3 ^ j * Y ≡ 1 [MOD 2 ^ e] := Nat.ModEq.of_dvd (pow_dvd_pow 2 (Nat.le_succ e)) h0
  have h2 : 3 * step e Y ≡ Y [MOD 2 ^ e] := three_mul_step e Y
  have h3 : 3 ^ (j + 1) * step e Y ≡ 1 [MOD 2 ^ e] := by
    have h4 := (h2.mul_left (3 ^ j)).trans h1
    have h5 : 3 ^ (j + 1) * step e Y = 3 ^ j * (3 * step e Y) := by ring
    rw [h5]; exact h4
  exact h3

#print axioms step_inv
#print axioms step_lt
