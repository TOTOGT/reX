# Chunked variant of gen_lean_instances.py for large m: one kernel-checked lemma per block of 1024 zero positions
# (a single big `decide +kernel` exhausted memory at m=20). Usage: python3 gen_lean_instances_chunked.py <namespace> <m>...
import sys; sys.set_int_max_str_digits(0)
ns=sys.argv[1]; ms=[int(a) for a in sys.argv[2:]]
out=["import Mathlib","import ComplementLower","",f"namespace {ns}","open ComplementLower CountBound ShortcutSelection","open Classical",""]
for m in ms:
    M=1<<m; d=M>>2; c=1
    while 3**c<2*M: c+=1
    b=c-1; K=d+b+1; w=3*((M-1)//3); Q=(K+1023)//1024
    u=pow(3,-(K-1),1<<(K+m))
    pred=lambda e:f"¬ (0 < (-((u_m{m} : ℤ) * ((2 : ℤ) ^ ({e}) * 3 ^ ({K} - 1 - ({e})) - 2 ^ {K} * ({w} + 1)))) % 2 ^ ({K} + {m}) ∧ (-((u_m{m} : ℤ) * ((2 : ℤ) ^ ({e}) * 3 ^ ({K} - 1 - ({e})) - 2 ^ {K} * ({w} + 1)))) % 2 ^ ({K} + {m}) ≤ 2 ^ {K})"
    out.append(f"def u_m{m} : ℤ := {u}\n")
    out.append(f"theorem hu_m{m} : (2 : ℤ) ^ ({K} + {m}) ∣ (u_m{m} : ℤ) * 3 ^ ({K} - 1) - 1 := by decide +kernel\n")
    for q in range(Q):
        out.append(f"theorem chunk_m{m}_{q} : ∀ i : ℕ, i < 1024 → 1024 * {q} + i < {K} → {pred(f'1024 * {q} + i')} := by\n  decide +kernel\n")
    names=", ".join(f"chunk_m{m}_{q}" for q in range(Q))
    out.append(f"""
/-- m = {m}: key (odd count ≡ {b} mod {d}, endpoint ≡ {w} mod 2^{m}) is not attained at depth {K} = d + c. -/
theorem lower_m{m} : ¬ Threshold.Full {K} {m} := by
  have hrq : ∀ q : ℕ, q < {Q} → ∀ i : ℕ, i < 1024 → 1024 * q + i < {K} → {pred('1024 * q + i')} := by
    intro q hq
    interval_cases q
    exacts [{names}]
  have hr : ∀ j : ℕ, j < {K} → {pred('j')} := by
    intro j hj
    have := hrq (j / 1024) (by omega) (j % 1024) (by omega) (by omega)
    rwa [show 1024 * (j / 1024) + j % 1024 = j by omega] at this
  refine not_full_of_key {m} {b} {K} (by norm_num) (by norm_num) (by norm_num) (by norm_num) {w} ?_ ?_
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
    exact no_t {K} {m} (by norm_num) _ _ (hu_m{m}) (hr j hj) t ht1 ht2
""")
out.append(f"end {ns}\n")
print("\n".join(out))
