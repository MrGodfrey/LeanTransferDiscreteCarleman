module

public import Carleman.Spatial.SobolevTimeGraph
public import Carleman.Spatial.LeibnizBounds
public import Carleman.Continuous.NormDomination

/-! Integration of pointwise parameter-norm bounds in the space-time graph. -/
public noncomputable section

open MeasureTheory
namespace Carleman.WeakSobolevJet

/-- A pointwise bound for the parameter norm controls each of the `n + 1` Bochner
norms in the space-time sum. The two comparison fields can take values in any normed group. -/
theorem spacetimeParameterNorm_le_two {d n : ℕ} {ν : Measure (SpatialCoordinates d)}
    [IsFiniteMeasureOnCompacts ν] {S : Set (SpatialCoordinates d)}
    (g : TimeGrid) (w : TimeWeight) (ρ : SpatialProfile ν) (τ : ℝ)
    (hq : AEStronglyMeasurable w.q g.timeMeasure) {J : ℝ → WeakSobolevJet d n ν S}
    (hJ : MemLp J 2 g.timeMeasure) {E : Type*} [NormedAddCommGroup E]
    (a b : Lp E 2 g.timeMeasure) {K : ℝ} (hK : 0 ≤ K)
    (hbound : ∀ᵐ t ∂g.timeMeasure, parameterNorm (w.q t) (ρ.multiplier w τ t) (J t) ≤
      K * (‖a t‖ + ‖b t‖)) :
    spacetimeParameterNorm g w.q (ρ.multiplier w τ) J ≤ ((n : ℝ) + 1) * K * (‖a‖ + ‖b‖) := by
  have component (k : Fin (n + 1)) :
      bochnerL2Norm g.timeMeasure (parameterTimeField w.q (ρ.multiplier w τ) J k) ≤
        K * (‖a‖ + ‖b‖) := by
    have hf : MemLp (parameterTimeField w.q (ρ.multiplier w τ) J k) 2 g.timeMeasure := by
      simpa only [one_mul] using memLp_parameterTimeField g w ρ τ 1 hq hJ k
    rw [bochnerL2Norm_eq _ hf]
    apply lp_norm_le_two _ a b hK
    filter_upwards [hf.coeFn_toLp, hbound] with t ht hb
    rw [ht, parameterTimeField_norm _ _ _ _ (w.nonneg t)]
    exact (parameterNorm_component (w.nonneg t) (ρ.multiplier w τ t) (J t) k).trans hb
  have hs := Finset.sum_le_sum (s := Finset.univ) fun k _ => component k
  simpa only [spacetimeParameterNorm, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Nat.cast_add, Nat.cast_one, mul_assoc] using hs

end Carleman.WeakSobolevJet
