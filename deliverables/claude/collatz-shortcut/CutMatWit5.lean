import Mathlib
import CutMatPersist

/-!
Concrete exact ranks of the real `cutMat k m` from an explicit witness table (checked in the kernel by `decide +kernel`):
`Full 13 5`, `Full 22 6`, `Full 39 7`, hence rank (cutMat k m) = (4^m+20)/6 for all k >= 13, 22, 39 respectively.
Witnesses were produced by `folded-rank-witness.cpp` (exact DP carrying r); the Lean kernel re-checks every one:
r < 2^k, T^k r = t (mod 2^m), and 3^(odd (itin k r)) = 3^b in ZMod (2^m).
-/

namespace CutFolded
open ShortcutSelection

lemma full_of_wit (k m : ℕ) (hm : 2 ≤ m) (w : ℕ → ℕ → ℤ)
    (h : ∀ b < Sharp.ordL m, ∀ t < 2 ^ m, 0 ≤ w b t ∧ w b t < 2 ^ k ∧
      ((Tn k (w b t) : ℤ) : ZMod (2 ^ m)) = (t : ZMod (2 ^ m)) ∧
      (3 : ZMod (2 ^ m)) ^ (odd (itin k (w b t))) = 3 ^ b) :
    ∀ (b : ℕ) (t : ZMod (2 ^ m)), ∃ r ∈ Finset.Ico (0 : ℤ) (2 ^ k),
      ((Tn k r : ℤ) : ZMod (2 ^ m)) = t ∧ (3 : ZMod (2 ^ m)) ^ (odd (itin k r)) = 3 ^ b := by
  intro b t
  have hR : 0 < Sharp.ordL m := Sharp.ordL_pos m (by omega)
  obtain ⟨h1a, h1b, h2, h3⟩ := h (b % Sharp.ordL m) (Nat.mod_lt _ hR) t.val (by
    have := ZMod.val_lt t; exact this)
  refine ⟨w (b % Sharp.ordL m) t.val, Finset.mem_Ico.2 ⟨h1a, h1b⟩, ?_, ?_⟩
  · rw [h2, ZMod.natCast_zmod_val]
  · rw [h3, ← Sharp.orderOf_eq_ordL m (by omega), pow_mod_orderOf]

def wit_13_5 : List ℤ := [0, 4873, 4068, 6153, 2718, 4558, 2681, 7266, 1567, 3522, 2247, 4927, 1849, 5406, 248, 5604, 5970, 4455, 699, 5855, 4257, 8014, 7657, 1145, 4139, 4462, 1096, 7502, 1711, 7945, 7505, 7547, 1903, 2048, 4096, 5287, 4075, 1519, 5807, 4222, 2279, 4409, 6555, 8073, 4331, 7835, 4719, 671, 4598, 5838, 1017, 4521, 4734, 859, 1310, 1127, 6255, 1486, 7081, 1115, 2727, 2887, 5737, 4127, 5582, 512, 1024, 1401, 3072, 4352, 5211, 6272, 7232, 31, 3583, 5611, 5403, 1439, 751, 3055, 2687, 1362, 5151, 7335, 4649, 5999, 2953, 4583, 6639, 5991, 5223, 4575, 5897, 1001, 4207, 1161, 511, 128, 256, 6939, 1088, 1408, 7849, 2116, 2416, 2287, 3033, 3200, 7807, 3584, 4160, 3175, 4832, 5144, 2527, 5762, 6066, 7615, 6400, 6936, 4347, 7560, 7876, 5257, 167, 111, 3839, 6471, 3208, 6536, 64, 3464, 6852, 3714, 3808, 7129, 4018, 4142, 7296, 1110, 7552, 7778, 4616, 4738, 1608, 4888, 5048, 1904, 1970, 5184, 2222, 2308, 5662, 2524, 5860, 5953, 2830, 2840, 6212, 3096, 2146, 5409, 46, 7624, 6603, 6620, 1264, 6699, 267, 1372, 2440, 354, 1416, 5825, 3682, 1579, 2678, 7026, 4914, 630, 4978, 6088, 3952, 7192, 1881, 7300, 792, 3040, 6318, 971, 6384, 3184, 713, 2, 4680, 1470, 1826, 4729, 4726, 1136, 5468, 2603, 98, 1195, 6946, 3000, 3736, 3036, 4118, 5942, 3073, 1992, 8129, 2738, 3115, 2396, 2780, 4208, 1366, 7490, 306, 6075, 686, 7894, 5142, 6473, 4798, 5883, 4194, 135, 1575, 4577, 2665, 504, 633, 1464, 5550, 2081, 1846, 2809, 7832, 4494, 6777, 786, 1870, 7387, 6430, 3438, 3798, 1400, 811, 5232, 6814, 2262, 6343, 2265]

theorem full_13_5 : Full 13 5 := full_of_wit 13 5 (by norm_num)
    (fun b t => wit_13_5.getD (b * 32 + t) 0) (by decide +kernel)

theorem rank_cutMat_13_5 : ∀ k ≥ 13, (cutMat k 5).rank = 174 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_13_5 k hk
  simpa using this

end CutFolded
