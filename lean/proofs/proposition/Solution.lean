-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Quantum.Matrix.SharpWeightedLin.Settlement

open scoped MatrixOrder ComplexOrder Matrix.Norms.L2Operator

theorem wishpool_solution : wishpool_target_prop := by
  intro n α p q hα0 hα1 hp _hqPos hq A B hA hB
  have hR : (hiaiLinRenyiMean α p A B).IsHermitian := by
    unfold hiaiLinRenyiMean
    exact CFC.rpow_nonneg.posSemidef.isHermitian
  have hAr : (hiaiLinArithmeticMean α q A B).IsHermitian := by
    unfold hiaiLinArithmeticMean
    exact CFC.rpow_nonneg.posSemidef.isHermitian
  refine ⟨hR, hAr, ?_⟩
  intro j
  exact D5.S3.Quantum.Matrix.SharpWeightedLin.result hα0 hα1 hp hq A B hA hB j
