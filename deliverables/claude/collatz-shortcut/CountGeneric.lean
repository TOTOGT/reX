import Mathlib
import CountBound
import SharpLower
import Mod3Lemma
import PfullGeneric

/-!
# Generic counting step for the P' non-fullness (replaces Label7B7/Label7Final, Label8, Label9 per-m copies)

For a level `j`, depth `k`, label `l` whose real odd counts `n <= k` are only `b` (small) and `k-1`, and a bound `Bd` with
`Tn k r < Bd` whenever `r < 2^k` has exactly `b` odd steps (and `3 ∤ Tn`), the number of admissible pair classes plus `k`
is `< 2^j` implies a class `t` that cannot be a P' pair.  Combined with `not_pfull_of_missing` this gives non-fullness.
-/

set_option maxRecDepth 100000
namespace CutFolded
open ShortcutSelection CountBound OneZero RecRank

theorem tn_gen {k b Bd : ℕ} {r : ℤ} (h1 : r < 2 ^ k) (hr0 : 0 ≤ r) (hb : odd (itin k r) = b) (hb1 : 1 ≤ b)
    (hBd : 3 ^ b * 2 ^ b + 3 ^ b ≤ Bd * 2 ^ b) :
    ∃ v : ℕ, Tn k r = (v : ℤ) ∧ v < Bd ∧ ¬ 3 ∣ v := by
  have hlt : Tn k r < (Bd : ℤ) := Tn_lt_of_count h1 hr0 hb (by exact_mod_cast hBd)
  have hnn : 0 ≤ Tn k r := Tn_nonneg k r hr0
  have h3 : ¬ (3 : ℤ) ∣ Tn k r := Tn_not_dvd_three k r (by omega)
  refine ⟨(Tn k r).toNat, by omega, by omega, ?_⟩
  intro h
  apply h3
  have : ((3 : ℕ) : ℤ) ∣ (((Tn k r).toNat : ℕ) : ℤ) := Int.natCast_dvd_natCast.mpr h
  rwa [show (((Tn k r).toNat : ℕ) : ℤ) = Tn k r by omega] at this

def okG (M2 Bd u : ℕ) : Bool := (u < Bd && u % 3 != 0) || (u + M2 < Bd && (u + M2) % 3 != 0)

def classesG (j Bd : ℕ) : Finset ℕ :=
  (Finset.range (2 ^ j)).filter (fun t => okG (2 ^ (j + 1)) Bd t && okG (2 ^ (j + 1)) Bd (t + 2 ^ j))

lemma okG_of {M2 Bd v u : ℕ} (hv : v < Bd) (h3 : ¬ 3 ∣ v) (hu : v % M2 = u) (hM : Bd ≤ 2 * M2) (hM0 : 0 < M2) :
    okG M2 Bd u = true := by
  unfold okG
  have hd : v = u ∨ v = u + M2 := by
    have h1 := Nat.mod_add_div v M2
    have h2 : v / M2 < 2 := (Nat.div_lt_iff_lt_mul hM0).2 (by omega)
    have h3 : v % M2 < M2 := Nat.mod_lt _ hM0
    interval_cases hq : v / M2
    · left; omega
    · right; omega
  rcases hd with h | h
  · subst h; simp; left; exact ⟨hv, by omega⟩
  · subst h; simp; right; exact ⟨hv, by omega⟩


lemma mod_split (M x t : ℤ) (hM : 0 < M) (ht0 : 0 ≤ t) (ht1 : t < M) (hx : x % M = t) :
    x % (2 * M) = t ∨ x % (2 * M) = t + M := by
  have ha0 : 0 ≤ x % (2 * M) := Int.emod_nonneg _ (by omega)
  have ha1 : x % (2 * M) < 2 * M := Int.emod_lt_of_pos _ (by omega)
  have hmod : x % (2 * M) % M = t := by
    rw [Int.emod_emod_of_dvd _ (Dvd.intro_left 2 rfl)]; exact hx
  have hq0 : 0 ≤ x % (2 * M) / M := Int.ediv_nonneg ha0 hM.le
  have hq2 : x % (2 * M) / M < 2 := Int.ediv_lt_of_lt_mul hM (by linarith)
  have hdec := Int.emod_add_mul_ediv (x % (2 * M)) M
  rw [hmod] at hdec
  have : x % (2 * M) / M = 0 ∨ x % (2 * M) / M = 1 := by omega
  rcases this with h | h
  · left; rw [h] at hdec; linarith
  · right; rw [h] at hdec; linarith

/-- residues mod `2^(j+1)` of the endpoints of the one-even-step fibre -/
noncomputable def endRes (j k : ℕ) : Finset ℕ := (S1 k).image (fun s => (Tn k s % 2 ^ (j + 1)).toNat)

noncomputable def pairRes (j k : ℕ) : Finset ℕ :=
  (Finset.range (2 ^ j)).filter (fun t => t ∈ endRes j k ∧ t + 2 ^ j ∈ endRes j k)

lemma endRes_card (j k : ℕ) : (endRes j k).card ≤ k := le_trans Finset.card_image_le (S1_card k)

lemma pairRes_card (j k : ℕ) : 2 * (pairRes j k).card ≤ k := by
  classical
  have hdis : Disjoint (pairRes j k) ((pairRes j k).image (fun t => t + 2 ^ j)) := by
    rw [Finset.disjoint_left]
    intro x hx hx'
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx'
    have := Finset.mem_range.mp (Finset.mem_filter.mp hy).1
    have := Finset.mem_range.mp (Finset.mem_filter.mp hx).1
    omega
  have hsub : pairRes j k ∪ (pairRes j k).image (fun t => t + 2 ^ j) ⊆ endRes j k := by
    intro x hx
    rcases Finset.mem_union.mp hx with h | h
    · exact (Finset.mem_filter.mp h).2.1
    · obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp h
      exact (Finset.mem_filter.mp hy).2.2
  have h1 := Finset.card_le_card hsub
  rw [Finset.card_union_of_disjoint hdis, Finset.card_image_of_injective _ (fun a b h => by simpa using h)] at h1
  have := endRes_card j k
  omega

theorem pair_in {j k b l Bd : ℕ} (hb1 : 1 ≤ b) (hBd : 3 ^ b * 2 ^ b + 3 ^ b ≤ Bd * 2 ^ b) (hBd2 : Bd ≤ 2 * 2 ^ (j + 1))
    (hfib : ∀ n ≤ k, 3 ^ n % 2 ^ j = 3 ^ l % 2 ^ j → n = b ∨ n + 1 = k) {t : ℕ} (ht : t < 2 ^ j)
    {r r' : ℤ} (h0 : 0 ≤ r) (h1 : r < 2 ^ k) (h0' : 0 ≤ r') (h1' : r' < 2 ^ k)
    (hl : 3 ^ odd (itin k r) % 2 ^ j = 3 ^ l % 2 ^ j) (hodd : odd (itin k r') = odd (itin k r))
    (e2 : Tn k r % 2 ^ (j + 1) = (t : ℤ)) (e3 : Tn k r' % 2 ^ (j + 1) = (t : ℤ) + 2 ^ j) :
    t ∈ classesG j Bd ∪ pairRes j k := by
  have hle : odd (itin k r) ≤ k := by simpa [itin_length] using odd_le' (itin k r)
  rcases hfib _ hle hl with hb | hb
  · apply Finset.mem_union_left
    unfold classesG
    rw [Finset.mem_filter, Bool.and_eq_true]
    obtain ⟨v, hv, hv1, hv2⟩ := tn_gen h1 h0 hb hb1 hBd
    obtain ⟨w, hw, hw1, hw2⟩ := tn_gen h1' h0' (by rw [hodd]; exact hb) hb1 hBd
    have hv' : v % 2 ^ (j + 1) = t := by
      have : ((v % 2 ^ (j + 1) : ℕ) : ℤ) = (t : ℤ) := by push_cast; rw [← hv]; exact e2
      exact_mod_cast this
    have hw' : w % 2 ^ (j + 1) = t + 2 ^ j := by
      have : ((w % 2 ^ (j + 1) : ℕ) : ℤ) = ((t + 2 ^ j : ℕ) : ℤ) := by push_cast; rw [← hw]; exact e3
      exact_mod_cast this
    have hM0 : 0 < 2 ^ (j + 1) := by positivity
    exact ⟨Finset.mem_range.mpr ht, okG_of hv1 hv2 hv' hBd2 hM0, okG_of hw1 hw2 hw' hBd2 hM0⟩
  · apply Finset.mem_union_right
    have hr : r ∈ S1 k := by
      simp only [S1, Finset.mem_filter, Finset.mem_Ico]; exact ⟨⟨h0, h1⟩, by omega⟩
    have hr' : r' ∈ S1 k := by
      simp only [S1, Finset.mem_filter, Finset.mem_Ico]; exact ⟨⟨h0', h1'⟩, by omega⟩
    unfold pairRes
    rw [Finset.mem_filter]
    refine ⟨Finset.mem_range.mpr ht, ?_, ?_⟩
    · unfold endRes; simp only [Finset.mem_image]; exact ⟨r, hr, by rw [e2]; simp⟩
    · unfold endRes; simp only [Finset.mem_image]
      refine ⟨r', hr', ?_⟩
      rw [e3, show ((t : ℤ) + 2 ^ j) = ((t + 2 ^ j : ℕ) : ℤ) by push_cast; ring, Int.toNat_natCast]

theorem missing_gen (j k b l Bd : ℕ) (hb1 : 1 ≤ b) (hBd : 3 ^ b * 2 ^ b + 3 ^ b ≤ Bd * 2 ^ b)
    (hBd2 : Bd ≤ 2 * 2 ^ (j + 1))
    (hfib : ∀ n ≤ k, 3 ^ n % 2 ^ j = 3 ^ l % 2 ^ j → n = b ∨ n + 1 = k)
    (hcount : (classesG j Bd).card + k / 2 < 2 ^ j) :
    ∃ t : ℤ, 0 ≤ t ∧ t < 2 ^ j ∧ ∀ r r' : ℤ, 0 ≤ r → r < 2 ^ k → 0 ≤ r' → r' < 2 ^ k →
      3 ^ odd (itin k r) % 2 ^ j = 3 ^ l % 2 ^ j → odd (itin k r') = odd (itin k r) →
      Tn k r % 2 ^ j = t → Tn k r' % 2 ^ j = t → Tn k r % 2 ^ (j + 1) = Tn k r' % 2 ^ (j + 1) := by
  classical
  have hB : (pairRes j k).card ≤ k / 2 := by have := pairRes_card j k; omega
  have hU : (classesG j Bd ∪ pairRes j k).card < (Finset.range (2 ^ j)).card := by
    have := Finset.card_union_le (classesG j Bd) (pairRes j k)
    simp only [Finset.card_range]; omega
  obtain ⟨t, ht, htU⟩ : ∃ t ∈ Finset.range (2 ^ j), t ∉ classesG j Bd ∪ pairRes j k := by
    by_contra h
    push Not at h
    exact absurd (Finset.card_le_card (fun t ht => h t ht)) (by omega)
  have htlt := Finset.mem_range.mp ht
  refine ⟨(t : ℤ), by positivity, by exact_mod_cast htlt, ?_⟩
  intro r r' h0 h1 h0' h1' hl hodd e1 e3
  by_contra hne
  have hpos : (0 : ℤ) < 2 ^ j := by positivity
  have hs : (2 : ℤ) ^ (j + 1) = 2 * 2 ^ j := by ring
  have hx := mod_split (2 ^ j) _ (t : ℤ) hpos (by positivity) (by exact_mod_cast htlt) e1
  have hy := mod_split (2 ^ j) _ (t : ℤ) hpos (by positivity) (by exact_mod_cast htlt) e3
  rw [← hs] at hx hy
  have hlt : 3 ^ odd (itin k r') % 2 ^ j = 3 ^ l % 2 ^ j := by rw [hodd]; exact hl
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact hne (by rw [hx, hy])
  · exact htU (pair_in hb1 hBd hBd2 hfib htlt h0 h1 h0' h1' hl hodd hx hy)
  · exact htU (pair_in hb1 hBd hBd2 hfib htlt h0' h1' h0 h1 hlt hodd.symm hy hx)
  · exact hne (by rw [hx, hy])

end CutFolded
