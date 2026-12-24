import Mathlib
import SharpLower
import Mod3Lemma

/-!
# P' label 7 at m=11, fibre b=7 (half of the K(11) >= 265 counting argument)

For `r < 2^k` whose itinerary has exactly 7 odd steps, `Tn k r` is a natural number `<= 2204` not divisible by 3.
Hence the pair classes `t mod 1024` (some endpoint `= t`, some endpoint `= t + 1024` mod 2048, both from 7-odd-step itineraries)
number exactly 394.  The other half (fibre b=263, at most 264 itineraries at k=264) is NOT formalized here.
-/

namespace CutFolded
open ShortcutSelection

theorem tn_b7 {k : ℕ} {r : ℤ} (h1 : r < 2 ^ k) (hr0 : 0 ≤ r) (hb : odd (itin k r) = 7) :
    ∃ v : ℕ, Tn k r = (v : ℤ) ∧ v < 2205 ∧ ¬ 3 ∣ v := by
  have hlt : Tn k r < 2205 := Tn_lt_of_count h1 hr0 hb (by norm_num)
  have hnn : 0 ≤ Tn k r := Tn_nonneg k r hr0
  have h3 : ¬ (3 : ℤ) ∣ Tn k r := Tn_not_dvd_three k r (by omega)
  refine ⟨(Tn k r).toNat, by omega, by omega, ?_⟩
  intro h
  apply h3
  have : ((3 : ℕ) : ℤ) ∣ (((Tn k r).toNat : ℕ) : ℤ) := Int.natCast_dvd_natCast.mpr h
  rwa [show (((Tn k r).toNat : ℕ) : ℤ) = Tn k r by omega] at this

/-- residues mod 2048 of admissible b=7 endpoints (closed form: v = u, or v = u+2048 <= 2204) -/
def okRes (u : ℕ) : Bool := (u % 3 != 0) || (u + 2048 < 2205 && (u + 2048) % 3 != 0)

/-- classes `t mod 1024` for which both `t` and `t+1024` (mod 2048) are residues of admissible b=7 endpoints -/
def b7Classes : Finset ℕ := (Finset.range 1024).filter (fun t => okRes t && okRes (t + 1024))

theorem b7Classes_card : b7Classes.card = 394 := by
  unfold b7Classes okRes; decide +kernel

lemma okRes_of {v u : ℕ} (hv : v < 2205) (h3 : ¬ 3 ∣ v) (hu : v % 2048 = u) : okRes u = true := by
  unfold okRes
  have : v = u ∨ v = u + 2048 := by omega
  rcases this with h | h
  · subst h; simp; omega
  · subst h; simp; right; omega

theorem pair_b7 {k : ℕ} {r r' : ℤ} (h1 : r < 2 ^ k) (h0 : 0 ≤ r) (h1' : r' < 2 ^ k) (h0' : 0 ≤ r')
    (hb : odd (itin k r) = 7) (hb' : odd (itin k r') = 7) {t : ℕ} (ht : t < 1024)
    (e : Tn k r % 2048 = t) (e' : Tn k r' % 2048 = t + 1024) : t ∈ b7Classes := by
  obtain ⟨v, hv, hv1, hv2⟩ := tn_b7 h1 h0 hb
  obtain ⟨w, hw, hw1, hw2⟩ := tn_b7 h1' h0' hb'
  unfold b7Classes
  rw [Finset.mem_filter, Bool.and_eq_true]
  refine ⟨Finset.mem_range.mpr ht, okRes_of hv1 hv2 ?_, okRes_of hw1 hw2 ?_⟩
  · rw [hv] at e; omega
  · rw [hw] at e'; omega

end CutFolded
#print axioms CutFolded.pair_b7
#print axioms CutFolded.b7Classes_card
