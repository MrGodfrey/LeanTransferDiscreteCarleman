module

public import Carleman.Spatial.BoxDirichletRegularity
public import Carleman.Weights.DirichletAllowedData
public import Carleman.Section3.OriginalWeights
import Carleman.Spatial.FiniteHalfspaceRegularity

/-! The original box Dirichlet operator supplies the full spatial analytic
data, with its canonical H2 jet and constants chosen before all time weights. -/
public noncomputable section

open MeasureTheory Set
namespace Carleman
variable {d : ℕ}

theorem box_dirichlet_graph_estimate (hd : 0 < d) (lo hi : Fin d → ℝ)
    (hpos : ∀ i, lo i < hi i) :
    let hS := openCoordinateBox_isOpen lo hi
    let a := boundedDirichletOriginalForm hS hd (openCoordinateBox_isBounded lo hi)
    let hD := box_dirichlet_domain_le_h2 hd lo hi hpos
    ∃ Creg > (0:ℝ), ∀ z : a.model.domain,
      ‖domainSobolevJet hS (ae_restrict_mem hS.measurableSet) hD z‖ ≤
        Creg*‖a.model.operator z‖ := by
  exact dirichlet_graph_estimate_of_weak_estimate (openCoordinateBox_isOpen lo hi) hd
    (openCoordinateBox_isBounded lo hi) (box_dirichlet_domain_le_h2 hd lo hi hpos)
    (exists_box_dirichlet_H2_estimate hd lo hi hpos)

theorem box_analytic_data_uniform (hd : 0 < d) (lo hi : Fin d → ℝ)
    (hpos : ∀ i, lo i < hi i)
    (ρ : SpatialProfile (volume.restrict (openCoordinateBox lo hi)))
    (hρ : SmoothOnClosure ρ.value (openCoordinateBox lo hi)) :
    let hS := openCoordinateBox_isOpen lo hi
    let a := boundedDirichletOriginalForm hS hd (openCoordinateBox_isBounded lo hi)
    let hD := box_dirichlet_domain_le_h2 hd lo hi hpos
    ∃ Creg > (0:ℝ), ∃ C Ccomm : ℝ, 1 ≤ C ∧ 0 < Ccomm ∧
      (∀ z : a.model.domain,
        ‖domainSobolevJet hS (ae_restrict_mem hS.measurableSet) hD z‖ ≤ Creg*‖a.model.operator z‖) ∧
      ∀ (w : TimeWeight) (τStar : ℝ),
        Section3.AllowedFamily hS (ae_restrict_mem hS.measurableSet)
          (dirichletSubspace_sobolev (openCoordinateBox lo hi)) hD
          a.scalarForm a.model.operator ρ w (1/2) C Ccomm τStar := by
  have regularity := box_dirichlet_graph_estimate hd lo hi hpos
  have weights := dirichlet_allowed_family_uniform (openCoordinateBox_isOpen lo hi) hd
    (openCoordinateBox_isBounded lo hi) ρ hρ
  have constants := weights.choose_spec.choose_spec
  exact ⟨regularity.choose,regularity.choose_spec.1,weights.choose,weights.choose_spec.choose,
    constants.1,constants.2.1,regularity.choose_spec.2,
    fun w τStar => constants.2.2 (box_dirichlet_domain_le_h2 hd lo hi hpos) w τStar⟩

theorem box_analytic_realization (hd : 0 < d) (lo hi : Fin d → ℝ)
    (hpos : ∀ i, lo i < hi i) (f : SpatialCoordinates d → ℝ)
    (hf : SmoothOnClosure f (openCoordinateBox lo hi)) :
    let hS := openCoordinateBox_isOpen lo hi
    let a := boundedDirichletOriginalForm hS hd (openCoordinateBox_isBounded lo hi)
    let hD := box_dirichlet_domain_le_h2 hd lo hi hpos
    ∃ ρ : SpatialProfile (volume.restrict (openCoordinateBox lo hi)), ρ.value=f ∧
      ∃ Creg > (0:ℝ), ∃ C Ccomm : ℝ, 1 ≤ C ∧ 0 < Ccomm ∧
      (∀ z : a.model.domain,
        ‖domainSobolevJet hS (ae_restrict_mem hS.measurableSet) hD z‖ ≤ Creg*‖a.model.operator z‖) ∧
      ∀ (w : TimeWeight) (τStar : ℝ),
        Section3.AllowedFamily hS (ae_restrict_mem hS.measurableSet)
          (dirichletSubspace_sobolev (openCoordinateBox lo hi)) hD
          a.scalarForm a.model.operator ρ w (1/2) C Ccomm τStar := by
  have profile := exists_profile_of_smooth (openCoordinateBox_isOpen lo hi)
    (openCoordinateBox_isBounded lo hi) f hf
  have smooth : SmoothOnClosure profile.choose.value (openCoordinateBox lo hi) := by
    rwa [profile.choose_spec]
  exact ⟨profile.choose,profile.choose_spec,box_analytic_data_uniform hd lo hi hpos _ smooth⟩

end Carleman
