import Mathlib
import ConnectC
import UpperFull

/-!
Sandwich for the folded full-key threshold (m >= 4, d = 2^(m-2), c = cdef m = least j with 3^j >= 2^(m+1)):
  Full (d + 4c - 3) m   and   (Full k m -> d + c <= k).
Hence the least k with Full k m (it exists) lies in [d + c, d + 4c - 3].  Compiled consequences of
Threshold.lower_bound, Coverage.coverage, CDef.  The exact value (d + c + 1 conjecturally) is NOT claimed.
-/
namespace Sandwich
open Threshold

theorem sandwich (m : ℕ) (hm : 4 ≤ m) :
    Full (2 ^ (m - 2) + 4 * cdef m - 3) m ∧ ∀ k, Full k m → 2 ^ (m - 2) + cdef m ≤ k :=
  ⟨UpperFull.full_upper_cdef m (by have := ConnectC.cdef_lt_d m hm; omega),
   fun k hk => ConnectC.full_ge_d_add_c m k hm hk⟩

theorem threshold_exists (m : ℕ) (hm : 4 ≤ m) :
    ∃ k0, Full k0 m ∧ (∀ k, Full k m → k0 ≤ k) ∧ 2 ^ (m - 2) + cdef m ≤ k0 ∧
      k0 ≤ 2 ^ (m - 2) + 4 * cdef m - 3 := by
  classical
  have h := (sandwich m hm).1
  have hex : ∃ k, Full k m := ⟨_, h⟩
  refine ⟨Nat.find hex, Nat.find_spec hex, fun k hk => Nat.find_min' hex hk, ?_, Nat.find_min' hex h⟩
  exact (sandwich m hm).2 _ (Nat.find_spec hex)

#print axioms threshold_exists
