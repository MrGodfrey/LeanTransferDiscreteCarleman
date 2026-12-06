module

public import Carleman.Control.FullP1FilteredLimits
public import Carleman.Control.BoxP1FilteredControl

/-! Filtered P1 controls and their continuous regional null-control limits on coordinate boxes. -/

public noncomputable section

open MeasureTheory Set

namespace Carleman.Physical

variable {d : ℕ}

/-- Weak accumulation points of filtered full P1 controls on coordinate boxes are null controls. -/
theorem box_p1_filtered_controls_null_limits (hdim : d + 1 ≤ 3)
    (lo hi : Fin (d + 1) → ℝ) (hpos : ∀ i, lo i < hi i)
    {ω : Set (SpatialCoordinates (d + 1))} (hω : IsOpen ω) (hne : ω.Nonempty)
    (hωS : ω ⊆ openCoordinateBox lo hi)
    (shape cmesh Bmesh γ : ℝ) (hshape : 0 < shape) (hcmesh : 0 < cmesh) (hBmesh : 0 < Bmesh)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit (d + 1)) :
    FullP1FilteredControlLimits (openCoordinateBox_isOpen lo hi) (openCoordinateBox_isBounded lo hi)
      ω shape cmesh Bmesh γ :=
  full_p1_filtered_controls_null_limits_of_estimate _ _ shape cmesh Bmesh γ
    (openCoordinateBox_convex lo hi) (openCoordinateBox_nonempty lo hi hpos) hω hshape
    (box_p1_filtered_observation_control hdim lo hi hpos hω hne hωS shape cmesh Bmesh γ
      hshape hcmesh hBmesh hγ hΓ)

end Carleman.Physical
