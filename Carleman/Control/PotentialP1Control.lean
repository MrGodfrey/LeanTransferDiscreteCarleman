module

public import Carleman.Control.PotentialP1Transfer
public import Carleman.Control.PhysicalIntervalQClass
public import Carleman.Control.PhysicalControlConclusion

/-! Physical observability and regional control for P1 heat with an integrated potential. -/
public noncomputable section

open MeasureTheory Set
open scoped BigOperators
namespace Carleman.Physical
attribute [local instance] Classical.propDecidable
variable {d : ℕ}

/-- Physical observability and regional controls for the P1 heat equation including its fixed
nonnegative spatial potential in the stiffness and allowing additional bounded time-step potentials.
The constants for the terminal remainder are uniform over the admissible discretizations. -/
theorem finite_halfspace_p1_positive_potential_physical_control_of_finite
    {κidx : Type*} [Finite κidx]
    (hdim : d + 1 ≤ 3)
    (L : κidx → SpatialCoordinates (d + 1) →L[ℝ] ℝ) (offset : κidx → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, offset i<L i x})
    (potential : BoundedMultiplier (volume.restrict {x | ∀ i, offset i < L i x}))
    (hpos : ∀ᵐ x ∂volume.restrict {x | ∀ i, offset i < L i x}, 0 ≤ potential.value x)
    {ω : Set (SpatialCoordinates (d + 1))} (hω : IsOpen ω) (hne : ω.Nonempty)
    (hωS : ω ⊆ {x | ∀ i, offset i<L i x})
    (shape cmesh Bmesh γ : ℝ) (hshape : 0 < shape) (hcmesh : 0 < cmesh) (hBmesh : 0 < Bmesh)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit (d + 1)) :
    let S := {x | ∀ i, offset i<L i x}
    letI : IsFiniteMeasure (volume.restrict S) :=
      ⟨by simpa using hbounded.measure_lt_top (μ := volume)⟩
    let a := positivePotentialOriginalForm (finite_halfspace_isOpen L offset) (Nat.zero_lt_succ d)
      hbounded potential hpos
    ∃ qc κ h0 Δ0 Cb d0 : ℝ, 1 ≤ qc ∧ 0 < κ ∧ 0 < h0 ∧ h0 ≤ 1 ∧
      0 < Δ0 ∧ Δ0 ≤ 1 ∧ 0 < Cb ∧ 0 < d0 ∧
      ∀ (T Mbound : ℝ), 0 < T → 0 ≤ Mbound → ∃ Cphys : ℝ, 0 < Cphys ∧
      ∀ (ι : Type*) [Fintype ι] (M : SimplicialPartition S ι),
      let X := M.conformingSpace (dirichletSubspace S)
      let hX : X ≤ a.V := M.conformingSpace_le (dirichletSubspace S)
      M.FaceMatching → M.BoundaryFitted →
      ∀ (centers : ι → SpatialCoordinates (d+1)) (r ℓ : ι → ℝ),
        (∀ i, 0 < r i) → (∀ i, Metric.ball (centers i) (r i) ⊆ M.cell i) →
        (∀ i, M.cellDiameter i ≤ shape*r i) → (∀ i, 0 < ℓ i) →
        (∀ i, cmesh*M.cellDiameter i ≤ ℓ i) → (∀ i, ℓ i ≤ Bmesh*M.cellDiameter i) →
        (∀ i j, M.VertexNeighbors i j → ℓ j ≤ γ*ℓ i) →
        M.maxDiameter ≤ h0 →
      ∀ g : TimeGrid, g.period = T → g.dt ≤ Δ0 →
        let Smax := physicalMeshScale κ M.maxDiameter g.dt
        16*physicalBaseAmplitude Cb qc T Mbound ≤ Smax →
        Smax ≤ physicalBaseAmplitude Cb qc T Mbound*T/(4*g.dt) →
        g.dt*Mbound ≤ 1/2 → g.dt ≤ T/12 →
      ∀ (b : Fin g.steps → BoundedMultiplier (volume.restrict S)), (∀ i, (b i).bound ≤ Mbound) →
        PhysicalObservationControl g (fun i => galerkinStiffness a X hX+conformingPotential X (b i))
          (conformingRegionControl X ω) Cphys d0 Smax := by
  let S := {x | ∀ i, offset i<L i x}
  let : IsFiniteMeasure (volume.restrict S) :=
    ⟨by simpa using hbounded.measure_lt_top (μ := volume)⟩
  dsimp only
  have load := finite_halfspace_p1_positive_potential_carleman_of_finite hdim L offset hbounded
    potential hpos hω hne hωS shape cmesh Bmesh γ hshape hcmesh hBmesh hγ hΓ
  refine load.elim fun c level => ?_
  refine level.elim fun l regularity => ?_
  refine regularity.elim fun β threshold => ?_
  refine threshold.elim fun qc scale => ?_
  refine scale.elim fun κ grid => ?_
  refine grid.elim fun h0 step => ?_
  refine step.elim fun Δ0 constant => ?_
  refine constant.elim fun CCE spec => ?_
  obtain ⟨_hc,hl,hβ,_hβ1,hqc,hκ,hh0,hh01,hΔ0,hΔ01,hCCE,hload⟩ := spec
  let ρ := interiorSpatialProfile (volume.restrict S) c (zero_le_one.trans hl)
  have hneg : ∀ᵐ x ∂volume.restrict S, ρ.value x ≤ -(1:ℝ) :=
    Filter.Eventually.of_forall fun x => (interiorCarlemanProfile_bounds c
        (zero_le_one.trans hl) x).2
  have obs := conforming_observation_control_uniform (E := ℝ) ρ ω hω.measurableSet
    β qc CCE 1 hβ hqc hCCE.le zero_lt_one hneg
  refine obs.elim fun Cb damping => ?_
  refine damping.elim fun d0 estimate => ?_
  obtain ⟨hCb,hd0,hobs⟩ := estimate
  refine ⟨qc,κ,h0,Δ0,Cb,d0,hqc,hκ,hh0,hh01,hΔ0,hΔ01,hCb,hd0,?_⟩
  intro T Mbound hT hMb
  refine (hobs T Mbound hT hMb).imp fun Cphys physical => ?_
  refine ⟨physical.1,?_⟩
  have hdata := physical.2
  intro ι _ M hM hBnd centers r ℓ hr hball hsh hℓ hlow hupp hg hmesh g hgT hdt hS hmeshS hsmall hdtT
  let Smax := physicalMeshScale κ M.maxDiameter g.dt
  intro b hb
  let a := positivePotentialOriginalForm (finite_halfspace_isOpen L offset) (Nat.zero_lt_succ d)
    hbounded potential hpos
  let X := M.conformingSpace (dirichletSubspace S)
  let hX : X ≤ a.V := M.conformingSpace_le (dirichletSubspace S)
  exact hdata X g hgT Smax hS hmeshS hsmall hdtT (galerkinStiffness a X hX)
    (galerkinStiffness_symmetric a X hX) (galerkinStiffness_nonneg a X hX) b hb
    (fun w hw hmax => (hload ι M hM hBnd centers r ℓ hr hball hsh hℓ hlow hupp hg hmesh
      g w hw.toInterval hdt hmax).2.2)

/-- The enumerated version of `finite_halfspace_p1_positive_potential_physical_control_of_finite`.
  -/
theorem finite_halfspace_p1_positive_potential_physical_control
    {d : ℕ} {κidx : Type*} [Fintype κidx] :
    type_of% (@finite_halfspace_p1_positive_potential_physical_control_of_finite d κidx
      inferInstance) :=
  @finite_halfspace_p1_positive_potential_physical_control_of_finite d κidx inferInstance

end Carleman.Physical
