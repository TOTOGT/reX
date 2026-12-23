import Mathlib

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
namespace AllOddSuffixAlt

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

theorem Tn_allodd (L : ℕ) : ∀ u : ℤ, Tn L (2 ^ L * u - 1) = 3 ^ L * u - 1 := by
  induction L with
  | zero => intro u; simp [Tn]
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

end AllOddSuffixAlt

#print axioms AllOddSuffixAlt.Tn_allodd
#print axioms AllOddSuffixAlt.allodd_run_odd
#print axioms AllOddSuffixAlt.exists_suffix
#print axioms AllOddSuffixAlt.mul_pow3_cancel
