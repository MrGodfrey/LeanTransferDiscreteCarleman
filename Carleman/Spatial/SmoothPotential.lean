module

public import Carleman.Spatial.RawPotentialHeat
public import Carleman.Weights.IntrinsicSmoothClosure
public import Carleman.Weights.SpatialDerivatives

/-! Realizing the potential of Remark A.1 from smoothness on the closure. -/

public noncomputable section

open MeasureTheory Set

namespace Carleman

variable {d : ℕ} {S : Set (SpatialCoordinates d)}

/-- The actual multiplication potential of a function smooth up to the boundary of a bounded
open set, using the uniform bound furnished by continuity on its compact closure. -/
@[expose] def smoothClosurePotential (hS : IsOpen S) (hSbdd : Bornology.IsBounded S)
    (f : SpatialCoordinates d → ℝ) (hf : SmoothOnClosure f S) :
    BoundedMultiplier (volume.restrict S) := by
  have hmem : ∀ᵐ x ∂volume.restrict S, x ∈ closure S :=
    (ae_restrict_mem hS.measurableSet).mono fun _ hx ↦ subset_closure hx
  let ρ := SpatialProfile.ofContinuousOn f hf.1 hSbdd.isCompact_closure hmem
  exact ⟨ρ.value, ρ.measurable, ρ.bound, ρ.bound_nonneg, ρ.bounded⟩

/-- The bounded potential represents the original function at every point. -/
theorem smoothClosurePotential_value (hS : IsOpen S) (hSbdd : Bornology.IsBounded S)
    (f : SpatialCoordinates d → ℝ) (hf : SmoothOnClosure f S) :
    (smoothClosurePotential hS hSbdd f hf).value = f := rfl

/-- Nonnegativity on the open domain supplies the nonnegative multiplier in the graph and
continuous Carleman estimates. -/
theorem smoothClosurePotential_nonnegative (hS : IsOpen S) (hSbdd : Bornology.IsBounded S)
    (f : SpatialCoordinates d → ℝ) (hf : SmoothOnClosure f S) (hpos : ∀ x ∈ S, 0 ≤ f x) :
    ∀ᵐ x ∂volume.restrict S, 0 ≤ (smoothClosurePotential hS hSbdd f hf).value x :=
  (ae_restrict_mem hS.measurableSet).mono fun x hx ↦ hpos x hx

end Carleman
