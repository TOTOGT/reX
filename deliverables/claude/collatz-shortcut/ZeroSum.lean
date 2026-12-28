import Mathlib
import ShortcutSelection
import SparseZero
import OneZeroEndpoint

/-!
Zero-sum form of the affine endpoint identity (y = x + 1 coordinates).
With y = x + 1 the shortcut map is y ↦ 3y/2 on odd x and y ↦ (y+1)/2 on even x, so for a word `w` followed by `x`
  2^|w| (T^|w| x + 1) = 3^(odd w) (x + 1) + zsum w,
  zsum w = Σ over the positions i with w_i = false of 2^i · 3^(number of odd letters after position i).
(`zsum` is defined by head recursion: zsum (c :: w) = (if c then 0 else 3^(odd w)) + 2 zsum w.)
This is the uniform form behind the one-zero identity (zsum (oz a c) = 2^a 3^c) and the sparse-zero identities.
-/
namespace ZeroSum
open ShortcutSelection SparseZero

def zsum : List Bool → ℤ
  | [] => 0
  | true :: w => 2 * zsum w
  | false :: w => 3 ^ (odd w) + 2 * zsum w

lemma off_zsum : ∀ w : List Bool, off w + 2 ^ w.length = 3 ^ (odd w) + zsum w
  | [] => by simp [off, odd, zsum]
  | true :: w => by
    have ih := off_zsum w
    have ho : odd (true :: w) = odd w + 1 := by simp [odd]; omega
    simp only [off, zsum, List.length_cons, ho, pow_succ]
    linear_combination 2 * ih
  | false :: w => by
    have ih := off_zsum w
    have ho : odd (false :: w) = odd w := by simp [odd]
    simp only [off, zsum, List.length_cons, ho, pow_succ]
    linear_combination 2 * ih

theorem endpoint_zsum (w : List Bool) (x : ℤ) (h : follows w x) :
    2 ^ w.length * (Tn w.length x + 1) = 3 ^ (odd w) * (x + 1) + zsum w := by
  have h1 := affine_composition w x h
  have h2 := off_zsum w
  linear_combination h1 + h2

/-- Consistency with the one-zero identity. -/
theorem zsum_oz (a c : ℕ) : zsum (OneZeroEndpoint.oz a c) = 2 ^ a * 3 ^ c := by
  have h := off_zsum (OneZeroEndpoint.oz a c)
  rw [OneZeroEndpoint.oz_length, OneZeroEndpoint.oz_odd, OneZeroEndpoint.off_oz] at h
  linear_combination (-1 : ℤ) * h

end ZeroSum
