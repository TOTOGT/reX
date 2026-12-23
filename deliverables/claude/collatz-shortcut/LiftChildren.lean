import Mathlib
import ShortcutSelection
import CutMatFolded

/-!
One-step children. If `r < 2^k` has endpoint `t = T^k r` and `b = odd (itin k r)`, then level `k+1`
has a start with `b` odd steps and endpoint `(t + 3^b (t mod 2)) / 2` (even lift) and a start with
`b+1` odd steps and endpoint `(3 (t + 3^b (1 - t mod 2)) + 1) / 2` (odd lift). This is the covering
half of the endpoint-set recurrence E[k+1,b] = e_b(E[k,b]) ∪ o_(b-1)(E[k,b-1]).
-/
namespace LiftChildren
open ShortcutSelection

lemma Tn_succ_r (k : ℕ) (x : ℤ) : Tn (k + 1) x = T (Tn k x) := by
  induction k generalizing x with
  | zero => simp [Tn]
  | succ k ih => rw [show Tn (k + 1 + 1) x = Tn (k + 1) (T x) from rfl, ih]; rfl

lemma odd_app (u v : List Bool) : odd (u ++ v) = odd u + odd v := by
  induction u with
  | nil => simp [odd]
  | cons c u ih => simp [odd, ih]; omega

lemma odd_one (c : Bool) : odd [c] = if c then 1 else 0 := by simp [odd]

lemma three_pow_odd (b : ℕ) : (3 : ℤ) ^ b % 2 = 1 :=
  Int.odd_iff.mp (Odd.pow (by decide))

/-- Data of the child at `s`: itinerary count and endpoint after one more step. -/
lemma child_data (k : ℕ) (s : ℤ) :
    odd (itin (k + 1) s) = odd (itin k s) + (if par (Tn k s) then 1 else 0) ∧
    Tn (k + 1) s = T (Tn k s) := by
  refine ⟨?_, Tn_succ_r k s⟩
  rw [itin_succ, odd_app, odd_one]

theorem children (k : ℕ) (r : ℤ) (hr0 : 0 ≤ r) (hr : r < 2 ^ k) :
    (∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (k + 1) ∧ odd (itin (k + 1) s) = odd (itin k r) ∧
        Tn (k + 1) s = (Tn k r + 3 ^ (odd (itin k r)) * (Tn k r % 2)) / 2) ∧
    (∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ (k + 1) ∧ odd (itin (k + 1) s) = odd (itin k r) + 1 ∧
        Tn (k + 1) s = (3 * (Tn k r + 3 ^ (odd (itin k r)) * (1 - Tn k r % 2)) + 1) / 2) := by
  set b := odd (itin k r) with hb
  set t := Tn k r with ht
  have h3 := three_pow_odd b
  have hsh : Tn k (r + 2 ^ k) = t + 3 ^ b := by
    have := CutFolded.Tn_add_mul k r 1
    simpa using this
  have hit : itin k (r + 2 ^ k) = itin k r := by
    have := CutFolded.itin_add_mul k r 1
    simpa using this
  have hp : (2 : ℤ) ^ (k + 1) = 2 * 2 ^ k := by ring
  have cr := child_data k r
  have cs := child_data k (r + 2 ^ k)
  rw [hsh, hit] at cs
  rw [← hb, ← ht] at cr
  rw [← hb] at cs
  by_cases h : t % 2 = 0
  · have hpar : par t = false := by unfold par; simp [h]
    have hpar2 : par (t + 3 ^ b) = true := by unfold par; simp; omega
    refine ⟨⟨r, hr0, by omega, ?_, ?_⟩, ⟨r + 2 ^ k, by positivity, by omega, ?_, ?_⟩⟩
    · rw [cr.1, hpar]; simp
    · rw [cr.2]; unfold T; rw [if_pos h, h]; simp
    · rw [cs.1, hpar2]; simp
    · rw [cs.2]; unfold T
      rw [if_neg (by omega), show 1 - t % 2 = 1 by omega]; ring_nf
  · have hpar : par t = true := by unfold par; simp; omega
    have hpar2 : par (t + 3 ^ b) = false := by unfold par; simp; omega
    refine ⟨⟨r + 2 ^ k, by positivity, by omega, ?_, ?_⟩, ⟨r, hr0, by omega, ?_, ?_⟩⟩
    · rw [cs.1, hpar2]; simp
    · rw [cs.2]; unfold T
      rw [if_pos (by omega), show t % 2 = 1 by omega]; ring_nf
    · rw [cr.1, hpar]; simp
    · rw [cr.2]; unfold T
      rw [if_neg h, show 1 - t % 2 = 0 by omega]; ring_nf

end LiftChildren
