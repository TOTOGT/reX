import Mathlib
<<<<<<< HEAD

/-!
All-odd suffix step of the transfer lemma (complements `TransferCore.lean`).

* `Tn_allodd`: for `u : ℤ` and any `L`, `T^L (2^L u - 1) = 3^L u - 1` (every step of that run is odd).
* `allodd_run_odd`: for `i < L`, `T^i (2^L u - 1)` is odd, so the run really is `L` odd steps.
* `exists_suffix`: if `P` is odd (e.g. `P = 3^c`) then for every `t` there is `e` with `2^L ∣ t + P e + 1`
  (the start `r + 2^a e` whose endpoint is `-1 mod 2^L`).
* `mul_pow3_cancel`: for `3 ∤ M` (as `IsCoprime 3 M`), `3^L u ≡ 3^L u' (mod M)` implies `u ≡ u' (mod M)`,
  so `u ↦ 3^L u - 1` is injective, hence bijective, on residues mod `M`.
Not formalized: the recurrence `E[a,c]`, the shift rule, and the covering of `u` (that is `TransferCore.cover`).
-/
namespace AllOddSuffix

def T (x : ℤ) : ℤ := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def Tn : ℕ → ℤ → ℤ
  | 0, x => x
  | n + 1, x => Tn n (T x)

lemma T_pow (L : ℕ) (u : ℤ) : T (2 ^ (L + 1) * u - 1) = 3 * (2 ^ L * u) - 1 := by
  have e1 : 2 ^ (L + 1) * u = 2 * (2 ^ L * u) := by ring
  have h : (2 ^ (L + 1) * u - 1) % 2 = 1 := by omega
  unfold T; rw [if_neg (by omega)]
  have : 3 * (2 ^ (L + 1) * u - 1) + 1 = 2 * (3 * (2 ^ L * u) - 1) := by ring
  rw [this]; omega
=======
import ShortcutSelection

/-!
All-odd suffix: if `y + 1 = 2^L * u` then the first `L` steps from `y` are all odd and
`T^L y = 3^L * u - 1`.  (Core endpoint formula of the all-odd transfer lemma.)
-/
namespace AllOddSuffix
open ShortcutSelection

lemma Tn_succ_right' (k : ℕ) (x : ℤ) : Tn (k + 1) x = T (Tn k x) := by
  induction k generalizing x with
  | zero => simp [Tn]
  | succ k ih => rw [show Tn (k + 1 + 1) x = Tn (k + 1) (T x) from rfl, ih]; rfl

/-- One odd step from `y = 2^(L+1) u - 1`. -/
lemma T_allodd_step (L : ℕ) (u : ℤ) : T (2 ^ (L + 1) * u - 1) = 3 * (2 ^ L * u) - 1 := by
  have e : (2:ℤ) ^ (L + 1) * u = 2 * (2 ^ L * u) := by ring
  rw [e]
  have hodd : (2 * (2 ^ L * u) - 1) % 2 = 1 := by omega
  have h := T_odd hodd
  linarith
>>>>>>> origin/claude/work

theorem Tn_allodd (L : ℕ) : ∀ u : ℤ, Tn L (2 ^ L * u - 1) = 3 ^ L * u - 1 := by
  induction L with
  | zero => intro u; simp [Tn]
<<<<<<< HEAD
  | succ n ih =>
    intro u
    simp only [Tn]
    rw [T_pow n u, show 3 * (2 ^ n * u) = 2 ^ n * (3 * u) by ring, ih (3 * u)]
    ring

theorem allodd_run_odd (L : ℕ) (u : ℤ) : ∀ i, i < L → Tn i (2 ^ L * u - 1) % 2 = 1 := by
  intro i hi
  obtain ⟨j, rfl⟩ : ∃ j, L = i + (j + 1) := ⟨L - i - 1, by omega⟩
  have h1 : 2 ^ (i + (j + 1)) * u - 1 = 2 ^ i * (2 ^ (j + 1) * u) - 1 := by ring
  rw [h1, Tn_allodd i]
  have : (3 ^ i * (2 ^ (j + 1) * u) - 1) = 2 * (3 ^ i * (2 ^ j * u)) - 1 := by ring
  rw [this]; omega

theorem exists_suffix (L : ℕ) (P t : ℤ) (hP : P % 2 = 1) : ∃ e : ℤ, (2 : ℤ) ^ L ∣ t + P * e + 1 := by
  have hc : IsCoprime P ((2 : ℤ) ^ L) := by
    apply IsCoprime.pow_right
    obtain ⟨k, hk⟩ : ∃ k, P = 2 * k + 1 := ⟨P / 2, by omega⟩
    exact ⟨1, -k, by rw [hk]; ring⟩
  obtain ⟨a, b, hab⟩ := hc
  refine ⟨-(t + 1) * a, ?_⟩
  have : t + P * (-(t + 1) * a) + 1 = (t + 1) * (b * 2 ^ L) := by linear_combination (-(t + 1)) * hab
  rw [this]
  exact ⟨(t + 1) * b, by ring⟩

theorem mul_pow3_cancel (M : ℤ) (hM : IsCoprime (3 : ℤ) M) (L : ℕ) (u u' : ℤ)
    (h : M ∣ 3 ^ L * u - 3 ^ L * u') : M ∣ u - u' := by
  have hc : IsCoprime ((3 : ℤ) ^ L) M := hM.pow_left
  have : M ∣ 3 ^ L * (u - u') := by rw [mul_sub]; exact h
  exact hc.symm.dvd_of_dvd_mul_left this

end AllOddSuffix

#print axioms AllOddSuffix.Tn_allodd
#print axioms AllOddSuffix.allodd_run_odd
#print axioms AllOddSuffix.exists_suffix
#print axioms AllOddSuffix.mul_pow3_cancel
=======
  | succ L ih =>
    intro u
    have : Tn (L + 1) (2 ^ (L + 1) * u - 1) = Tn L (T (2 ^ (L + 1) * u - 1)) := rfl
    rw [this, T_allodd_step, show (3:ℤ) * (2 ^ L * u) = 2 ^ L * (3 * u) by ring, ih (3 * u)]
    ring

/-- Every one of the first `L` steps is odd. -/
theorem par_allodd (L : ℕ) : ∀ u : ℤ, ∀ i < L, par (Tn i (2 ^ L * u - 1)) = true := by
  intro u i hi
  -- Tn i (2^L u - 1) = 3^i 2^(L-i) u - 1, odd since L - i >= 1
  have key : ∀ j : ℕ, ∀ w : ℤ, Tn j (2 ^ (j + 1) * w - 1) = 3 ^ j * (2 * w) - 1 := by
    intro j w
    have := Tn_allodd j (2 * w)
    rw [show (2:ℤ) ^ (j + 1) * w = 2 ^ j * (2 * w) by ring]
    exact this
  obtain ⟨d, rfl⟩ : ∃ d, L = i + 1 + d := ⟨L - (i + 1), by omega⟩
  have e : (2:ℤ) ^ (i + 1 + d) * u - 1 = 2 ^ (i + 1) * (2 ^ d * u) - 1 := by ring
  rw [e, key]
  unfold par
  have h3 : (3:ℤ) ^ i % 2 = 1 := by
    have := Int.emod_emod_of_dvd (3 ^ i) (by norm_num : (2:ℤ) ∣ 2)
    rcases Int.emod_two_eq_zero_or_one ((3:ℤ) ^ i) with h | h
    · exfalso
      have : (2:ℤ) ∣ 3 ^ i := Int.dvd_of_emod_eq_zero h
      have h2 : Prime (2:ℤ) := Int.prime_two
      have := h2.dvd_of_dvd_pow this
      omega
    · exact h
  have : (3 ^ i * (2 * (2 ^ d * u)) - 1 : ℤ) % 2 = 1 := by
    have : (3 ^ i * (2 * (2 ^ d * u)) : ℤ) = 2 * (3 ^ i * (2 ^ d * u)) := by ring
    omega
  simp [this]

end AllOddSuffix
>>>>>>> origin/claude/work
