module

public import Carleman.Spatial.DirichletPositivePotential

/-! Explicit equivalence of graph norms on the common operator domain. -/

public section

namespace Carleman.CoerciveForm

variable {H V : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The two graph norms `‖x‖ + ‖Ax‖` and `‖x‖ + ‖(A + P)x‖` dominate each other
with the same constant `1 + ‖P‖` for a bounded perturbation. -/
theorem boundedPerturbation_graph_norms (a : CoerciveForm H V) (P : H →L[ℝ] H)
    (z : a.domain) :
    ‖(z : H)‖ + ‖a.operator z‖ ≤ (1 + ‖P‖) * (‖(z : H)‖ + ‖a.operator z + P (z : H)‖) ∧
      ‖(z : H)‖ + ‖a.operator z + P (z : H)‖ ≤ (1 + ‖P‖) * (‖(z : H)‖ + ‖a.operator z‖) := by
  have hP := P.le_opNorm (z : H)
  have hsub : ‖a.operator z‖ ≤ ‖a.operator z + P (z : H)‖ + ‖P (z : H)‖ := by
    simpa only [add_sub_cancel_right] using
      norm_sub_le (a.operator z + P (z : H)) (P (z : H))
  constructor
  · nlinarith only [hsub, hP, mul_nonneg (norm_nonneg P) (norm_nonneg (a.operator z + P (z : H)))]
  · nlinarith only [norm_add_le (a.operator z) (P (z : H)), hP,
      mul_nonneg (norm_nonneg P) (norm_nonneg (a.operator z))]

end Carleman.CoerciveForm
