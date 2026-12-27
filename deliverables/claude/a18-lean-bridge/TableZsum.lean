import Mathlib
import ShortcutSelection
import ZeroSum
import DivThree
import TableInv

/-!
Bridge between the zero-sum endpoint identity (ZeroSum.zsum) and the table sum used by the m=23/m=24
certificate programs: with A_j = 2^j * 3^(-j) mod 2^N (TableInv.A),
  3^(odd w) * sum_h 3^h * A_(pos_h)  =  zsum w   (mod 2^N)
where pos_h is the position of the h-th zero (h counted from 0 in increasing position), for N >= |w|.
-/
namespace TableZsum
open ShortcutSelection ZeroSum TableInv

/-- Table sum of the zeros of a suffix: `i` = current position, `h` = number of zeros before it.
A zero at position i with h zeros before contributes 3^h * A_i (weight p3[h] times table entry). -/
def tsum (N : ℕ) : List Bool → ℕ → ℕ → ℕ
  | [], _, _ => 0
  | true :: w, i, h => tsum N w (i + 1) h
  | false :: w, i, h => 3 ^ h * A N i + tsum N w (i + 1) (h + 1)

/-- General statement: P = number of odd letters before the suffix. -/
theorem tsum_zsum (N : ℕ) : ∀ (w : List Bool) (P h : ℕ), P + h + w.length ≤ N →
    ((3 : ℤ) ^ (P + odd w) * (tsum N w (P + h) h : ℤ)) ≡ 2 ^ (P + h) * zsum w [ZMOD 2 ^ N]
  | [], P, h, _ => by simp [tsum, zsum]
  | true :: w, P, h, hN => by
    have ih := tsum_zsum N w (P + 1) h (by simp at hN; omega)
    have e1 : P + 1 + h = P + h + 1 := by ring
    rw [e1] at ih
    have ho : odd (true :: w) = odd w + 1 := by simp [odd]; omega
    simp only [tsum, zsum, ho]
    have e2 : P + 1 + odd w = P + (odd w + 1) := by ring
    rw [e2] at ih
    calc (3 : ℤ) ^ (P + (odd w + 1)) * (tsum N w (P + h + 1) h : ℤ) ≡ 2 ^ (P + h + 1) * zsum w [ZMOD 2 ^ N] := ih
      _ = 2 ^ (P + h) * (2 * zsum w) := by ring
  | false :: w, P, h, hN => by
    have hlen : P + h + 1 + w.length ≤ N := by simp at hN; omega
    have ih := tsum_zsum N w P (h + 1) (by omega)
    have e1 : P + (h + 1) = P + h + 1 := by ring
    rw [e1] at ih
    have ho : odd (false :: w) = odd w := by simp [odd]
    simp only [tsum, zsum, ho]
    have hA : ((3 : ℤ) ^ (P + h) * (A N (P + h) : ℤ)) ≡ 2 ^ (P + h) [ZMOD 2 ^ N] := by
      have := A_inv N (P + h) (by omega)
      have h2 : ((3 ^ (P + h) * A N (P + h) : ℕ) : ℤ) ≡ ((2 ^ (P + h) : ℕ) : ℤ) [ZMOD 2 ^ N] := by
        have := (Int.natCast_modEq_iff (a := 3 ^ (P + h) * A N (P + h)) (b := 2 ^ (P + h)) (n := 2 ^ N)).2 this
        simpa using this
      simpa using h2
    have hA2 := hA.mul_left ((3 : ℤ) ^ odd w)
    have hI := ih.mul_left 1
    have key : (3 : ℤ) ^ (P + odd w) * ((3 ^ h * A N (P + h) + tsum N w (P + h + 1) (h + 1) : ℕ) : ℤ)
        = (3 : ℤ) ^ odd w * (3 ^ (P + h) * (A N (P + h) : ℤ)) + (3 : ℤ) ^ (P + odd w) * (tsum N w (P + h + 1) (h + 1) : ℤ) := by
      push_cast; ring
    rw [key]
    calc (3 : ℤ) ^ odd w * (3 ^ (P + h) * (A N (P + h) : ℤ)) + (3 : ℤ) ^ (P + odd w) * (tsum N w (P + h + 1) (h + 1) : ℤ)
        ≡ (3 : ℤ) ^ odd w * 2 ^ (P + h) + 2 ^ (P + h + 1) * zsum w [ZMOD 2 ^ N] := hA2.add ih
      _ = 2 ^ (P + h) * (3 ^ odd w + 2 * zsum w) := by ring

/-- The bridge: for a word of length <= N, 3^(odd w) * (table sum over its zeros) = zsum w mod 2^N. -/
theorem tsum_zsum_top (N : ℕ) (w : List Bool) (hN : w.length ≤ N) :
    ((3 : ℤ) ^ odd w * (tsum N w 0 0 : ℤ)) ≡ zsum w [ZMOD 2 ^ N] := by
  have := tsum_zsum N w 0 0 (by simpa using hN)
  simpa using this

end TableZsum

#print axioms TableZsum.tsum_zsum_top
