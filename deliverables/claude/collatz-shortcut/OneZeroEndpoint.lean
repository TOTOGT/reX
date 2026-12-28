import Mathlib
import ShortcutSelection
import SparseZero

/-!
One-zero endpoint identity (the case z = 1 of the sparse-zero identities).
For the word `1^a 0 1^c` of length n = a + c + 1 (single even step at index a) every x with that itinerary satisfies
  2^n * (T^n x + 1) = 3^(a+c) * (x + 1) + 2^a * 3^c.
Consequence: if T^n x ≡ w (mod 2^m) then 2^(n+m) ∣ 3^(a+c) (x+1) + 2^a 3^c - 2^n (w+1).
This is the starting point of the bit-window formula for the endpoints of the n one-zero words
(complement-levels note).
-/
namespace OneZeroEndpoint
open ShortcutSelection SparseZero

/-- The one-zero word 1^a 0 1^c. -/
def oz (a c : ℕ) : List Bool := List.replicate a true ++ false :: List.replicate c true

lemma oz_length (a c : ℕ) : (oz a c).length = a + c + 1 := by simp [oz]; ring

lemma oz_odd (a c : ℕ) : odd (oz a c) = a + c := by
  simp [oz, odd_app, odd_rep, odd]

theorem off_oz (a c : ℕ) :
    off (oz a c) = 3 ^ (a + c) + 2 ^ a * 3 ^ c - 2 ^ (a + c + 1) := by
  unfold oz
  rw [off_append, off_rep, List.length_replicate]
  simp only [off, odd, odd_rep]
  rw [off_rep]
  simp
  ring

theorem endpoint_oz (a c : ℕ) (x : ℤ) (h : itin (a + c + 1) x = oz a c) :
    2 ^ (a + c + 1) * (Tn (a + c + 1) x + 1) = 3 ^ (a + c) * (x + 1) + 2 ^ a * 3 ^ c := by
  have hf := follows_itin (a + c + 1) x
  rw [h] at hf
  have := affine_composition (oz a c) x hf
  rw [oz_length, oz_odd, off_oz] at this
  linarith

theorem endpoint_oz_mod (a c m : ℕ) (x w : ℤ) (h : itin (a + c + 1) x = oz a c)
    (hw : (2 : ℤ) ^ m ∣ Tn (a + c + 1) x - w) :
    (2 : ℤ) ^ (a + c + 1 + m) ∣ 3 ^ (a + c) * (x + 1) + 2 ^ a * 3 ^ c - 2 ^ (a + c + 1) * (w + 1) := by
  have h1 := endpoint_oz a c x h
  obtain ⟨q, hq⟩ := hw
  refine ⟨q, ?_⟩
  have : Tn (a + c + 1) x = w + 2 ^ m * q := by linarith
  rw [this] at h1
  linear_combination (-1 : ℤ) * h1

end OneZeroEndpoint
