import Mathlib
import NonFullGenericBase
set_option maxRecDepth 100000
namespace CutFolded
open ShortcutSelection CountBound OneZero RecRank
/-- m = 15 (j = 14), k = 4107, label 10: NEW in Lean, K(15) >= 4108 on the P' route (needs the k/2 pairing bound) -/
theorem not_pfull_15_gen {k' : ℕ} (hk : k' ≤ 4107) : ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 14)),
      ((3 : ZMod (2 ^ 14)) ^ b, t) ∈ PpN (2 ^ (14 + 1)) (2 ^ 14) (pow_dvd_pow 2 (Nat.le_succ 14)) (keysAt k' (14 + 1))) :=
  not_pfull_gen_le 14 4107 10 10 59107 (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) hk

end CutFolded
#print axioms CutFolded.not_pfull_15_gen
