import Mathlib
import Label7Link
import CutMatMono

/-!
# Persistence: P' fullness at level j = 10 (m = 11) fails for every k <= 264

`keysAt k m ⊆ keysAt (k+1) m` (start `2r` at level k+1 has the key of `r` at level k) and `PpN` is monotone in its key set,
so the failure at k = 264 (`not_pfull_11_264`) propagates down to all k <= 264: K(11) >= 265 in the Lean sense of the
hypothesis of `rank_cutMat_eq_of_full`.
-/

namespace CutFolded
open ShortcutSelection RecRank

lemma keysAt_mono (k m : ℕ) : keysAt k m ⊆ keysAt (k + 1) m := by
  intro x hx
  simp only [keysAt, Finset.mem_image, Finset.mem_Ico] at hx ⊢
  obtain ⟨r, ⟨h0, h1⟩, rfl⟩ := hx
  refine ⟨2 * r, ⟨by omega, by rw [pow_succ]; omega⟩, ?_⟩
  simp only [keyN, itin_two_mul, Tn_two_mul]
  simp [odd]

lemma keysAt_mono_le {k k' : ℕ} (h : k ≤ k') (m : ℕ) : keysAt k m ⊆ keysAt k' m := by
  induction h with
  | refl => exact Finset.Subset.refl _
  | step _ ih => exact ih.trans (keysAt_mono _ m)

lemma PpN_mono {n h : ℕ} [NeZero h] (hd : h ∣ n) {S S' : Finset (ZMod n × ZMod n)} (hS : S ⊆ S') :
    PpN n h hd S ⊆ PpN n h hd S' := by
  classical
  intro x hx
  simp only [PpN, Finset.mem_image, Finset.mem_filter] at hx ⊢
  obtain ⟨y, ⟨hy1, hy2⟩, rfl⟩ := hx
  exact ⟨y, ⟨hS hy1, hS hy2⟩, rfl⟩

theorem not_pfull_11_le {k : ℕ} (hk : k ≤ 264) :
    ¬ (∀ (b : ℕ) (t : ZMod (2 ^ 10)),
      ((3 : ZMod (2 ^ 10)) ^ b, t) ∈ PpN (2 ^ (10 + 1)) (2 ^ 10) (pow_dvd_pow 2 (Nat.le_succ 10)) (keysAt k (10 + 1))) := by
  intro hfull
  apply not_pfull_11_264
  intro b t
  exact PpN_mono _ (keysAt_mono_le hk (10 + 1)) (hfull b t)

end CutFolded
#print axioms CutFolded.not_pfull_11_le
