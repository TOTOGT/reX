import Mathlib
import ShortcutSelection
import ZeroSum
import TableInv
import TableZsum
import EndpointTable
import Certificate

/-!
End-to-end arithmetic of the interval certificate for a concrete word, in the normalisation C = 1:
for a word w of length k and 0 <= x < 2^k following w (x = r), with
  l = list of pairs (3^h, A_(pos_h)) over the zeros of w  (A = TableInv.A, N = k+m),
  S0 = scale 2^(k-g),  P = 2^g,  lo = 1/S0 + fsum S0 l,  E = 1 + sum 3^h,
if ceil(lo/P) = ceil((lo+E)/P) then
  T^k x + 1 = 3^(ShortcutSelection.odd w) * ceil(lo/P)   (mod 2^m).
(The C++ stores C_B = (1 - 3^(-B) 2^k mod 2^(k+m)) >> (k-64) instead of 1, so its constant is a different normalisation of the same
residue; that equivalence is NOT proved here.)
-/
namespace CertifiedEndpoint
open ZeroSum TableInv TableZsum EndpointTable

/-- pairs (weight 3^h, table entry A_i) for the zeros of a suffix at position i with h zeros before. -/
def zl (N : ℕ) : List Bool → ℕ → ℕ → List (ℕ × ℕ)
  | [], _, _ => []
  | true :: w, i, h => zl N w (i + 1) h
  | false :: w, i, h => (3 ^ h, A N i) :: zl N w (i + 1) (h + 1)

theorem wsum_zl (N : ℕ) : ∀ (w : List Bool) (i h : ℕ), _root_.wsum (zl N w i h) = TableZsum.tsum N w i h
  | [], _, _ => by simp [zl, _root_.wsum, TableZsum.tsum]
  | true :: w, i, h => by simp only [zl, TableZsum.tsum]; exact wsum_zl N w (i + 1) h
  | false :: w, i, h => by simp only [zl, TableZsum.tsum, _root_.wsum]; rw [wsum_zl N w (i + 1) (h + 1)]

/-- q = ceil((S+1)/2^k) when 0 <= x < 2^k. -/
theorem q_eq_cdiv (k : ℕ) (x S q : ℤ) (Sn : ℕ) (hS : S = Sn) (hx0 : 0 ≤ x) (hx1 : x < 2 ^ k)
    (hq : (x + 1) + S = 2 ^ k * q) : q = (cdiv (Sn + 1) (2 ^ k) : ℕ) := by
  have hpos : (0 : ℤ) < 2 ^ k := by positivity
  have hq0 : 0 < q := by
    by_contra hc
    push_neg at hc
    have : (2 : ℤ) ^ k * q ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hpos.le hc
    have hS0 : (0 : ℤ) ≤ S := by rw [hS]; exact Nat.cast_nonneg _
    linarith
  obtain ⟨n, hn⟩ : ∃ n : ℕ, q = n := ⟨q.toNat, (Int.toNat_of_nonneg hq0.le).symm⟩
  rw [hn]
  have hkpos : 0 < 2 ^ k := by positivity
  have h1 : Sn + 1 ≤ 2 ^ k * n := by
    have : ((Sn + 1 : ℕ) : ℤ) ≤ ((2 ^ k * n : ℕ) : ℤ) := by
      push_cast; rw [← hn]; rw [hS] at hq; linarith
    exact_mod_cast this
  have h2 : cdiv (Sn + 1) (2 ^ k) ≤ n := (cdiv_le_iff hkpos).2 h1
  have h3 : Sn + 1 ≤ 2 ^ k * cdiv (Sn + 1) (2 ^ k) := (cdiv_le_iff hkpos).1 le_rfl
  have h4 : n ≤ cdiv (Sn + 1) (2 ^ k) := by
    by_contra hc
    push_neg at hc
    -- 2^k n < Sn+1+2^k <= 2^k (cdiv + 1) <= 2^k n
    have hc' : cdiv (Sn + 1) (2 ^ k) + 1 ≤ n := hc
    have : ((2 ^ k * (cdiv (Sn + 1) (2 ^ k) + 1) : ℕ) : ℤ) ≤ ((2 ^ k * n : ℕ) : ℤ) := by exact_mod_cast Nat.mul_le_mul_left _ hc'
    push_cast at this h3 ⊢
    have h3' : ((Sn : ℤ) + 1) ≤ 2 ^ k * (cdiv (Sn + 1) (2 ^ k) : ℤ) := by exact_mod_cast h3
    rw [← hn] at this
    rw [hS] at hq
    nlinarith
  rw [le_antisymm h2 h4]

theorem certified_endpoint (m g : ℕ) (w : List Bool) (x : ℤ) (h : ShortcutSelection.follows w x)
    (hg : g ≤ w.length) (hx0 : 0 ≤ x) (hx1 : x < 2 ^ w.length)
    (hq : cdiv (1 / 2 ^ (w.length - g) + fsum (2 ^ (w.length - g)) (zl (w.length + m) w 0 0)) (2 ^ g)
        = cdiv ((1 / 2 ^ (w.length - g) + fsum (2 ^ (w.length - g)) (zl (w.length + m) w 0 0))
              + (1 + wtot (zl (w.length + m) w 0 0))) (2 ^ g)) :
    (ShortcutSelection.Tn w.length x + 1) ≡ 3 ^ (ShortcutSelection.odd w) *
      (cdiv (1 / 2 ^ (w.length - g) + fsum (2 ^ (w.length - g)) (zl (w.length + m) w 0 0)) (2 ^ g) : ℕ) [ZMOD 2 ^ m] := by
  set k := w.length with hk
  obtain ⟨q, hq1, hq2⟩ := endpoint_table m w x h
  have hsz : (TableZsum.tsum (k + m) w 0 0 : ℤ) = ((_root_.wsum (zl (k + m) w 0 0) : ℕ) : ℤ) := by rw [wsum_zl]
  have hqc := q_eq_cdiv k x _ q (_root_.wsum (zl (k + m) w 0 0)) hsz hx0 hx1 hq1
  have hSP : 2 ^ (k - g) * 2 ^ g = 2 ^ k := by rw [← pow_add]; congr 1; omega
  have hc := certified_ceil (2 ^ (k - g)) (2 ^ g) 1 (by positivity) (by positivity) (zl (k + m) w 0 0) hq
  rw [hSP, add_comm 1 (_root_.wsum _)] at hc
  rw [hqc, hc] at hq2
  exact hq2

end CertifiedEndpoint

#print axioms CertifiedEndpoint.certified_endpoint
