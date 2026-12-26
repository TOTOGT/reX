import Mathlib

/-!
2 is a primitive root modulo every power of 3: for `a` prime to 3 and every `j` there is `n` with
`3^(j+1) ∣ 2^n * a + 1`.
-/
namespace TwoPrimRoot

/-- `4^(3^i) = 1 + 3^(i+1) * u` with `3 ∤ u`. -/
lemma four_pow : ∀ i : ℕ, ∃ u : ℤ, (4 : ℤ) ^ (3 ^ i) = 1 + 3 ^ (i + 1) * u ∧ u % 3 = 1
  | 0 => ⟨1, by norm_num, by norm_num⟩
  | i + 1 => by
    obtain ⟨u, hu, hu3⟩ := four_pow i
    refine ⟨u + 3 ^ (i + 1) * u ^ 2 + 3 ^ (2 * i + 1) * u ^ 3, ?_, ?_⟩
    · rw [pow_succ, pow_mul, hu]
      ring
    · have h1 : (3 : ℤ) ∣ 3 ^ (i + 1) * u ^ 2 := Dvd.dvd.mul_right (dvd_pow_self 3 (by omega)) _
      have h2 : (3 : ℤ) ∣ 3 ^ (2 * i + 1) * u ^ 3 := Dvd.dvd.mul_right (dvd_pow_self 3 (by omega)) _
      omega

lemma not_dvd_four (j : ℕ) (hj : 1 ≤ j) : ¬ (3 : ℤ) ^ (j + 1) ∣ 4 ^ (3 ^ (j - 1)) - 1 := by
  obtain ⟨u, hu, hu3⟩ := four_pow (j - 1)
  intro h
  rw [hu, show j - 1 + 1 = j by omega] at h
  have h' : (3 : ℤ) ^ (j + 1) ∣ 3 ^ j * u := by simpa using h
  rw [pow_succ] at h'
  have := (mul_dvd_mul_iff_left (pow_ne_zero j (by norm_num : (3 : ℤ) ≠ 0))).1 h'
  omega

lemma dvd_four (j : ℕ) : (3 : ℤ) ^ (j + 1) ∣ 4 ^ (3 ^ j) - 1 := by
  obtain ⟨u, hu, _⟩ := four_pow j
  rw [hu]; exact ⟨u, by ring⟩

lemma two_pow_ne (j : ℕ) : ¬ (3 : ℤ) ^ (j + 1) ∣ 2 ^ (3 ^ j) - 1 := by
  intro h
  have h3 : (3 : ℤ) ∣ 2 ^ (3 ^ j) - 1 := Dvd.dvd.trans (dvd_pow_self 3 (by omega)) h
  have hodd : Odd (3 ^ j) := Odd.pow (by decide)
  obtain ⟨q, hq⟩ := hodd
  rw [hq, pow_succ, pow_mul] at h3
  have h4 : ((4 : ℤ) ^ q) % 3 = 1 := by
    have : (4 : ℤ) ^ q ≡ 1 ^ q [ZMOD 3] := Int.ModEq.pow q (by decide)
    simpa [Int.ModEq] using this
  have : (2 : ℤ) ^ 2 = 4 := by norm_num
  rw [this] at h3
  omega

theorem exists_pow (j : ℕ) (a : ℤ) (ha : ¬ (3 : ℤ) ∣ a) :
    ∃ n : ℕ, (3 : ℤ) ^ (j + 1) ∣ 2 ^ n * a + 1 := by
  set N : ℕ := 3 ^ (j + 1) with hN
  have : NeZero N := ⟨by positivity⟩
  have hcop2 : Nat.Coprime 2 N := by
    rw [hN]; exact Nat.Coprime.pow_right _ (by norm_num)
  have hcopa : IsCoprime a (N : ℤ) := by
    have h3 : IsCoprime (3 : ℤ) a := (Irreducible.coprime_iff_not_dvd Int.prime_three.irreducible).2 ha
    have := h3.symm.pow_right (n := j + 1)
    simpa [hN] using this
  let g : (ZMod N)ˣ := ZMod.unitOfCoprime 2 hcop2
  have hg : ∀ n : ℕ, g ^ n = 1 ↔ (2 : ZMod N) ^ n = 1 := by
    intro n
    rw [Units.ext_iff]
    simp [g]
  have hint : ∀ n : ℕ, (2 : ZMod N) ^ n = 1 ↔ (N : ℤ) ∣ 2 ^ n - 1 := by
    intro n
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    push_cast
    rw [sub_eq_zero]
  have hord : orderOf g = 2 * 3 ^ j := by
    apply orderOf_eq_of_pow_and_pow_div_prime
    · rw [hg, hint]
      have : (2 : ℤ) ^ (2 * 3 ^ j) = 4 ^ (3 ^ j) := by rw [pow_mul]; norm_num
      rw [this, hN]; exact_mod_cast dvd_four j
    · intro p hp hpd
      have hp' : p = 2 ∨ p = 3 := by
        have : p ∣ 2 * 3 ^ j := hpd
        rcases (Nat.Prime.dvd_mul hp).1 this with h | h
        · left; exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).1 h
        · right
          exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).1 (hp.dvd_of_dvd_pow h)
      rw [Ne, hg, hint]
      rcases hp' with rfl | rfl
      · have : 2 * 3 ^ j / 2 = 3 ^ j := by omega
        rw [this, hN]; exact_mod_cast two_pow_ne j
      · have hj : 1 ≤ j := by
          by_contra hj
          have : j = 0 := by omega
          subst this
          norm_num at hpd
        have : 2 * 3 ^ j / 3 = 2 * 3 ^ (j - 1) := by
          obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
          simp [pow_succ]
          omega
        rw [this, hN]
        have h2 : (2 : ℤ) ^ (2 * 3 ^ (j - 1)) = 4 ^ (3 ^ (j - 1)) := by rw [pow_mul]; norm_num
        rw [h2]
        exact_mod_cast not_dvd_four j hj
  have hcard : Fintype.card (ZMod N)ˣ = 2 * 3 ^ j := by
    rw [ZMod.card_units_eq_totient, hN, Nat.totient_prime_pow_succ Nat.prime_three]
    ring
  have htop : Subgroup.zpowers g = ⊤ := by
    apply Subgroup.eq_top_of_card_eq
    rw [Nat.card_zpowers, hord, Nat.card_eq_fintype_card, hcard]
  obtain ⟨x, y, hxy⟩ := hcopa
  have hxa : (x : ZMod N) * (a : ZMod N) = 1 := by
    have := congrArg (fun z : ℤ => (z : ZMod N)) hxy
    simpa using this
  let ux : (ZMod N)ˣ := Units.mkOfMulEqOne (x : ZMod N) (a : ZMod N) hxa
  have hmem : -ux ∈ Subgroup.zpowers g := by rw [htop]; trivial
  obtain ⟨n, hn⟩ := (mem_powers_iff_mem_zpowers).2 hmem
  refine ⟨n, ?_⟩
  have hNZ : (3 : ℤ) ^ (j + 1) = (N : ℤ) := by simp [hN]
  rw [hNZ, ← ZMod.intCast_zmod_eq_zero_iff_dvd]
  have h2 : (2 : ZMod N) ^ n = -(x : ZMod N) := by
    have := congrArg (fun u : (ZMod N)ˣ => (u : ZMod N)) hn
    simpa [g, ux] using this
  push_cast
  rw [h2]
  have : -(x : ZMod N) * a + 1 = -((x : ZMod N) * a) + 1 := by ring
  rw [this, hxa]; simp

end TwoPrimRoot
