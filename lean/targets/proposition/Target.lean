import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.Totient

/-- OEIS A281440 and Bala's eventual-period assertion for every positive modulus. -/
def wishpool_target_prop : Prop :=
  ∃ (H C : PowerSeries ℚ),
    PowerSeries.constantCoeff H = 0 ∧
    PowerSeries.derivative H = C ^ 7 ∧
    C = PowerSeries.C (1 / 2 : ℚ) *
      ((PowerSeries.exp ℚ).subst H + (PowerSeries.exp ℚ).subst (-H)) ∧
    ∃ a : ℕ → ℤ,
      (∀ n : ℕ, (a n : ℚ) = ((2 * n).factorial : ℚ) * PowerSeries.coeff (2 * n) C) ∧
      ∀ k : ℕ, 1 ≤ k → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
        Int.ModEq (k : ℤ) (a (n + (Nat.totient k) ^ 2)) (a n)
