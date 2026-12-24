# Generates ComplementLowerInst.lean: for complement levels m, `¬ Full (d+c) m` via ComplementLower.not_full_of_key,
import sys as _s; _s.set_int_max_str_digits(0)
# with target w0 = 3*floor((M-1)/3) and the explicit inverse u of 3^(k-1) mod 2^(k+m) as a literal.
import sys
ms=[int(a) for a in sys.argv[1:]]
out=["import Mathlib","import ComplementLower","","namespace ComplementLowerInst","open ComplementLower CountBound ShortcutSelection","open Classical",""]
for m in ms:
    M=1<<m; d=M>>2; c=1
    while 3**c<2*M: c+=1
    b=c-1; k=d+b+1; w=3*((M-1)//3); K=k; Q=(K+1023)//1024
    u=pow(3,-(K-1),1<<(K+m))
    out.append(f"""
/-- m = {m}: key (odd count ≡ {b} mod {d}, endpoint ≡ {w} mod 2^{m}) is not attained at depth {k} = d + c. -/
theorem lower_m{m} : ¬ Threshold.Full {k} {m} := by
  have hu : (2 : ℤ) ^ ({K} + {m}) ∣ ({u} : ℤ) * 3 ^ ({K} - 1) - 1 := by decide +kernel
  have hrq : ∀ q : ℕ, q < {Q} → ∀ i : ℕ, i < 1024 → 1024 * q + i < {K} →
      ¬ (0 < (-(({u} : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ ({K} - 1 - (1024 * q + i)) - 2 ^ {K} * ({w} + 1)))) % 2 ^ ({K} + {m}) ∧
      (-(({u} : ℤ) * ((2 : ℤ) ^ (1024 * q + i) * 3 ^ ({K} - 1 - (1024 * q + i)) - 2 ^ {K} * ({w} + 1)))) % 2 ^ ({K} + {m}) ≤ 2 ^ {K}) := by
    decide +kernel
  have hr : ∀ j : ℕ, j < {K} → ¬ (0 < (-(({u} : ℤ) * ((2 : ℤ) ^ j * 3 ^ ({K} - 1 - j) - 2 ^ {K} * ({w} + 1)))) % 2 ^ ({K} + {m}) ∧
      (-(({u} : ℤ) * ((2 : ℤ) ^ j * 3 ^ ({K} - 1 - j) - 2 ^ {K} * ({w} + 1)))) % 2 ^ ({K} + {m}) ≤ 2 ^ {K}) := by
    intro j hj
    have := hrq (j / 1024) (by omega) (j % 1024) (by omega) (by omega)
    rwa [show 1024 * (j / 1024) + j % 1024 = j by omega] at this
  refine not_full_of_key {m} {b} {k} (by norm_num) (by norm_num) (by norm_num) (by norm_num) {w} ?_ ?_
  · simp only [Missing, Finset.mem_filter, Finset.mem_Ico]
    refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
    intro x h1 h2 h3
    norm_num at h2 ⊢
    omega
  · intro j c hjc t ht1 ht2
    have hj : j < {K} := by omega
    have hc : c = {K} - 1 - j := by omega
    have e : j + c = {K} - 1 := by omega
    have e2 : (3 : ℤ) ^ (j + c) * t + 2 ^ j * 3 ^ c - 2 ^ {K} * ({w} + 1)
        = 3 ^ ({K} - 1) * t + ((2 : ℤ) ^ j * 3 ^ ({K} - 1 - j) - 2 ^ {K} * ({w} + 1)) := by
      rw [e, hc]; ring
    rw [e2]
    exact no_t {K} {m} (by norm_num) _ _ hu (hr j hj) t ht1 ht2
""")
out.append("end ComplementLowerInst\n")
print("\n".join(out))
