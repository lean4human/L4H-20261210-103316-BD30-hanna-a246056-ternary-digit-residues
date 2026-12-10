import Mathlib

open PowerSeries Finset

noncomputable def hannaA246056Summand (n : ℕ) : PowerSeries ℚ :=
  X ^ n * ((1 - 2 * X : PowerSeries ℚ) ^ (2 * n + 1))⁻¹ *
    (∑ k ∈ Finset.range (n + 1), C ((n.choose k : ℚ) ^ 2 * 2 ^ k) * X ^ k) *
    (∑ k ∈ Finset.range (n + 1), C ((n.choose k : ℚ) ^ 2 * 3 ^ k) * X ^ k)

noncomputable def hannaA246056Series : PowerSeries ℚ :=
  mk fun m => coeff m (∑ n ∈ Finset.range (m + 1), hannaA246056Summand n)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∃ z : ℤ, coeff n hannaA246056Series = z ∧
    ((∃ m : ℕ, n = 2 * m ∧ 2 ∉ Nat.digits 3 m) → z ≡ 1 [ZMOD 3]) ∧
    ((¬ ∃ m : ℕ, n = 2 * m ∧ 2 ∉ Nat.digits 3 m) → z ≡ 0 [ZMOD 3])
