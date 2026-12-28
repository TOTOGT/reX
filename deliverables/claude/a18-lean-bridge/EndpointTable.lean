import Mathlib
import ShortcutSelection
import ZeroSum
import TableInv
import TableZsum

/-!
Endpoint residue from the table sum (the last unformalised arithmetic link of the m=23/24 interval certificate).
For a word w of length k, x following w, y = x+1, N = k+m, S = sum over zeros of 3^h * A_(pos_h):
 (1) 2^k divides y + S, and
 (2) with q = (y+S)/2^k:   T^k x + 1 = 3^(odd w) * q   (mod 2^m).
-/
namespace EndpointTable
open ShortcutSelection ZeroSum TableInv TableZsum

theorem endpoint_table (m : ℕ) (w : List Bool) (x : ℤ) (h : follows w x) :
    ∃ q : ℤ, (x + 1) + (tsum (w.length + m) w 0 0 : ℤ) = 2 ^ w.length * q ∧
      (Tn w.length x + 1) ≡ 3 ^ (odd w) * q [ZMOD 2 ^ m] := by
  set k := w.length with hk
  set S : ℤ := (tsum (k + m) w 0 0 : ℤ) with hS
  have hE := endpoint_zsum w x h
  have hT := tsum_zsum_top (k + m) w (by omega)
  -- 2^k * (T^k x + 1) = 3^B (x+1) + Z, Z = 3^B * S mod 2^(k+m)
  have h1 : (2 : ℤ) ^ k * (Tn k x + 1) ≡ 3 ^ odd w * ((x + 1) + S) [ZMOD 2 ^ (k + m)] := by
    rw [hE]
    have : (3 : ℤ) ^ odd w * (x + 1) + zsum w ≡ 3 ^ odd w * (x + 1) + 3 ^ odd w * S [ZMOD 2 ^ (k + m)] :=
      (Int.ModEq.refl _).add hT.symm
    calc _ ≡ _ [ZMOD 2 ^ (k + m)] := this
      _ = _ := by ring
  have hdvdN : (2 : ℤ) ^ k ∣ 2 ^ (k + m) := pow_dvd_pow 2 (by omega)
  have h2 : (2 : ℤ) ^ k * (Tn k x + 1) ≡ 3 ^ odd w * ((x + 1) + S) [ZMOD 2 ^ k] := h1.of_dvd hdvdN
  have h3 : (2 : ℤ) ^ k ∣ 3 ^ odd w * ((x + 1) + S) := by
    exact (Int.modEq_zero_iff_dvd.1 (h2.symm.trans (Int.modEq_zero_iff_dvd.2 (dvd_mul_right _ _))))
  have hcop : IsCoprime ((2 : ℤ) ^ k) (3 ^ odd w) := by
    apply IsCoprime.pow
    exact (by norm_num : IsCoprime (2 : ℤ) 3)
  obtain ⟨q, hq⟩ := hcop.dvd_of_dvd_mul_left h3
  refine ⟨q, hq, ?_⟩
  -- 2^k*(T+1) ≡ 3^B * 2^k q  mod 2^k * 2^m  => cancel 2^k
  have h4 : (2 : ℤ) ^ k * (Tn k x + 1) ≡ 2 ^ k * (3 ^ odd w * q) [ZMOD 2 ^ k * 2 ^ m] := by
    rw [← pow_add]
    refine h1.trans ?_
    have e : (3 : ℤ) ^ odd w * ((x + 1) + S) = 2 ^ k * (3 ^ odd w * q) := by rw [hq]; ring
    rw [e]
  have h5 := (Int.ModEq.mul_left_cancel_iff' (by positivity : (2 : ℤ) ^ k ≠ 0)).1 (by simpa [Int.ModEq, Int.emod_emod_of_dvd] using h4)
  exact h5

end EndpointTable

#print axioms EndpointTable.endpoint_table
