import re, sys
sys.set_int_max_str_digits(0)
src=open('../collatz-shortcut/ComplementLowerInst2.lean').read()
seg=src[src.index('theorem lower_m17'):]
U=re.search(r'\(\s*(\d{1000,})\s*:\s*ℤ\)',seg).group(1)
K=32780
print(len(U), pow(3,K-1,2**(K+17))*int(U)%2**(K+17)==1)
out=['''import Mathlib
import ComplementLower

/-! m = 17 case of ComplementLowerInst2 (lower_m17), split into 33 per-block `decide +kernel` checks over Bool loops.
The statement of `lower_m17` is identical to ComplementLowerInst2.lower_m17 (here in namespace ComplementLowerInst2m17). -/
namespace ComplementLowerInst2m17
open ComplementLower CountBound ShortcutSelection
open Classical

def U17 : ℤ := %s

/-- one residue check at position j (true = the bad window is avoided) -/
def rOK (j : ℕ) : Bool :=
  let r := (-(U17 * ((2 : ℤ) ^ j * 3 ^ (32780 - 1 - j) - 2 ^ 32780 * (131070 + 1)))) %% 2 ^ (32780 + 17)
  !(decide (0 < r) && decide (r ≤ 2 ^ 32780))

def blkOK (q : ℕ) : Bool := (List.range 1024).all fun i => decide (32780 ≤ 1024 * q + i) || rOK (1024 * q + i)
''' % U]
for q in range(33): out.append(f'theorem blk{q} : blkOK {q} = true := by decide +kernel\n')
out.append('\ntheorem blk_all : ∀ q : ℕ, q < 33 → blkOK q = true := by\n  intro q hq\n  interval_cases q\n')
for q in range(33): out.append(f'  · exact blk{q}\n')
out.append('''
theorem rOK_all : ∀ j : ℕ, j < 32780 → rOK j = true := by
  intro j hj
  have h := blk_all (j / 1024) (by omega)
  unfold blkOK at h
  rw [List.all_eq_true] at h
  have h2 := h (j % 1024) (List.mem_range.2 (by omega))
  rw [show 1024 * (j / 1024) + j % 1024 = j by omega] at h2
  simpa [show ¬ (32780 ≤ j) by omega] using h2

theorem spec_r (r M : ℤ) (h : (!(decide (0 < r) && decide (r ≤ M))) = true) : ¬ (0 < r ∧ r ≤ M) := by
  rintro ⟨h1, h2⟩
  simp [h1, h2] at h

theorem rOK_spec (j : ℕ) (h : rOK j = true) :
    ¬ (0 < (-(U17 * ((2 : ℤ) ^ j * 3 ^ (32780 - 1 - j) - 2 ^ 32780 * (131070 + 1)))) % 2 ^ (32780 + 17) ∧
      (-(U17 * ((2 : ℤ) ^ j * 3 ^ (32780 - 1 - j) - 2 ^ 32780 * (131070 + 1)))) % 2 ^ (32780 + 17) ≤ 2 ^ 32780) := by
  exact spec_r _ _ h

theorem hu17 : (2 : ℤ) ^ (32780 + 17) ∣ U17 * 3 ^ (32780 - 1) - 1 := by
  unfold U17; decide +kernel

/-- m = 17: key (odd count = 11 mod 32768, endpoint = 131070 mod 2^17) is not attained at depth 32780 = d + c. -/
theorem lower_m17 : ¬ Threshold.Full 32780 17 := by
  have hr : ∀ j : ℕ, j < 32780 → ¬ (0 < (-(U17 * ((2 : ℤ) ^ j * 3 ^ (32780 - 1 - j) - 2 ^ 32780 * (131070 + 1)))) % 2 ^ (32780 + 17) ∧
      (-(U17 * ((2 : ℤ) ^ j * 3 ^ (32780 - 1 - j) - 2 ^ 32780 * (131070 + 1)))) % 2 ^ (32780 + 17) ≤ 2 ^ 32780) :=
    fun j hj => rOK_spec j (rOK_all j hj)
  refine not_full_of_key 17 11 32780 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 131070 ?_ ?_
  · simp only [Missing, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
    intro x h1 h2 h3
    norm_num at h2 ⊢
    omega
  · intro j c hjc t ht1 ht2
    have hj : j < 32780 := by omega
    have hc : c = 32780 - 1 - j := by omega
    have e : j + c = 32780 - 1 := by omega
    have e2 : (3 : ℤ) ^ (j + c) * t + 2 ^ j * 3 ^ c - 2 ^ 32780 * (131070 + 1)
        = 3 ^ (32780 - 1) * t + ((2 : ℤ) ^ j * 3 ^ (32780 - 1 - j) - 2 ^ 32780 * (131070 + 1)) := by
      rw [e, hc]; ring
    rw [e2]
    exact no_t 32780 17 (by norm_num) _ _ hu17 (hr j hj) t ht1 ht2

end ComplementLowerInst2m17
''')
open('ComplementLowerInst2m17.lean','w').write(''.join(out))
