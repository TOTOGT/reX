import Mathlib
import Coverage
import OrderThree
import RecRankBridge

/-!
# U8: unconditional projected-pair fullness at a sufficient depth

For m ≥ 8, k ≥ 2^(m-3) + 4*m - 3, every lower-level key belongs
to the actual projected complete-pair set `PpN` of `keysAt k m`.
Uses the existing middle-slope coverage theorem, not a new rank proof.
-/

namespace CutFolded
open ShortcutSelection RecRank

private lemma u8_capacity_aux (n : ℕ) : 2 * 2 ^ (n + 2) ≤ 3 ^ (n + 2) := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    change 2 * 2 ^ ((n + 2) + 1) ≤ 3 ^ ((n + 2) + 1)
    rw [pow_succ (2 : ℕ) (n + 2), pow_succ (3 : ℕ) (n + 2)]
    rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul ih (by decide : 2 ≤ 3)

private lemma u8_capacity (m : ℕ) (hm : 2 ≤ m) : 2 * 2 ^ m ≤ 3 ^ m := by
  have he : m - 2 + 2 = m := by omega
  simpa only [he] using u8_capacity_aux (m - 2)

/-- Every residue class modulo d has a representative in [m,m+d). -/
private lemma u8_interval (m b d : ℕ) (hd : 0 < d) :
    ∃ e : ℕ, m ≤ e ∧ e < m + d ∧ e % d = b % d := by
  have hm : m % d < d := Nat.mod_lt _ hd
  have hb : b % d < d := Nat.mod_lt _ hd
  by_cases h : m % d ≤ b % d
  · let r := b % d - m % d
    have hr : r < d := by dsimp [r]; omega
    refine ⟨m + r, by omega, by omega, ?_⟩
    rw [Nat.add_mod, Nat.mod_eq_of_lt hr]
    have he : m % d + r = b % d := by dsimp [r]; omega
    rw [he, Nat.mod_eq_of_lt hb]
  · let r := b % d + d - m % d
    have hr : r < d := by dsimp [r]; omega
    refine ⟨m + r, by omega, by omega, ?_⟩
    rw [Nat.add_mod, Nat.mod_eq_of_lt hr]
    have he : m % d + r = b % d + d := by dsimp [r]; omega
    rw [he, Nat.add_mod_right, Nat.mod_eq_of_lt hb]

/-- A covered actual odd-count class supplies any specified integer endpoint residue. -/
private lemma u8_key_mem
    (hcoverage : ∀ (m c b z : ℕ), 1 ≤ c → 2 * 2 ^ m ≤ 3 ^ c → c ≤ b →
      3 * c - 2 ≤ z → ∀ w : ℤ, ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (b + z) ∧
        odd (itin (b + z) s) = b ∧ (Tn (b + z) s - w) % (2 ^ m : ℤ) = 0)
    (m k e : ℕ) (hm : 2 ≤ m) (he : m ≤ e)
    (hk : e + (3 * m - 2) ≤ k) (w : ℤ) :
    ((3 : ZMod (2 ^ m)) ^ e, (w : ZMod (2 ^ m))) ∈ keysAt k m := by
  have hz : 3 * m - 2 ≤ k - e := by omega
  have hke : e + (k - e) = k := by omega
  obtain ⟨s, hs0, hs1, hso, hst⟩ :=
    hcoverage m m e (k - e) (by omega) (u8_capacity m hm) he hz w
  rw [hke] at hs1 hso hst
  have hcast : (Tn k s : ZMod (2 ^ m)) = (w : ZMod (2 ^ m)) := by
    have hdiv : (2 : ℤ) ^ m ∣ Tn k s - w := Int.dvd_of_emod_eq_zero hst
    apply (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).2
    push_cast
    simpa only [neg_sub] using (dvd_neg.mpr hdiv)
  unfold keysAt
  apply Finset.mem_image.mpr
  refine ⟨s, Finset.mem_Ico.mpr ⟨hs0, hs1⟩, ?_⟩
  simp only [keyN, hso, hcast]

/-- All projected lower-level power-of-three keys occur at the stated depth. -/
private theorem u8_projected_full_of_coverage
    (hcoverage : ∀ (m c b z : ℕ), 1 ≤ c → 2 * 2 ^ m ≤ 3 ^ c → c ≤ b →
      3 * c - 2 ≤ z → ∀ w : ℤ, ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (b + z) ∧
        odd (itin (b + z) s) = b ∧ (Tn (b + z) s - w) % (2 ^ m : ℤ) = 0)
    (m k : ℕ) (hm : 8 ≤ m)
    (hk : 2 ^ (m - 3) + 4 * m - 3 ≤ k) (b : ℕ) (t : ZMod (2 ^ (m - 1))) :
    ((3 : ZMod (2 ^ (m - 1))) ^ b, t) ∈
      PpN (2 ^ m) (2 ^ (m - 1)) (pow_dvd_pow 2 (by omega)) (keysAt k m) := by
  classical
  let d := 2 ^ (m - 3)
  have hd : 0 < d := by dsimp [d]; positivity
  obtain ⟨e, he0, he1, hemod⟩ := u8_interval m b d hd
  have horder : orderOf (3 : ZMod (2 ^ (m - 1))) = d := by
    rw [OrderThree.orderOf_three (m - 1) (by omega)]
    rw [show m - 1 - 2 = m - 3 by omega]
  have hp : (3 : ZMod (2 ^ (m - 1))) ^ e = 3 ^ b := by
    calc
      _ = 3 ^ (e % orderOf (3 : ZMod (2 ^ (m - 1)))) := (pow_mod_orderOf _ _).symm
      _ = 3 ^ (b % orderOf (3 : ZMod (2 ^ (m - 1)))) := by rw [horder, hemod]
      _ = _ := pow_mod_orderOf _ _
  have hdepth : e + (3 * m - 2) ≤ k := by
    change d + 4 * m - 3 ≤ k at hk
    omega
  let w : ℤ := t.val
  have hfirst := u8_key_mem hcoverage m k e (by omega) he0 hdepth w
  have hsecond := u8_key_mem hcoverage m k e (by omega) he0 hdepth (w + (2 ^ (m - 1) : ℕ))
  have hpair : ((3 : ZMod (2 ^ m)) ^ e,
      (w : ZMod (2 ^ m)) + ((2 ^ (m - 1) : ℕ) : ZMod (2 ^ m))) ∈ keysAt k m := by
    simpa only [Int.cast_add, Int.cast_natCast] using hsecond
  let f := ZMod.castHom (pow_dvd_pow 2 (show m - 1 ≤ m by omega)) (ZMod (2 ^ (m - 1)))
  have hf1 : f ((3 : ZMod (2 ^ m)) ^ e) = (3 : ZMod (2 ^ (m - 1))) ^ b := by
    rw [map_pow, map_ofNat, hp]
  have hf2 : f (w : ZMod (2 ^ m)) = t := by
    rw [map_intCast]
    dsimp [w]
    rw [Int.cast_natCast, ZMod.natCast_zmod_val]
  unfold PpN
  apply Finset.mem_image.mpr
  refine ⟨((3 : ZMod (2 ^ m)) ^ e, (w : ZMod (2 ^ m))), ?_, ?_⟩
  · exact Finset.mem_filter.mpr ⟨hfirst, hpair⟩
  · exact Prod.ext hf1 hf2

/-- The reviewed U8 sufficient depth, using the existing Coverage theorem. -/
theorem u8_projected_full (m k : ℕ) (hm : 8 ≤ m)
    (hk : 2 ^ (m - 3) + 4 * m - 3 ≤ k) (b : ℕ) (t : ZMod (2 ^ (m - 1))) :
    ((3 : ZMod (2 ^ (m - 1))) ^ b, t) ∈
      PpN (2 ^ m) (2 ^ (m - 1)) (pow_dvd_pow 2 (by omega)) (keysAt k m) :=
  u8_projected_full_of_coverage Coverage.coverage m k hm hk b t

end CutFolded

#print axioms CutFolded.u8_projected_full
