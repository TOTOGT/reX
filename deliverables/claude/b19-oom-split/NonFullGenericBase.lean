import Mathlib
import CountGeneric
import Label7Persist

/-!
Memory-limited replay split of `NonFullGeneric.lean`: this file holds only `pow3_inj_of_ord` and `not_pfull_gen_le` (verbatim copies).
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


end CutFolded
