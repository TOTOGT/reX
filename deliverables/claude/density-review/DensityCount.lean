import Mathlib

/-!
Counting arithmetic of `lower-density.md` (ChatGPT, m22 density certificate), formalized.
`hit M P` = the set of residues mod `M` met by `{v < P : 3 ∤ v}`.  Both closed forms for the number of
missed residues `L = M - |hit|` are proved, for `3 ∣ P`:
* `P ≤ M`       : `|hit M P| = 2 P/3`, so `L = M - 2P/3`;
* `M < P < 2M`, `3 ∤ M` : `L = (M-1)/3 + M/3 + 1 - P/3`.
Only this counting step is formalized, not the pigeonhole/endpoint premises of the note.
-/
namespace DensityCount

def hit (M P : ℕ) : Finset ℕ := ((Finset.range P).filter (fun v => ¬ 3 ∣ v)).image (· % M)

lemma card_nonmult (q : ℕ) : ((Finset.range (3 * q)).filter (fun v => ¬ 3 ∣ v)).card = 2 * q := by
  induction q with
  | zero => simp
  | succ n ih =>
    have h : Finset.range (3 * (n + 1)) = insert (3 * n + 2) (insert (3 * n + 1) (insert (3 * n) (Finset.range (3 * n)))) := by
      ext x; simp only [Finset.mem_range, Finset.mem_insert]; omega
    have h0 : ¬ ¬ 3 ∣ 3 * n := by simp
    have h1 : ¬ 3 ∣ 3 * n + 1 := by omega
    have h2 : ¬ 3 ∣ 3 * n + 2 := by omega
    have n1 : (3 * n + 1) ∉ (Finset.range (3 * n)).filter (fun v => ¬ 3 ∣ v) := by
      simp only [Finset.mem_filter, Finset.mem_range]; omega
    have n2 : (3 * n + 2) ∉ insert (3 * n + 1) ((Finset.range (3 * n)).filter (fun v => ¬ 3 ∣ v)) := by
      simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_range]; omega
    rw [h, Finset.filter_insert, Finset.filter_insert, Finset.filter_insert]
    rw [if_pos h2, if_pos h1, if_neg h0, Finset.card_insert_of_notMem n2, Finset.card_insert_of_notMem n1, ih]
    ring

theorem card_hit_le (M q : ℕ) (h : 3 * q ≤ M) : (hit M (3 * q)).card = 2 * q := by
  unfold hit
  rw [Finset.card_image_of_injOn, card_nonmult]
  intro x hx y hy hxy
  simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq] at hx hy
  simp only at hxy
  rw [Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at hxy
  exact hxy

/-- number of missed residues, case `P ≤ M`: `L = M - 2P/3`. -/
theorem missed_le (M q : ℕ) (h : 3 * q ≤ M) :
    M - (hit M (3 * q)).card = M - 2 * q := by
  rw [card_hit_le M q h]

lemma mem_hit (M P r : ℕ) : r ∈ hit M P ↔ ∃ v, (v < P ∧ ¬ 3 ∣ v) ∧ v % M = r := by
  unfold hit
  simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_range]

/-- case `M < P < 2M`, `3 ∤ M`: the missed residues are the multiples `r` of 3 below `M` with `P ≤ r + M`. -/
theorem missed_set (M q : ℕ) (hM : ¬ 3 ∣ M) (h1 : M < 3 * q) (h2 : 3 * q < 2 * M) :
    (Finset.range M).filter (fun r => r ∉ hit M (3 * q)) =
      (Finset.range M).filter (fun r => 3 ∣ r ∧ 3 * q ≤ r + M) := by
  ext r
  rw [Finset.mem_filter, Finset.mem_filter, Finset.mem_range, mem_hit]
  constructor
  · rintro ⟨hr, hn⟩
    have hd : 3 ∣ r := by
      by_contra hd
      exact hn ⟨r, ⟨by omega, hd⟩, Nat.mod_eq_of_lt hr⟩
    refine ⟨hr, hd, ?_⟩
    by_contra hlt
    have hmod : (r + M) % M = r := by rw [Nat.add_mod_right]; exact Nat.mod_eq_of_lt hr
    exact hn ⟨r + M, ⟨by omega, by omega⟩, hmod⟩
  · rintro ⟨hr, hd, hge⟩
    refine ⟨hr, ?_⟩
    rintro ⟨v, ⟨hv, hnd⟩, hvr⟩
    have hlt : v / M < 2 := by
      rw [Nat.div_lt_iff_lt_mul (by omega)]; omega
    have hmd := Nat.mod_add_div v M
    generalize v / M = w at hlt hmd
    rw [hvr] at hmd
    interval_cases w <;> omega

theorem missed_card (M q : ℕ) (hM : ¬ 3 ∣ M) (h1 : M < 3 * q) (h2 : 3 * q < 2 * M) :
    ((Finset.range M).filter (fun r => r ∉ hit M (3 * q))).card = (M - 1) / 3 + M / 3 + 1 - q := by
  rw [missed_set M q hM h1 h2]
  have : (Finset.range M).filter (fun r => 3 ∣ r ∧ 3 * q ≤ r + M) =
      (Finset.Ico (q - M / 3) ((M - 1) / 3 + 1)).image (fun s => 3 * s) := by
    ext r
    simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_image, Finset.mem_Ico]
    constructor
    · rintro ⟨hr, ⟨s, rfl⟩, hge⟩
      exact ⟨s, ⟨by omega, by omega⟩, rfl⟩
    · rintro ⟨s, ⟨ha, hb⟩, rfl⟩
      exact ⟨by omega, ⟨s, rfl⟩, by omega⟩
  rw [this, Finset.card_image_of_injective _ (fun a b h => by simpa using h), Nat.card_Ico]
  omega

end DensityCount
