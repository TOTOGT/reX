import Mathlib
import ShortcutSelection

/-!
Sparse-zero endpoint identity. `off (u ++ v) = 3^(odd v) * off u + 2^|u| * off v`;
`off (replicate n true) = 3^n - 2^n`. For the two-zero word `1^a 0 1^b 0 1^c` (length k = a+b+c+2,
zeros at indices a and a+b+1):
  off = 3^(b+c) (3^a - 2^a) + 2^(a+1) 3^c (3^b - 2^b) + 2^(a+b+2) (3^c - 2^c),
and every x with that length-k itinerary satisfies 2^k * T^k x = 3^(a+b+c) * x + off.
-/
namespace SparseZero
open ShortcutSelection

lemma odd_app (u v : List Bool) : odd (u ++ v) = odd u + odd v := by
  induction u with
  | nil => simp [odd]
  | cons c u ih => simp [odd, ih]; omega

lemma odd_rep (n : ℕ) : odd (List.replicate n true) = n := by
  induction n with
  | zero => simp [odd]
  | succ n ih => simp [List.replicate_succ, odd, ih]; omega

lemma off_append : ∀ (u v : List Bool),
    off (u ++ v) = 3 ^ (odd v) * off u + 2 ^ u.length * off v
  | [], v => by simp [off]
  | c :: u, v => by
    have ih := off_append u v
    cases c
    · simp only [List.cons_append, off, List.length_cons, ih]; ring
    · rw [List.cons_append, off, odd_app, ih]
      have : odd (true :: u) = odd u + 1 := by simp [odd]; omega
      simp only [off, List.length_cons]
      ring

lemma off_rep (n : ℕ) : off (List.replicate n true) = 3 ^ n - 2 ^ n := by
  induction n with
  | zero => simp [off]
  | succ n ih =>
    rw [List.replicate_succ]
    simp only [off, odd_rep, ih]; ring

/-- The two-zero word 1^a 0 1^b 0 1^c. -/
def tz (a b c : ℕ) : List Bool :=
  List.replicate a true ++ false :: (List.replicate b true ++ false :: List.replicate c true)

lemma tz_length (a b c : ℕ) : (tz a b c).length = a + b + c + 2 := by
  simp [tz]; ring

lemma tz_odd (a b c : ℕ) : odd (tz a b c) = a + b + c := by
  simp [tz, odd_app, odd_rep, odd]; ring

theorem off_tz (a b c : ℕ) :
    off (tz a b c) = 3 ^ (b + c) * (3 ^ a - 2 ^ a) + 2 ^ (a + 1) * 3 ^ c * (3 ^ b - 2 ^ b)
      + 2 ^ (a + b + 2) * (3 ^ c - 2 ^ c) := by
  have h1 : off (List.replicate b true ++ false :: List.replicate c true) =
      3 ^ c * (3 ^ b - 2 ^ b) + 2 ^ b * (2 * (3 ^ c - 2 ^ c)) := by
    rw [off_append, off_rep]
    simp only [off, odd, odd_rep, List.length_replicate, off_rep]
    simp
  unfold tz
  rw [off_append, off_rep, List.length_replicate]
  simp only [off, h1, odd, odd_app, odd_rep]
  simp
  ring

/-- Endpoint identity tied to the actual itinerary and `Tn`. -/
theorem endpoint_tz (a b c : ℕ) (x : ℤ) (h : itin (a + b + c + 2) x = tz a b c) :
    2 ^ (a + b + c + 2) * Tn (a + b + c + 2) x = 3 ^ (a + b + c) * x + off (tz a b c) := by
  have hf := follows_itin (a + b + c + 2) x
  rw [h] at hf
  have := affine_composition (tz a b c) x hf
  rwa [tz_length, tz_odd] at this

end SparseZero
