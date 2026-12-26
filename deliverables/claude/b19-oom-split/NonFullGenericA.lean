import Mathlib
import NonFullGenericBase
set_option maxRecDepth 100000
namespace CutFolded
open ShortcutSelection CountBound OneZero RecRank
/-- m = 11 (j = 10), k = 264, label 7: K(11) >= 265 on the P' route -/
theorem not_pfull_11_gen {k' : ℕ} (hk : k' ≤ 264) : ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 10)),
      ((3 : ZMod (2 ^ 10)) ^ b, t) ∈ PpN (2 ^ (10 + 1)) (2 ^ 10) (pow_dvd_pow 2 (Nat.le_succ 10)) (keysAt k' (10 + 1))) :=
  not_pfull_gen_le 10 264 7 7 2205 (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) hk
/-- m = 12 (j = 11), k = 521, label 8 -/
theorem not_pfull_12_gen {k' : ℕ} (hk : k' ≤ 521) : ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 11)),
      ((3 : ZMod (2 ^ 11)) ^ b, t) ∈ PpN (2 ^ (11 + 1)) (2 ^ 11) (pow_dvd_pow 2 (Nat.le_succ 11)) (keysAt k' (11 + 1))) :=
  not_pfull_gen_le 11 521 8 8 6587 (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) hk
/-- m = 13 (j = 12), k = 1033, label 8 -/
theorem not_pfull_13_gen {k' : ℕ} (hk : k' ≤ 1033) : ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 12)),
      ((3 : ZMod (2 ^ 12)) ^ b, t) ∈ PpN (2 ^ (12 + 1)) (2 ^ 12) (pow_dvd_pow 2 (Nat.le_succ 12)) (keysAt k' (12 + 1))) :=
  not_pfull_gen_le 12 1033 8 8 6587 (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) hk
/-- m = 14 (j = 13), k = 2058, label 9: NEW in Lean, K(14) >= 2059 on the P' route (counting) -/
theorem not_pfull_14_gen {k' : ℕ} (hk : k' ≤ 2058) : ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 13)),
      ((3 : ZMod (2 ^ 13)) ^ b, t) ∈ PpN (2 ^ (13 + 1)) (2 ^ 13) (pow_dvd_pow 2 (Nat.le_succ 13)) (keysAt k' (13 + 1))) :=
  not_pfull_gen_le 13 2058 9 9 19722 (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) hk

end CutFolded
#print axioms CutFolded.not_pfull_11_gen
#print axioms CutFolded.not_pfull_12_gen
#print axioms CutFolded.not_pfull_13_gen
#print axioms CutFolded.not_pfull_14_gen
