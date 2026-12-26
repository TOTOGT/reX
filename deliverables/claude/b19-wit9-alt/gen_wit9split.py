import pickle,sys
PER=int(sys.argv[1]); out=sys.argv[2]
k,m=136,9; M=512; ordm=128
seen=pickle.load(open('seen9.pkl','rb'))
import os; os.makedirs(out,exist_ok=True)
base='''import Mathlib
import CutMatPersist

/-!
Split replay of the m = 9 witness certificate (generator gen_wit9.py in collatz-shortcut): `Full 136 9`, hence
rank (cutMat k 9) = (4^9+20)/6 = 43694 for all k >= 136 (the header of the unsplit generator says 43702; that number is wrong).
Table layout: wit9_b, b < 128, entry t < 512; every entry is re-checked by `decide +kernel` in the R files.
-/

namespace CutFolded
open ShortcutSelection

lemma full_of_wit9 (k m : ℕ) (hm : 2 ≤ m) (w : ℕ → ℕ → ℤ)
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

def P9 (L : List ℤ) (b t : ℕ) : Prop := 0 ≤ L.getD t 0 ∧ L.getD t 0 < 2 ^ 136 ∧
      ((Tn 136 (L.getD t 0) : ℤ) : ZMod (2 ^ 9)) = (t : ZMod (2 ^ 9)) ∧
      (3 : ZMod (2 ^ 9)) ^ (odd (itin 136 (L.getD t 0))) = 3 ^ b

instance (L : List ℤ) (b t : ℕ) : Decidable (P9 L b t) := by unfold P9; infer_instance

end CutFolded
'''
open(f'{out}/CutMatWit9Base.lean','w').write(base)
G=ordm//PER
for g in range(G):
    s='import Mathlib\nimport CutMatWit9Base\nnamespace CutFolded\nopen ShortcutSelection\n'
    for b in range(g*PER,(g+1)*PER):
        s+="def wit9_%d : List ℤ := [%s]\n"%(b,", ".join(str(seen[(b,t)]) for t in range(M)))
        s+="theorem P9_b%d : ∀ t < 512, P9 wit9_%d %d t := by decide +kernel\n"%(b,b,b)
    s+='\nend CutFolded\n'
    open(f'{out}/CutMatWit9R{g}.lean','w').write(s)
fin='import Mathlib\nimport CutMatWit9Base\n'+''.join(f'import CutMatWit9R{g}\n' for g in range(G))
fin+='''namespace CutFolded
open ShortcutSelection

def wit9_all : List (List ℤ) := [%s]

theorem P9_all : ∀ b < 128, ∀ t < 512, P9 (wit9_all.getD b []) b t := by
  intro b hb
  interval_cases b
%s
theorem full_136_9 : Full 136 9 := full_of_wit9 136 9 (by norm_num)
    (fun b t => (wit9_all.getD b []).getD t 0) (by
      intro b hb t ht
      have hb' : b < 128 := by simpa [Sharp.ordL] using hb
      exact P9_all b hb' t (by simpa using ht))

theorem rank_cutMat_136_9 : ∀ k ≥ 136, (cutMat k 9).rank = 43694 := by
  intro k hk
  have := rank_cutMat_of_full_le (by norm_num) full_136_9 k hk
  simpa using this

end CutFolded
#print axioms CutFolded.full_136_9
#print axioms CutFolded.rank_cutMat_136_9
''' % (", ".join("wit9_%d"%b for b in range(ordm)), "\n".join("  · exact P9_b%d"%b for b in range(ordm)))
open(f'{out}/CutMatWit9Final.lean','w').write(fin)
