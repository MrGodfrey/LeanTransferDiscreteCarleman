module

public import Carleman.Weights.InterpolatedShiftGraph
public import Carleman.Spatial.SobolevTimeDomination
public import Carleman.Spatial.InterpolatedParameterGraph

/-! Full continuous shift R_{2m} lifting of the parameter graph.
The geometric hI instance is supplied by the Lipschitz entrypoint. This uses actual Bochner
derivative-field norms and a.e.
operator-domain representatives; no weighted graph estimate is assumed. -/
public noncomputable section

open MeasureTheory Set
namespace Carleman.CoerciveForm
variable {d m : ℕ} {ν : Measure (SpatialCoordinates d)}
  [IsFiniteMeasureOnCompacts ν] [IsLocallyFiniteMeasure ν]
  {S : Set (SpatialCoordinates d)} (hS : IsOpen S) (hbounded : Bornology.IsBounded S)
  (hν : ∀ᵐ x ∂ν, x ∈ S)
  {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W] [CompleteSpace W]
  (b : CoerciveForm (Lp ℝ 2 ν) W)
  (hD : b.domain ≤ sobolevSubspace d (2 * m) ν S)
  (ρ : SpatialProfile ν) (hρ : SmoothOnClosure ρ.value S)

include hbounded hρ
theorem interpolated_weighted_shift_sobolev_uniform (hm : 0 < m)
    (Ci Creg Ccomm β τStar : ℝ) (hCi : 1 ≤ Ci) (hCcomm : 0 ≤ Ccomm) (hβ : 0 < β) (hτStar : 0 ≤
      τStar)
    (hI : DomainParameterInterpolation hS hν hD Ci)
    (hell : ∀ v : b.domain, ‖domainSobolevJet hS hν hD v‖ ≤ Creg * ‖b.operator v‖) :
    ∃ L₀ K : ℝ, 1 ≤ L₀ ∧ 0 < K ∧
      ∀ (g : TimeGrid) (s : Orientation) (w : TimeWeight) (h : TimeWeightRegularity w g β)
        (L τ : ℝ) (hLpos : 0 < L), L₀ ≤ L → |τ| ≤ τStar →
        ∀ (hw : ∀ t, ∀ u : b.domain, (ρ.multiplier w τ t).map (u : Lp ℝ 2 ν) ∈ b.domain)
          (hξ : ∀ t, ∀ u : b.domain, (ρ.neg.multiplier w (-τ) t).map (u : Lp ℝ 2 ν) ∈ b.domain),
        (∀ t (v : b.domain), ‖allowedCommutatorPath b.operator ρ w τ hw hξ (fun _ => v) t‖ ≤
          Ccomm*∑ k : Fin (2*m), w.q t^(2*m-k.val)*
            ‖WeakSobolevJet.field k.castSucc (domainSobolevJet hS hν hD v)‖) →
        ∀ p : b.PeriodicGraph g,
        let M := ρ.timeMap g w τ h.aestronglyMeasurable
        let μ := h.shiftMultiplier m L hLpos
        let J := fun t => domainSobolevJet hS hν hD
          (p.toTrajectory.domainValue t)
        MemLp J 2 g.timeMeasure ∧
          ‖M p.val.2.1‖+WeakSobolevJet.spacetimeParameterNorm g w.q (ρ.multiplier w τ) J ≤
            K*‖M (b.evolution g s μ p)‖ := by
  have hGraphParameters := interpolated_parameter_graph_uniform hS hν hD b.operator
    hbounded ρ hρ Ci Creg Ccomm hCi hCcomm hI hell
  let H := hGraphParameters.choose
  have hGraphParametersSpec := hGraphParameters.choose_spec
  let K := hGraphParametersSpec.choose
  have hGraphParametersSpecSpec := hGraphParametersSpec.choose_spec
  have hH := hGraphParametersSpecSpec.1
  have hK := hGraphParametersSpecSpec.2.1
  have hR := hGraphParametersSpecSpec.2.2
  have hFirstThreshold := continuous_shift_margin_uniform m hm H
  let L₁ := hFirstThreshold.choose
  have hFirstThresholdSpec := hFirstThreshold.choose_spec
  have hL₁ := hFirstThresholdSpec.1
  have hshift := hFirstThresholdSpec.2
  have hSecondThreshold := b.interpolated_weighted_shift_graph_uniform
    hS hbounded hν hD ρ hρ hm Ci Creg Ccomm β τStar hCi hCcomm hβ hτStar hI hell
  let L₂ := hSecondThreshold.choose
  have hSecondThresholdSpec := hSecondThreshold.choose_spec
  have hL₂ := hSecondThresholdSpec.1
  have hgraph := hSecondThresholdSpec.2
  refine ⟨max L₁ L₂,60+60*(2*m+1)*K,hL₁.trans (le_max_left _ _),by positivity,?_⟩
  intro g s w h L τ hLpos hL hτ hw hξ hA2 p M μ J
  have hJ : MemLp J 2 g.timeMeasure := p.toTrajectory.domainSobolev_L2 hS hν hD Creg hell
  have hlow : ∀ᵐ t ∂g.timeMeasure, H*w.q t^(2*m) ≤ μ.value t :=
    Filter.Eventually.of_forall fun t => by
      change H*w.q t^(2*m) ≤ (L*w.q t)^(2*m)
      rw [mul_pow]
      exact mul_le_mul_of_nonneg_right (hshift L ((le_max_left _ _).trans hL))
        (pow_nonneg (w.nonneg t) _)
  have hsum : WeakSobolevJet.spacetimeParameterNorm g w.q (ρ.multiplier w τ) J ≤
      (2*m+1)*K*(‖M p.val.2.2‖+‖μ.map (M (g.pathL2 p.val.1))‖) := by
    have hpoint : ∀ᵐ t ∂g.timeMeasure,
        WeakSobolevJet.parameterNorm (w.q t) (ρ.multiplier w τ t) (J t) ≤
          K * (‖M p.val.2.2 t‖ + ‖μ.map (M (g.pathL2 p.val.1)) t‖) := by
      filter_upwards [hlow,p.toTrajectory_operator_ae,p.toTrajectory.domainValue_ae,
        g.pathL2_ae p.val.1,ρ.timeMap_ae g w τ h.aestronglyMeasurable p.val.2.2,
        ρ.timeMap_ae g w τ h.aestronglyMeasurable (g.pathL2 p.val.1),
        μ.map_ae (M (g.pathL2 p.val.1))] with t ht hA hDval hval hMA hMv hμ
      have he := hR w τ t (μ.value t) ht (hw t) (hξ t) (hA2 t) (p.toTrajectory.domainValue t)
      change M p.val.2.2 t = _ at hMA
      change M (g.pathL2 p.val.1) t = _ at hMv
      change g.pathL2 p.val.1 t = p.toTrajectory.value t at hval
      rw [hMA,hμ,hMv,hval,← hDval,← hA]
      exact he
    simpa only [Nat.cast_mul, Nat.cast_ofNat] using
      WeakSobolevJet.spacetimeParameterNorm_le_two g w ρ τ h.aestronglyMeasurable hJ
        (M p.val.2.2) (μ.map (M (g.pathL2 p.val.1))) hK.le hpoint
  have hg := hgraph g s w h L τ hLpos ((le_max_right _ _).trans hL) hτ hw hξ hA2 p
  refine ⟨hJ,?_⟩
  have hd0 := norm_nonneg (M p.val.2.1)
  have hx0 := norm_nonneg (M p.val.2.2)
  have hy0 := norm_nonneg (μ.map (M (g.pathL2 p.val.1)))
  change ‖M p.val.2.1‖+‖M p.val.2.2‖+‖μ.map (M (g.pathL2 p.val.1))‖ ≤
    60*‖M (b.evolution g s μ p)‖ at hg
  have hmul := mul_le_mul_of_nonneg_left
    (show ‖M p.val.2.2‖+‖μ.map (M (g.pathL2 p.val.1))‖ ≤ 60*‖M (b.evolution g s μ p)‖ by linarith)
    (show 0 ≤ (2*m+1)*K by positivity)
  nlinarith
end Carleman.CoerciveForm
