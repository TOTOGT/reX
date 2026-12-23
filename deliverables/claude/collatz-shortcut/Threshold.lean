import Mathlib
import ShortcutSelection
import Attain
import LowerBound

/-!
`Full k m`: every key (odd count mod 2^(m-2), endpoint mod 2^m) occurs among starts s < 2^k.
Persistence, and the literal lower bound d + c ≤ k*(m): `Full k m` forces k ≥ d + c whenever
c - 1 = b satisfies 1 ≤ b < d and 3^b < 2^(m+1).
-/
namespace Threshold
open ShortcutSelection

def Full (k m : ℕ) : Prop :=
  ∀ (β : ℕ) (w : ℤ), β < 2 ^ (m - 2) →
    ∃ s : ℤ, 0 ≤ s ∧ s < 2 ^ k ∧ odd (itin k s) % 2 ^ (m - 2) = β ∧
      ((2 : ℤ) ^ m ∣ Tn k s - w)

theorem full_succ {k m : ℕ} (h : Full k m) : Full (k + 1) m := by
  intro β w hβ
  obtain ⟨s, s0, s1, so, st⟩ := h β w hβ
  obtain ⟨u, u0, u1, uo, ut⟩ := Attain.wit_succ k s s0 s1
  exact ⟨u, u0, u1, by rw [uo]; exact so, by rw [ut]; exact st⟩

theorem full_mono {k k' m : ℕ} (hk : k ≤ k') (h : Full k m) : Full k' m := by
  induction k', hk using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact full_succ ih

/-- Lower bound: with b = c - 1, `Full k m` implies d + c ≤ k. -/
theorem lower_bound (m b k : ℕ) (hm : 3 ≤ m) (hb1 : 1 ≤ b) (hbd : b < 2 ^ (m - 2))
    (hb3 : (3 : ℤ) ^ b < 2 * 2 ^ m) (hk : Full k m) : 2 ^ (m - 2) + b + 1 ≤ k := by
  by_contra hlt
  have hle : k ≤ 2 ^ (m - 2) + b := by omega
  have hF := full_mono hle hk
  obtain ⟨w, hw⟩ := LowerBound.lower m b hm hb1 hbd hb3
  obtain ⟨s, s0, s1, so, st⟩ := hF b w hbd
  exact hw s s0 s1 so st

end Threshold
