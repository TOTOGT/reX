import Mathlib

/-!
A17, floor/parity step of the hand proof (a17-note.md section 1), formalized.
Setting: m ≥ 3, d = 2^(m-2), M = 4d = 2^m, c = n+1 ≥ 2 with P = 3^n (n ≥ 1), 3 ∣ P.
In the range M < P < 2M the count of missed residues satisfies 3L = 2M - 1 - P (m odd) and 3L = 2M + 1 - P (m even)
(these two formulas are the closed forms of DensityCount.lean; here they are taken as hypotheses hL).
Hlev: P + 3(c-1) + 5 < 5d.   Claim:  m odd: (L > d + c) ↔ Hlev;   m even: (L > d + c) ∧ ¬Hlev → P + 3c + 2 = 5d.
-/
namespace A17Mod

theorem two_pow_mod_three (k : ℕ) : (2 ^ k) % 3 = if k % 2 = 0 then 1 else 2 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ]
    split_ifs at ih with h
    · have : (k + 1) % 2 ≠ 0 := by omega
      simp [this]; omega
    · have : (k + 1) % 2 = 0 := by omega
      simp [this]; omega

/-- m odd (so d = 2^(m-2) ≡ 2 mod 3): L > d + c  ↔  Hlev, in integers. -/
theorem odd_case (d P c L : ℤ) (hP : 3 ∣ P) (hd : d % 3 = 2) (hL : 3 * L = 8 * d - 1 - P) :
    d + c < L ↔ P + 3 * (c - 1) + 5 < 5 * d := by
  omega

/-- m even (d ≡ 1 mod 3): the only way L > d + c and ¬Hlev can both hold is P + 3c + 2 = 5d. -/
theorem even_case (d P c L : ℤ) (hP : 3 ∣ P) (hd : d % 3 = 1) (hL : 3 * L = 8 * d + 1 - P)
    (h1 : d + c < L) (h2 : ¬ (P + 3 * (c - 1) + 5 < 5 * d)) : P + 3 * c + 2 = 5 * d := by
  omega

/-- Hlev ⇒ L > d + c in the even case too (so the only discrepancy is the exceptional equation). -/
theorem even_case_imp (d P c L : ℤ) (hP : 3 ∣ P) (hd : d % 3 = 1) (hL : 3 * L = 8 * d + 1 - P)
    (h : P + 3 * (c - 1) + 5 < 5 * d) : d + c < L := by
  omega

/-- instantiation: m odd ≥ 3, n ≥ 1, d = 2^(m-2), P = 3^n. -/
theorem odd_case_inst (m n : ℕ) (hm : 3 ≤ m) (hodd : m % 2 = 1) (hn : 1 ≤ n) (L c : ℤ)
    (hL : 3 * L = 8 * ((2:ℤ) ^ (m - 2)) - 1 - 3 ^ n) :
    ((2:ℤ) ^ (m - 2) + c < L) ↔ (3 : ℤ) ^ n + 3 * (c - 1) + 5 < 5 * 2 ^ (m - 2) := by
  have h2 : (2 ^ (m - 2)) % 3 = 2 := by
    have := two_pow_mod_three (m - 2)
    have h' : (m - 2) % 2 ≠ 0 := by omega
    simpa [h'] using this
  have hd : ((2:ℤ) ^ (m - 2)) % 3 = 2 := by exact_mod_cast h2
  have hP : (3:ℤ) ∣ 3 ^ n := dvd_pow_self 3 (by omega)
  exact odd_case _ _ _ _ hP hd hL

#print axioms odd_case_inst
#print axioms even_case
end A17Mod
