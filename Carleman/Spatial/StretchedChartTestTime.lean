module

public import Carleman.Spatial.StretchedProfileBounds
public import Carleman.Spatial.StretchedRefinement

/-! Time-dependent physical testing for a fixed smooth profile on the chart box. -/
public noncomputable section

open MeasureTheory Set
namespace Carleman.StretchedCartesian
variable {d : ℕ}
namespace ChartFamily
variable (F : ChartFamily d)

/-- With the physical profile fixed before every grid, each of its measured-domain
realizations satisfies the uniform two-sided quadratic and time-derivative estimates. -/
theorem chart_test_time (hd : 0 < d) {β τStar : ℝ} (hβ : 0 < β) (hτ : 0 ≤ τStar)
    (ρ : SpatialCoordinates d → ℝ) (hρ : ContDiffOn ℝ 1 ρ (closure
      (openCoordinateBox (fun j => F.coord j 0) (fun j => F.coord j 1)))) :
    ∃ C > (0:ℝ), ∀ (N : Fin d → ℕ) (_ : ∀ j, 0 < N j),
      let G := F.grid N
      ∀ p : SpatialProfile (volume.restrict G.domain), p.value = ρ →
      ∀ (w : TimeWeight) (g : TimeGrid) (H : TimeWeightRegularity w g β) (τ η t : ℝ),
      |τ| ≤ τStar → |η| = 1 → t ∈ Set.Icc 0 g.period → F.meshSize N*w.q t ≤ 1 →
      let σ := (p.scaled η).multiplier w τ t
      ∀ f : CartesianInteriorIndex N → ℝ,
        (σ.seminorm (G.reconstruction f))^2 ≤ C*G.nodePair f (G.testOperator p.value w τ η t f) ∧
        G.nodePair f (G.testOperator p.value w τ η t f) ≤ C*(σ.seminorm (G.reconstruction f))^2 ∧
        |G.nodePair f (G.testDerivative p.value H τ η t f)| ≤
          C*(w.q t * σ.seminorm (G.reconstruction f))^2 := by
  have profile := F.fixed_profile_bounds ρ hρ
  let L := profile.choose
  let R := profile.choose_spec.2.choose
  have hL : 1 ≤ L := profile.choose_spec.1
  have hR : 0 ≤ R := profile.choose_spec.2.choose_spec.1
  have bound := F.physical_test_time (zero_le_one.trans hL) hR hβ hτ
  refine ⟨bound.choose,bound.choose_spec.1,?_⟩
  intro N hN G p hp
  have H := profile.choose_spec.2.choose_spec.2 N hN
  have hlip : ∀ x ∈ closure G.domain, ∀ y ∈ closure G.domain,
      |p.value x-p.value y| ≤ L*dist x y := hp.symm ▸ H.1
  have hnode : ∀ i, |p.value (G.node (cartesianInteriorLatticeIndex N i))| ≤ R := hp.symm ▸ H.2
  exact bound.choose_spec.2 N (F.meshSize N) (F.meshSize_pos hd N hN)
    (F.step_le_meshSize N) p hlip hnode

end ChartFamily
end Carleman.StretchedCartesian
