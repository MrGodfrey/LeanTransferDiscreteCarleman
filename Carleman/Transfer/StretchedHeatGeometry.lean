module

public import Carleman.Spatial.StretchedHilbertNorms
public import Carleman.Spatial.HeatGradientExpression

/-! The heat geometry with the physical nodal and regional norms on a fixed Dirichlet domain. -/
public noncomputable section

open MeasureTheory Set
namespace Carleman.StretchedCartesian.TensorGrid

variable {d : ℕ} (G : TensorGrid d) {S : Set (SpatialCoordinates d)}

/-- A multiplier nonzero at every interior node makes the mass-weighted state norm definite. -/
theorem hilbertStateSeminorm_definite (σ : SpatialCoordinates d → ℝ)
    (hσ : ∀ i : CartesianInteriorIndex G.count, σ (G.node (cartesianInteriorLatticeIndex G.count i))
      ≠ 0) (z : G.HilbertState) (hz : G.hilbertStateSeminorm σ z = 0) : z = 0 := by
  obtain ⟨f, rfl⟩ := G.massCoordinates.surjective z
  change ‖G.hilbertWeight σ (G.massCoordinates f)‖ = 0 at hz
  rw [norm_eq_zero, G.hilbertWeight_encode, ← G.massCoordinates.map_zero] at hz
  have hf := G.massCoordinates.injective hz
  have heq : f = 0 := funext fun i => (mul_eq_zero.mp (congrFun hf i)).resolve_left (hσ i)
  rw [heq, map_zero]

/-- Restriction to an arbitrary observed region preserves definiteness of its control norm. -/
theorem hilbertControlSeminorm_definite (ω : Set (SpatialCoordinates d))
    (σ : SpatialCoordinates d → ℝ)
    (hσ : ∀ i : CartesianInteriorIndex G.count, σ (G.node (cartesianInteriorLatticeIndex G.count i))
      ≠ 0) (z : G.HilbertControl ω) (hz : G.hilbertControlSeminorm ω σ z = 0) : z = 0 := by
  have hh := G.hilbertStateSeminorm_definite σ hσ (G.hilbertExtendControl ω z) hz
  ext i
  have h := congrArg (fun u : G.HilbertState => u.ofLp i.val) hh
  change G.extendControl ω z.ofLp i.val = 0 at h
  simpa only [extendControl, LinearMap.coe_mk, AddHom.coe_mk, dite_eq_left i.property,
    WithLp.ofLp_zero, Pi.zero_apply] using h

/-- The exponential heat multiplier never vanishes at an interior physical node. -/
theorem multiplier_node_ne_zero (ρ : SpatialProfile (volume.restrict S))
    (w : TimeWeight) (t : ℝ) (i : CartesianInteriorIndex G.count) :
    (ρ.multiplier w 0 t).value (G.node (cartesianInteriorLatticeIndex G.count i)) ≠ 0 := by
  simp only [SpatialProfile.multiplier, Real.rpow_zero, one_mul]
  exact (Real.exp_pos _).ne'

/-- The fixed-domain Dirichlet heat geometry measures state and load in the physical nodal
masses and observation in the masses restricted to nodes in the physical region. -/
@[expose] def heatGeometryOn (hS : IsOpen S) (ρ : SpatialProfile (volume.restrict S))
    (w : TimeWeight) (W ω : Set (SpatialCoordinates d)) (hW : MeasurableSet W) :
    TransferGeometry (dirichletSubspace S) G.HilbertState G.HilbertState (G.HilbertControl ω)
      CarlemanExponents.heat :=
  sobolevGeometry hS (ae_restrict_mem hS.measurableSet) (dirichletSubspace_sobolev S)
    w ρ heatDifferentialFamily W hW
    (fun t => G.hilbertStateSeminorm (ρ.multiplier w 0 t).value)
    (fun t => G.hilbertStateSeminorm (ρ.multiplier w 0 t).value)
    (fun t => G.hilbertControlSeminorm ω (ρ.multiplier w 0 t).value)
    (fun t => G.hilbertStateSeminorm_definite _ (multiplier_node_ne_zero G ρ w t))
    (fun t => G.hilbertStateSeminorm_definite _ (multiplier_node_ne_zero G ρ w t))
    (fun t => G.hilbertControlSeminorm_definite ω _ (multiplier_node_ne_zero G ρ w t))

end Carleman.StretchedCartesian.TensorGrid
