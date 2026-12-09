import Mathlib

open scoped BigOperators

/-- Appendix D, Eq. (D4), with the index −1 term from Eq. (D9) written separately. -/
def photonAddedCoefficientExpansion (k : ℕ) (c : ℕ → ℝ) : Prop :=
  ∀ n : ℕ, (((n + k + 1).choose k : ℕ) : ℝ) ^ 2 =
    ∑ i ∈ Finset.range (n + 1), c (n - i) * ((i : ℝ) + 1) ^ 2 + ((n : ℝ) + 2) ^ 2

/-- The photon-addition coefficients exist and are nonnegative for every k ≥ 2. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k →
    (∃ c : ℕ → ℝ, photonAddedCoefficientExpansion k c) ∧
      ∀ c : ℕ → ℝ, photonAddedCoefficientExpansion k c → ∀ n : ℕ, 0 ≤ c n
