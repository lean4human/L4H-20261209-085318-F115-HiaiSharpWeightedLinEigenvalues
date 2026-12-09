import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic

open scoped MatrixOrder ComplexOrder Matrix.Norms.L2Operator

/-- The weighted arithmetic power mean of Hiai, §2.1(i). -/
noncomputable def hiaiLinArithmeticMean {n : ℕ} (α q : ℝ)
    (A B : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  CFC.rpow ((1 - α) • CFC.rpow A q + α • CFC.rpow B q) (1 / q)

/-- The weighted Rényi mean of Hiai, §2.1(vi). -/
noncomputable def hiaiLinRenyiMean {n : ℕ} (α p : ℝ)
    (A B : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  CFC.rpow (CFC.rpow A ((1 - α) * p / 2) * CFC.rpow B (α * p) *
    CFC.rpow A ((1 - α) * p / 2)) (1 / p)

/-- Hiai, arXiv:2508.20309v2, Problem 4.15, spectral sufficiency at the
necessary exponent bound on positive definite inputs. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (α p q : ℝ), 0 < α → α < 1 → 0 < p → 0 < q →
    α * (1 - α) * p ≤ q →
    ∀ (A B : Matrix (Fin n) (Fin n) ℂ), A.PosDef → B.PosDef →
      ∃ (hR : (hiaiLinRenyiMean α p A B).IsHermitian)
        (hAr : (hiaiLinArithmeticMean α q A B).IsHermitian),
        ∀ j : Fin (Fintype.card (Fin n)), hR.eigenvalues₀ j ≤ hAr.eigenvalues₀ j
