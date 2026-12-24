import Mathlib
import CountGeneric
import Label7Persist

/-!
# One theorem for the P' non-fullness counting bound (Lean), and its instances m = 11..14

`not_pfull_gen_le`: for level `j`, depth `k`, label `l`, small odd count `b >= 1` with endpoint bound `Bd`, if 3 has order
`> k` mod `2^(j+1)` (checked by `ord`), the only odd counts `n <= k` with `3^n = 3^l (mod 2^j)` are `b` and `k-1`, and
`#classesG j Bd + k/2 < 2^j`, then for every `k' <= k` the P' hypothesis of `rank_cutMat_eq_of_full` at level `j` fails.
-/

set_option maxRecDepth 100000
namespace CutFolded
open ShortcutSelection CountBound OneZero RecRank

lemma pow3_inj_of_ord (j k : ℕ) (ord : ∀ d < k + 1, 0 < d → 3 ^ d % 2 ^ (j + 1) ≠ 1) :
    ∀ b < k + 1, ∀ b' < k + 1, 3 ^ b % 2 ^ (j + 1) = 3 ^ b' % 2 ^ (j + 1) → b = b' := by
  have key : ∀ b d, 0 < d → d < k + 1 → 3 ^ b % 2 ^ (j + 1) = 3 ^ (b + d) % 2 ^ (j + 1) → False := by
    intro b d hd hd2 h
    have hc : Nat.gcd (2 ^ (j + 1)) (3 ^ b) = 1 := Nat.Coprime.pow _ _ (by norm_num)
    have h1 : 3 ^ b * 1 ≡ 3 ^ b * 3 ^ d [MOD 2 ^ (j + 1)] := by
      rw [← pow_add]; simpa [Nat.ModEq] using h
    have h2 := Nat.ModEq.cancel_left_of_coprime hc h1
    exact ord d hd2 hd (by simpa [Nat.ModEq] using h2.symm)
  intro b hb b' hb' h
  by_contra ne
  rcases lt_or_gt_of_ne ne with h1 | h1
  · obtain ⟨d, rfl⟩ : ∃ d, b' = b + d := ⟨b' - b, by omega⟩
    exact key b d (by omega) (by omega) h
  · obtain ⟨d, rfl⟩ : ∃ d, b = b' + d := ⟨b - b', by omega⟩
    exact key b' d (by omega) (by omega) h.symm

theorem not_pfull_gen_le (j k l b Bd : ℕ) (hb1 : 1 ≤ b) (hBd : 3 ^ b * 2 ^ b + 3 ^ b ≤ Bd * 2 ^ b)
    (hBd2 : Bd ≤ 2 * 2 ^ (j + 1))
    (ord : ∀ d < k + 1, 0 < d → 3 ^ d % 2 ^ (j + 1) ≠ 1)
    (hfib : ∀ n ≤ k, 3 ^ n % 2 ^ j = 3 ^ l % 2 ^ j → n = b ∨ n + 1 = k)
    (hcount : (classesG j Bd).card + k / 2 < 2 ^ j) {k' : ℕ} (hk : k' ≤ k) :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ j)),
      ((3 : ZMod (2 ^ j)) ^ b, t) ∈ PpN (2 ^ (j + 1)) (2 ^ j) (pow_dvd_pow 2 (Nat.le_succ j)) (keysAt k' (j + 1))) := by
  intro hfull
  obtain ⟨t, ht0, ht1, hm⟩ := missing_gen j k b l Bd hb1 hBd hBd2 hfib hcount
  apply not_pfull_of_missing j k l t ht0 ht1 (pow3_inj_of_ord j k ord) hm
  intro b' t'
  exact PpN_mono _ (keysAt_mono_le hk (j + 1)) (hfull b' t')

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

/-- m = 15 (j = 14), k = 4107, label 10: NEW in Lean, K(15) >= 4108 on the P' route (needs the k/2 pairing bound) -/
theorem not_pfull_15_gen {k' : ℕ} (hk : k' ≤ 4107) : ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 14)),
      ((3 : ZMod (2 ^ 14)) ^ b, t) ∈ PpN (2 ^ (14 + 1)) (2 ^ 14) (pow_dvd_pow 2 (Nat.le_succ 14)) (keysAt k' (14 + 1))) :=
  not_pfull_gen_le 14 4107 10 10 59107 (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) hk

/-- m = 16 (j = 15), k = 8203, label 10: NEW in Lean, K(16) >= 8204 on the P' route -/
theorem not_pfull_16_gen {k' : ℕ} (hk : k' ≤ 8203) : ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 15)),
      ((3 : ZMod (2 ^ 15)) ^ b, t) ∈ PpN (2 ^ (15 + 1)) (2 ^ 15) (pow_dvd_pow 2 (Nat.le_succ 15)) (keysAt k' (15 + 1))) :=
  not_pfull_gen_le 15 8203 10 10 59107 (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) hk

end CutFolded
#print axioms CutFolded.not_pfull_15_gen
#print axioms CutFolded.not_pfull_16_gen
#print axioms CutFolded.not_pfull_gen_le
#print axioms CutFolded.not_pfull_11_gen
#print axioms CutFolded.not_pfull_12_gen
#print axioms CutFolded.not_pfull_13_gen
#print axioms CutFolded.not_pfull_14_gen
