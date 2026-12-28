import Mathlib
import Certificate

/-!
Remaining arithmetic facts of a18-m24-parameters (facts 3 and 5) and the 48-bit prefilter.
  * ceil_shift of a value < 2^120 is <= 2^56; pm < 2^24 gives U(pm) * q < 2^80 <= 2^128 (no overflow in the target product);
  * the program casts to uint32 and reduces mod M = 2^24: (x mod 2^32) mod 2^24 = x mod 2^24;
  * the prefilter lo48 uses entries (A>>16) of the 64-bit table: (a / 2^s) / 2^16 = a / 2^(s+16), so it is the same certificate with g = 48.
-/
namespace CastBounds

theorem ceil_shift_le (x : ℕ) (hx : x < 2 ^ 120) : cdiv x (2 ^ 64) ≤ 2 ^ 56 := by
  rw [cdiv_le_iff (by positivity)]
  have : (2 : ℕ) ^ 64 * 2 ^ 56 = 2 ^ 120 := by norm_num
  omega

theorem product_fits (pm q : ℕ) (hpm : pm < 2 ^ 24) (hq : q ≤ 2 ^ 56) : pm * q < 2 ^ 80 := by
  have h1 : pm * q ≤ pm * 2 ^ 56 := Nat.mul_le_mul_left _ hq
  have h2 : pm * 2 ^ 56 < 2 ^ 24 * 2 ^ 56 := Nat.mul_lt_mul_of_pos_right hpm (by positivity)
  have : (2 : ℕ) ^ 24 * 2 ^ 56 = 2 ^ 80 := by norm_num
  omega

theorem cast32_mod (x : ℕ) : (x % 2 ^ 32) % 2 ^ 24 = x % 2 ^ 24 :=
  Nat.mod_mod_of_dvd x (pow_dvd_pow 2 (by norm_num))

theorem prefilter_scale (a s : ℕ) : (a / 2 ^ s) / 2 ^ 16 = a / 2 ^ (s + 16) := by
  rw [Nat.div_div_eq_div_mul, ← pow_add]

theorem lo_lt_2_120 (z lo E : ℕ) (hE : 2 * E = 3 ^ z + 1) (hz : z ≤ 20) (hlo : lo < 2 ^ 88 * E) : lo < 2 ^ 120 := by
  have h3 : 3 ^ z ≤ 3 ^ 20 := Nat.pow_le_pow_right (by norm_num) hz
  have hE' : E ≤ 1743392201 := by norm_num at h3; omega
  have : 2 ^ 88 * E ≤ 2 ^ 88 * 1743392201 := Nat.mul_le_mul_left _ hE'
  norm_num at this ⊢
  omega

end CastBounds

#print axioms CastBounds.ceil_shift_le
#print axioms CastBounds.product_fits
#print axioms CastBounds.cast32_mod
