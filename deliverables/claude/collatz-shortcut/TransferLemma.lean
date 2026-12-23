import Mathlib
import ShortcutSelection
import TransferCore
import TransferStep

/-!
All-odd transfer lemma (Lean).  Let `P = 3^c ≥ 2·2^m`, `c ≥ 1`.  Suppose every `t ∈ [1,P)` with `3 ∤ t` is
an endpoint `T^a r` of some `r ∈ [0,2^a)` with exactly `c` odd steps among the first `a`.  Then for every
`L` and every residue `w`, some `s ∈ [0, 2^(a+L))` has exactly `c + L` odd steps among the first `a + L`
and `T^(a+L) s ≡ w (mod 2^m)`.
-/
namespace TransferLemma
open ShortcutSelection TransferStep

lemma dm (a b : ℤ) : b * (a / b) + a % b = a := by rw [Int.emod_def]; ring

lemma pow2_mod3 (L : ℕ) : ((2:ℤ) ^ L % 3 = 1 ∧ L % 2 = 0) ∨ ((2:ℤ) ^ L % 3 = 2 ∧ L % 2 = 1) := by
  induction L with
  | zero => left; simp
  | succ L ih =>
    rw [pow_succ]
    rcases ih with ⟨h, hp⟩ | ⟨h, hp⟩
    · right; refine ⟨by omega, by omega⟩
    · left; refine ⟨by omega, by omega⟩

theorem transfer (a c L m : ℕ) (hc : 1 ≤ c) (hP : 2 * 2 ^ m ≤ 3 ^ c)
    (hyp : ∀ t : ℤ, 1 ≤ t → t < 3 ^ c → t % 3 ≠ 0 →
      ∃ r : ℤ, 0 ≤ r ∧ r < 2 ^ a ∧ odd (itin a r) = c ∧ Tn a r = t) (w : ℤ) :
    ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (a + L) ∧ odd (itin (a + L) s) = c + L ∧
      (Tn (a + L) s - w) % (2 ^ m : ℤ) = 0 := by
  have hM0 : 0 < 2 ^ m := by positivity
  have hM3 : 2 ^ m % 3 ≠ 0 := by
    intro h
    have h3 : 3 ∣ 2 ^ m := Nat.dvd_of_mod_eq_zero h
    have := (Nat.Prime.dvd_of_dvd_pow Nat.prime_three h3)
    omega
  -- inverse of 3^L mod 2^m
  have hcop : IsCoprime ((3:ℤ) ^ L) ((2:ℤ) ^ m) :=
    IsCoprime.pow (by norm_num : IsCoprime (3:ℤ) 2)
  obtain ⟨x, y, hxy⟩ := hcop
  -- residue target for u
  set A : ℤ := (x * (w + 1)) % (2 ^ m : ℤ) with hA
  have hA0 : 0 ≤ A := Int.emod_nonneg _ (by positivity)
  set c0 : ℕ := if L % 2 = 0 then 1 else 2 with hc0
  obtain ⟨u, hu1, huP, hu3, hum⟩ :=
    TransferCore.cover (2 ^ m) (3 ^ c) c0 A.toNat hM3 hM0 hP
  have hP3 : (3 ^ c : ℤ) % 3 = 0 := by
    obtain ⟨c', rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
    rw [pow_succ]; simp
  set P : ℤ := 3 ^ c with hPdef
  have hPpos : 0 < P := by positivity
  set v : ℤ := 2 ^ L * (u : ℤ) with hv
  have hv0 : 0 < v := by positivity
  have hvle : v ≤ 2 ^ L * P := by
    have hu' : (u : ℤ) ≤ P := by
      have h : (u : ℤ) ≤ 3 ^ c := by exact_mod_cast huP
      rw [hPdef]; exact h
    rw [hv]; exact mul_le_mul_of_nonneg_left hu' (by positivity)
  -- v mod 3 ≠ 1
  have hv3 : v % 3 ≠ 1 := by
    have hu3' : (u : ℤ) % 3 ≠ (c0 : ℤ) := by exact_mod_cast hu3
    rw [hv, Int.mul_emod]
    rcases pow2_mod3 L with ⟨h, hp⟩ | ⟨h, hp⟩
    · have h1 : c0 = 1 := by simp [hc0, hp]
      have h1' : (c0 : ℤ) = 1 := by simp [h1]
      rw [h1'] at hu3'; rw [h]; omega
    · have h1 : c0 = 2 := by simp [hc0]; omega
      have h1' : (c0 : ℤ) = 2 := by simp [h1]
      rw [h1'] at hu3'; rw [h]; omega
  -- t
  set q : ℤ := v % P with hq
  have hq0 : 0 ≤ q := Int.emod_nonneg _ hPpos.ne'
  have hqP : q < P := Int.emod_lt_of_pos _ hPpos
  have hqdiv : P ∣ v - q := ⟨v / P, by have := dm v P; rw [hq]; linarith⟩
  set t : ℤ := if q = 0 then P - 1 else q - 1 with ht
  have hq3 : q % 3 = v % 3 := by
    rw [hq]
    have h3P : (3:ℤ) ∣ P := Int.dvd_of_emod_eq_zero hP3
    exact Int.emod_emod_of_dvd v h3P
  have ht1 : 1 ≤ t ∧ t < P ∧ t % 3 ≠ 0 := by
    by_cases hq' : q = 0
    · have hP2 : (2:ℤ) ≤ P := by
        have : (2:ℤ) * 2 ^ m ≤ 3 ^ c := by exact_mod_cast hP
        have : (1:ℤ) ≤ 2 ^ m := by exact_mod_cast hM0
        linarith
      simp only [ht, hq', if_true]
      refine ⟨by omega, by omega, ?_⟩
      have : (P - 1) % 3 = 2 := by omega
      omega
    · simp only [ht, hq', if_false]
      have hq1 : 1 ≤ q := by omega
      have hq3' : q % 3 ≠ 1 := by omega
      have hqne1 : q ≠ 1 := by intro h; apply hq3'; rw [h]; norm_num
      refine ⟨by omega, by omega, ?_⟩
      omega
  obtain ⟨ht1, htP, ht3⟩ := ht1
  obtain ⟨r, hr0, hr1, hrc, hrt⟩ := hyp t ht1 htP ht3
  -- e with t + P e + 1 = v
  have hdiv : P ∣ v - (t + 1) := by
    by_cases hq' : q = 0
    · have : t + 1 = P := by simp [ht, hq']
      rw [this]
      obtain ⟨k0, hk0⟩ := hqdiv
      exact ⟨k0 - 1, by rw [hq'] at hk0; linarith⟩
    · have : t + 1 = q := by simp [ht, hq']
      rw [this]; exact hqdiv
  obtain ⟨e0, he0⟩ := hdiv
  have hvt : v - (t + 1) = P * e0 := he0
  have hv_ge : t + 1 ≤ v := by
    by_cases hq' : q = 0
    · have : t + 1 = P := by simp [ht, hq']
      rw [this]
      have hv' : v = P * (v / P) := by
        have := dm v P
        rw [← hq, hq'] at this; linarith
      have hvd : 0 < v / P := by
        by_contra hneg
        have : v / P ≤ 0 := by omega
        nlinarith
      nlinarith
    · have : t + 1 = q := by simp [ht, hq']
      rw [this]
      have h1 := dm v P
      have h2 : 0 ≤ v / P := Int.ediv_nonneg hv0.le hPpos.le
      nlinarith
  have he0nn : 0 ≤ e0 := by
    by_contra hneg
    have h0 : e0 < 0 := by omega
    have := mul_neg_of_pos_of_neg hPpos h0
    linarith
  have he0lt : e0 < 2 ^ L := by
    by_contra hge
    have h0 : (2:ℤ) ^ L ≤ e0 := by omega
    have := mul_le_mul_of_nonneg_left h0 hPpos.le
    have h2 : 2 ≤ t + 1 := by omega
    linarith
  obtain ⟨e, rfl⟩ : ∃ e : ℕ, e0 = (e : ℤ) := ⟨e0.toNat, (Int.toNat_of_nonneg he0nn).symm⟩
  have he : e < 2 ^ L := by exact_mod_cast he0lt
  obtain ⟨hs0, hs1, hs2, hs3⟩ := TransferStep.step a c L r t hr0 hr1 hrc hrt e he (u : ℤ)
    (by rw [← hv]; rw [hPdef] at hvt; linarith)
  refine ⟨r + 2 ^ a * (e : ℤ), hs0, hs1, hs2, ?_⟩
  rw [hs3]
  -- 3^L u - 1 - w ≡ 0 mod 2^m
  have hum' : (u : ℤ) % 2 ^ m = A := by
    have h1 : (u : ℤ) % 2 ^ m = (A.toNat : ℤ) % 2 ^ m := by exact_mod_cast hum
    rw [h1, Int.toNat_of_nonneg hA0, hA]; exact Int.emod_emod_of_dvd _ (dvd_refl _)
  obtain ⟨j, hj⟩ : ∃ j : ℤ, (u : ℤ) = A + 2 ^ m * j := ⟨(u : ℤ) / 2 ^ m, by
    have := dm (u : ℤ) (2 ^ m); rw [hum'] at this; linarith⟩
  obtain ⟨i, hi⟩ : ∃ i : ℤ, A = x * (w + 1) - 2 ^ m * i := ⟨(x * (w + 1)) / 2 ^ m, by
    have := dm (x * (w + 1)) (2 ^ m); rw [hA]; linarith⟩
  apply Int.emod_eq_zero_of_dvd
  refine ⟨-y * (w + 1) + 3 ^ L * (j - i), ?_⟩
  rw [hj, hi]
  linear_combination (w + 1) * hxy

end TransferLemma
