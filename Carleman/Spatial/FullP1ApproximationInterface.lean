module

public import Carleman.Spatial.WeakH2ProjectionApproximation
public import Carleman.Control.GalerkinNumericalData
public import Carleman.Weights.PrescribedNodalSuperapproximation

/-! The original N3 interface on every H² Dirichlet domain subspace, for
the actual full conforming P1 projection and inclusion reconstruction. -/
public noncomputable section

open MeasureTheory Set
namespace Carleman

theorem full_p1_weightedApproximation_interface {d : ℕ} (hdim : d ≤ 3)
    {S : Set (SpatialCoordinates d)} (hS : IsOpen S) (hc : Convex ℝ S)
    (hcompact : IsCompact (closure S)) [IsFiniteMeasure (volume.restrict S)]
    (ρ : SpatialProfile (volume.restrict S)) (hρ : ContDiffOn ℝ 1 ρ.value (closure S))
    (κ c B γ : ℝ) (hκ : 0 < κ) (hcpos : 0 < c) (hBpos : 0 < B)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit d) :
    ∃ δ > (0:ℝ), δ ≤ 1 ∧ ∃ C > (0:ℝ),
    ∀ (ι : Type*) [Fintype ι] (M : SimplicialPartition S ι),
      M.FaceMatching → M.BoundaryFitted →
    ∀ (a : ι → SpatialCoordinates d) (r ℓ : ι → ℝ),
      (∀ i, 0 < r i) → (∀ i, Metric.ball (a i) (r i) ⊆ M.cell i) →
      (∀ i, M.cellDiameter i ≤ κ*r i) → (∀ i, 0 < ℓ i) →
      (∀ i, c*M.cellDiameter i ≤ ℓ i) → (∀ i, ℓ i ≤ B*M.cellDiameter i) →
      (∀ i j, M.VertexNeighbors i j → ℓ j ≤ γ*ℓ i) →
    ∀ (D : Submodule ℝ (Lp ℝ 2 (volume.restrict S)))
      (hD : D ≤ sobolevSubspace d (2*1) (volume.restrict S) S)
      (hDV : D ≤ dirichletSubspace S) (w : TimeWeight) (g : TimeGrid) (τ η : ℝ),
      |η|=1 → M.maxDiameter*w.max ≤ δ →
      Section4.WeightedApproximation hS (ae_restrict_mem hS.measurableSet)
        (dirichletSubspace_sobolev S) hD hDV
        (Physical.conformingReconstruction (dirichletSubspace S)
          (M.conformingSpace (dirichletSubspace S)) (M.conformingSpace_le (dirichletSubspace S)))
        g (ρ.scaled η) w τ (C*M.maxDiameter) (C*M.maxDiameter^2) := by
  have approx := weak_h2_allowed_projection_approximation hdim hS hc hcompact ρ hρ
    κ c B γ hκ hcpos hBpos hγ hΓ
  let δ := approx.choose
  have hδ := approx.choose_spec.1
  have hδ1 := approx.choose_spec.2.1
  let C := approx.choose_spec.2.2.choose
  have hC := approx.choose_spec.2.2.choose_spec.1
  have hbound := approx.choose_spec.2.2.choose_spec.2
  refine ⟨δ,hδ,hδ1,C,hC,?_⟩
  intro ι _ M hM hBnd a r ℓ hr hball hshape hℓ hlow hupp hg D hD hDV w g τ η hη hm
  let hν := ae_restrict_mem (μ := volume) hS.measurableSet
  let hV := dirichletSubspace_sobolev S
  let X := M.conformingSpace (dirichletSubspace S)
  let R := Physical.conformingReconstruction (dirichletSubspace S) X (M.conformingSpace_le
      (dirichletSubspace S))
  have hpoint (t : ℝ) (v : D) :
      conformingWeightedNorm hS hν hV (w.q t) ((ρ.scaled η).multiplier w τ t)
        (Submodule.inclusion hDV v-R.Q (v : Lp ℝ 2 (volume.restrict S))) ≤
        (C*M.maxDiameter)*conformingParameterNorm hS hν hD (w.q t)
          ((ρ.scaled η).multiplier w τ t) v ∧
      ((ρ.scaled η).multiplier w τ t).seminorm
        ((v : Lp ℝ 2 (volume.restrict S))-R.RH (R.J (v : Lp ℝ 2 (volume.restrict S)))) ≤
        (C*M.maxDiameter^2)*conformingParameterNorm hS hν hD (w.q t)
          ((ρ.scaled η).multiplier w τ t) v := by
    let u := domainSobolevJet hS hν hD v
    let σ := (ρ.scaled η).multiplier w τ t
    have hu_value : WeakSobolevJet.value u = (v : Lp ℝ 2 (volume.restrict S)) :=
      domainSobolevJet_value hS hν hD v
    have hu : WeakSobolevJet.value u ∈ dirichletSubspace S := hu_value.symm ▸ hDV v.property
    have residual := hbound ι M hM hBnd a r ℓ hr hball hshape hℓ hlow hupp hg u hu
    let E := residual.choose
    have hE := residual.choose_spec.2.1
    have bounds := residual.choose_spec.2.2 w hm τ t η hη
    have htop : σ.seminorm (WeakSobolevJet.field 2 u) ≤
      WeakSobolevJet.parameterNorm (w.q t) σ u := by
      have ht := WeakSobolevJet.parameterNorm_component (w.nonneg t) σ u 2
      change (w.q t)^0*σ.seminorm (WeakSobolevJet.field 2 u) ≤ _ at ht
      simpa only [pow_zero,one_mul] using ht
    let v₀ : Lp ℝ 2 (volume.restrict S) := v
    let proj (z : Lp ℝ 2 (volume.restrict S)) : Lp ℝ 2 (volume.restrict S) :=
      X.orthogonalProjectionOnto z
    have hres : WeakSobolevJet.value E = proj v₀ - v₀ :=
      hE.trans (congrArg (fun z => proj z - z) hu_value)
    have hv : -WeakSobolevJet.value E = v₀ - proj v₀ :=
      (congrArg Neg.neg hres).trans (neg_sub _ _)
    let err := Submodule.inclusion hDV v - R.Q v₀
    have he : -E = domainSobolevJet hS hν hV err :=
      WeakSobolevJet.value_injective hS hν <|
        ((map_neg WeakSobolevJet.value E).trans hv).trans (domainSobolevJet_value hS hν hV err).symm
    constructor
    · exact le_of_eq_of_le ((congrArg (WeakSobolevJet.weightedNorm (w.q t) σ) he.symm).trans
        (WeakSobolevJet.weightedNorm_neg _ _ E))
        (bounds.2.trans (mul_le_mul_of_nonneg_left htop (mul_nonneg hC.le M.maxDiameter_nonneg)))
    · exact le_of_eq_of_le ((congrArg σ.seminorm hv.symm).trans (map_neg_eq_map σ.seminorm _))
        (bounds.1.trans (mul_le_mul_of_nonneg_left htop (mul_nonneg hC.le (sq_nonneg _))))
  exact ⟨fun t _ v => (hpoint t v).1,fun t _ v => (hpoint t v).2⟩

end Carleman
