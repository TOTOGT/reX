import Mathlib
import NonFullGenericBase

/-!
Split-out instance m = 16 (j = 15, k = 8203, label 10) of `CutFolded.not_pfull_gen_le`, for the memory-limited replay.
In `NonFullGeneric.lean` the same theorem `not_pfull_16_gen` is killed by the kernel for memory (rc=137, 7 GB machine) because
`by decide +kernel` on `∀ d < 8204, ...` / `∀ n ≤ 8203, ...` goes through the nested `Nat.decidableBallLT` instance.
Here the two bounded-quantifier hypotheses are reduced to `Bool` loops over `List.range` (`ordOK`, `fibOK`, with specs proved
from `List.all_eq_true`) and the third is the unchanged `decide +kernel` card bound. The statement is identical to
`not_pfull_16_gen`; this file is a replacement for replay, not a new mathematical claim.
-/
set_option maxRecDepth 100000
namespace CutFolded
open ShortcutSelection CountBound OneZero RecRank

def ordOK (j k : ℕ) : Bool := (List.range (k + 1)).all fun d => d == 0 || 3 ^ d % 2 ^ (j + 1) != 1
lemma ordOK_spec (j k : ℕ) (h : ordOK j k = true) : ∀ d < k + 1, 0 < d → 3 ^ d % 2 ^ (j + 1) ≠ 1 := by
  intro d hd hpos
  simp only [ordOK, List.all_eq_true, List.mem_range, Bool.or_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
  rcases h d hd with h | h
  · omega
  · exact h

def fibOK (j k l b : ℕ) : Bool :=
  (List.range (k + 1)).all fun n => 3 ^ n % 2 ^ j != 3 ^ l % 2 ^ j || n == b || n + 1 == k
lemma fibOK_spec (j k l b : ℕ) (h : fibOK j k l b = true) :
    ∀ n ≤ k, 3 ^ n % 2 ^ j = 3 ^ l % 2 ^ j → n = b ∨ n + 1 = k := by
  intro n hn he
  simp only [fibOK, List.all_eq_true, List.mem_range, Bool.or_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
  rcases h n (by omega) with (h | h) | h
  · exact absurd he h
  · exact Or.inl h
  · exact Or.inr h

theorem not_pfull_16_gen_split {k' : ℕ} (hk : k' ≤ 8203) : ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 15)),
      ((3 : ZMod (2 ^ 15)) ^ b, t) ∈ PpN (2 ^ (15 + 1)) (2 ^ 15) (pow_dvd_pow 2 (Nat.le_succ 15)) (keysAt k' (15 + 1))) :=
  not_pfull_gen_le 15 8203 10 10 59107 (by norm_num) (by norm_num) (by norm_num)
    (ordOK_spec 15 8203 (by decide +kernel)) (fibOK_spec 15 8203 10 10 (by decide +kernel)) (by decide +kernel) hk

end CutFolded
#print axioms CutFolded.not_pfull_16_gen_split
