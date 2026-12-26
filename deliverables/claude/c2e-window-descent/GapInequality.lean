import Mathlib

/-!
Gap inequality `2^b (2^L - 3^b) > 3^b - 2^b` with `L = ⌊log2 (3^b)⌋ + 1` (the least `L` with `3^b < 2^L`),
checked in the kernel for every `2 ≤ b ≤ 1501` (exact natural-number arithmetic, `decide +kernel`).
All b are NOT covered: see c2e-note.md (continued-fraction certificate for b < ~10^60214 is a Python computation).
-/
namespace GapIneq

def L (b : ℕ) : ℕ := (3 ^ b).log2 + 1

def ok (b : ℕ) : Bool := decide (3 ^ b - 2 ^ b < 2 ^ b * (2 ^ L b - 3 ^ b)) && decide (3 ^ b < 2 ^ L b)

def allOk : ℕ → Bool
  | 0 => true
  | n + 1 => ok (n + 2) && allOk n

theorem allOk_spec (n : ℕ) (h : allOk n = true) : ∀ b, 2 ≤ b → b ≤ n + 1 → ok b = true := by
  induction n with
  | zero => intro b h1 h2; omega
  | succ n ih =>
    intro b h1 h2
    simp only [allOk, Bool.and_eq_true] at h
    by_cases hb : b = n + 2
    · subst hb; exact h.1
    · exact ih h.2 b h1 (by omega)

theorem allOk_1500 : allOk 1500 = true := by decide +kernel

theorem gap_le_1501 : ∀ b, 2 ≤ b → b ≤ 1501 → ok b = true := allOk_spec 1500 allOk_1500

end GapIneq
#print axioms GapIneq.gap_le_1501
