import Papers.arxiv_2610_02983.Control.FiniteHalfspaceP1FilteredControl
import Papers.arxiv_2610_02983.Control.FiniteHalfspaceP1LoadCarleman
import Papers.arxiv_2610_02983.Control.FiniteHalfspaceP1PhysicalControl
import Papers.arxiv_2610_02983.Control.FullP1Realization
import Papers.arxiv_2610_02983.Control.PotentialConformingHeat
import Papers.arxiv_2610_02983.Control.PotentialP1Control
import Papers.arxiv_2610_02983.Control.PotentialP1Transfer
import Papers.arxiv_2610_02983.Control.TensorTestUniformError
import Papers.arxiv_2610_02983.Spatial.DirichletAnalyticRealization
import Papers.arxiv_2610_02983.Spatial.DirichletPositivePotential
import Papers.arxiv_2610_02983.Spatial.FiniteHalfspaceRegularity
import Papers.arxiv_2610_02983.Spatial.FiniteHalfspaceWeakHeat
import Papers.arxiv_2610_02983.Spatial.PeriodicPotentialHeat
import Papers.arxiv_2610_02983.Spatial.RawPotentialHeat
import Papers.arxiv_2610_02983.Transfer.FiniteHalfspaceHeatContinuous
import Lean.Elab.Term
open Lean Meta Elab Term
elab "compare_api% " a:ident " to " b:ident " by " mode:ident : term => do
  let candidate ← mkConstWithFreshMVarLevels (← resolveGlobalConstNoOverload a)
  let actual ← getConstInfo (← resolveGlobalConstNoOverload b)
  if actual.levelParams.length != candidate.constLevels!.length then
    throwError "universe arity mismatch"
  let statement := actual.type.instantiateLevelParams actual.levelParams candidate.constLevels!
  if mode.getId == `eq then
    mkEq candidate statement
  else
    pure <| mkApp2 (mkConst ``Iff) candidate statement

open MeasureTheory MeasureTheory.Measure Set Filter
open scoped Topology NNReal BigOperators ContDiff
noncomputable section
universe u v y

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_analytic_realization : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hb : Bornology.IsBounded {x | ∀ i, b i<ℓ i x}) {c : SpatialCoordinates d} (hc : ∀ i, b i<ℓ i c)
    (r : SpatialCoordinates d → ℝ) (hr : SmoothOnClosure r {x | ∀ i, b i<ℓ i x}),
    DirichletSpatialAnalyticData (finite_halfspace_isOpen ℓ b) hd hb
      (finite_halfspace_dirichlet_domain_le_h2 hd ℓ b hb hc) r
theorem audit_finite_halfspace_analytic_realization : compare_api% audit_old_finite_halfspace_analytic_realization to finite_halfspace_analytic_realization by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_analytic_realization
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_positive_potential_domain_and_graph : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι]
    (hd : 0 < d) (L : ι → SpatialCoordinates d →L[ℝ] ℝ) (a : ι → ℝ)
    (hSbdd : Bornology.IsBounded {x | ∀ i, a i < L i x})
    {x₀ : SpatialCoordinates d} (h₀ : ∀ i, a i < L i x₀)
    (b : BoundedMultiplier (volume.restrict {x | ∀ i, a i < L i x}))
    (hb : ∀ᵐ x ∂volume.restrict {x | ∀ i, a i < L i x}, 0 ≤ b.value x),
    let S := {x | ∀ i, a i < L i x}
    let Q := dirichletPositivePotential (finite_halfspace_isOpen L a) hd hSbdd b hb
    Q.domain = sobolevSubspace d 2 (volume.restrict S) S ⊓ dirichletSubspace S ∧
      ∃ C > (0 : ℝ), ∀ z : Q.domain, ∃ u : WeakSobolevJet d 2 (volume.restrict S) S,
        WeakSobolevJet.value u = (z : Lp ℝ 2 (volume.restrict S)) ∧ ‖u‖ ≤ C * ‖Q.operator z‖
theorem audit_finite_halfspace_positive_potential_domain_and_graph : compare_api% audit_old_finite_halfspace_positive_potential_domain_and_graph to finite_halfspace_positive_potential_domain_and_graph by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_positive_potential_domain_and_graph
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_heat_continuous_data : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hb : Bornology.IsBounded {x | ∀ i, b i<ℓ i x})
    {W : Set (SpatialCoordinates d)} (hW : IsOpen W) (hne : W.Nonempty)
    (hWS : W ⊆ {x | ∀ i, b i<ℓ i x}),
    ∃ (c : SpatialCoordinates d) (l β qc C : ℝ), c ∈ W ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < C ∧
      (∀ x, -2 < interiorCarlemanProfile c l x ∧ interiorCarlemanProfile c l x ≤ -1) ∧
      let B := boundedDirichletOriginalForm (finite_halfspace_isOpen ℓ b) hd
        hb
      let ρ := interiorSpatialProfile (volume.restrict ({x | ∀ i,
        b i<ℓ i x})) c (zero_le_one.trans hl)
      ∀ (X : Type u) [NormedAddCommGroup X] [InnerProductSpace ℝ X]
        (F : Type v) [AddCommGroup F] [Module ℝ F]
        (Y : Type y) [AddCommGroup Y] [Module ℝ Y]
        (state : ℝ → Seminorm ℝ X) (load : ℝ → Seminorm ℝ F) (control : ℝ → Seminorm ℝ Y)
        (hstate : ∀ t z, state t z = 0 → z = 0)
        (hload : ∀ t z, load t z = 0 → z = 0)
        (hcontrol : ∀ t z, control t z = 0 → z = 0)
        (g : TimeGrid) (w : TimeWeight), IntervalQClass w.q g.period β qc →
      let p := sobolevGeometry (a := CarlemanExponents.heat) (finite_halfspace_isOpen ℓ b)
        (ae_restrict_mem (finite_halfspace_isOpen ℓ b).measurableSet) B.sobolev w ρ
        heatDifferentialFamily W hW.measurableSet state load control hstate hload hcontrol
      ∀ (s : Orientation) (U : PeriodicWeakTrajectory g B.model.domain B.model.operator),
        p.continuousEnergy g (p.trajectory g B.domain_le U) ≤ C *
          (timeSq g w.q 0 p.space (fun t => s.sign • U.derivative t+B.model.operator
              (U.domainValue t))+
            timeSq g w.q CarlemanExponents.heat.o p.observation
              (fun t => (U.domainValue t : Lp ℝ 2 (volume.restrict ({x | ∀ i, b i<ℓ i x})))))
theorem audit_finite_halfspace_heat_continuous_data : compare_api% audit_old_finite_halfspace_heat_continuous_data to finite_halfspace_heat_continuous_data by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_heat_continuous_data
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983.Physical
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_p1_filtered_observation_control : Prop :=
  ∀ {d : ℕ} {κidx : Type*} [Fintype κidx]
    (hdim : d + 1 ≤
    3)
    (L : κidx → SpatialCoordinates (d + 1) →L[ℝ] ℝ) (offset : κidx → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, offset i<L i x})
    {«ω» : Set (SpatialCoordinates (d + 1))} (hω : IsOpen «ω») (hne : «ω».Nonempty)
    (hωS : «ω» ⊆ {x | ∀ i, offset i<L i x})
    (shape cmesh Bmesh γ : ℝ) (hshape : 0 < shape) (hcmesh : 0 < cmesh) (hBmesh : 0 < Bmesh)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit (d + 1)),
    let S := {x | ∀ i, offset i<L i x}
    letI : IsFiniteMeasure (volume.restrict S) :=
      ⟨by simpa using hbounded.measure_lt_top (μ := volume)⟩
    let a := boundedDirichletOriginalForm (finite_halfspace_isOpen L offset) (Nat.zero_lt_succ d)
      hbounded
    ∃ qc κ h0 Δ0 Cb d0 : ℝ, 1 ≤ qc ∧ 0 < κ ∧ 0 < h0 ∧ h0 ≤ 1 ∧
      0 < Δ0 ∧ Δ0 ≤ 1 ∧ 0 < Cb ∧ 0 < d0 ∧
      ∀ (T Mbound : ℝ), 0 < T → 0 ≤ Mbound → ∃ C0 : ℝ, 1 ≤ C0 ∧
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
      ∀ (θ : ℝ) (F : Submodule ℝ ↥(M.conformingSpace (dirichletSubspace S))),
        T*filterRayleigh (galerkinStiffness a X hX) F ≤ θ*d0*Smax →
        Mbound*T+Mbound^2*T^2/2+Real.log (4*C0)/2 ≤ (1-θ)*d0*Smax →
        PhysicalFilteredObservationControl g (fun i => galerkinStiffness a X hX+conformingPotential
            X (b i))
          (conformingRegionControl X «ω») C0 θ d0 Smax F
theorem audit_finite_halfspace_p1_filtered_observation_control : compare_api% audit_old_finite_halfspace_p1_filtered_observation_control to finite_halfspace_p1_filtered_observation_control by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_p1_filtered_observation_control
end Papers.arxiv_2610_02983.Physical

namespace Papers.arxiv_2610_02983.Physical
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_p1_physical_load_carleman : Prop :=
  ∀ {d : ℕ} {κidx : Type*} [Fintype κidx] (hdim : d + 1 ≤ 3)
    (L : κidx → SpatialCoordinates (d + 1) →L[ℝ] ℝ) (b : κidx → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, b i<L i x})
    {«ω» : Set (SpatialCoordinates (d + 1))} (hω : IsOpen «ω») (hne : «ω».Nonempty)
    (hωS : «ω» ⊆ {x | ∀ i, b i<L i x})
    (shape cmesh Bmesh γ : ℝ) (hshape : 0 < shape) (hcmesh : 0 < cmesh) (hBmesh : 0 < Bmesh)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit (d + 1)),
    let S := {x | ∀ i, b i<L i x}
    letI : IsFiniteMeasure (volume.restrict S) :=
      ⟨by simpa using hbounded.measure_lt_top (μ := volume)⟩
    let a := boundedDirichletOriginalForm (finite_halfspace_isOpen L b) (Nat.zero_lt_succ d)
      hbounded
    ∃ (c : SpatialCoordinates (d+1)) (l β qc κ h0 Δ0 C : ℝ), c ∈ «ω» ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < κ ∧ 0 < h0 ∧ h0 ≤ 1 ∧ 0 < Δ0 ∧ Δ0 ≤ 1 ∧ 0 < C ∧
      let ρ := interiorSpatialProfile (volume.restrict S) c (zero_le_one.trans hl)
      ∀ (ι : Type*) [Fintype ι] (M : SimplicialPartition S ι),
        M.FaceMatching → M.BoundaryFitted →
      ∀ (centers : ι → SpatialCoordinates (d+1)) (r ℓ : ι → ℝ),
        (∀ i, 0 < r i) → (∀ i, Metric.ball (centers i) (r i) ⊆ M.cell i) →
        (∀ i, M.cellDiameter i ≤ shape*r i) → (∀ i, 0 < ℓ i) →
        (∀ i, cmesh*M.cellDiameter i ≤ ℓ i) → (∀ i, ℓ i ≤ Bmesh*M.cellDiameter i) →
        (∀ i j, M.VertexNeighbors i j → ℓ j ≤ γ*ℓ i) →
        M.maxDiameter ≤ h0 →
      ∀ (g : TimeGrid) (w : TimeWeight), IntervalQClass w.q g.period β qc → g.dt ≤ Δ0 →
        w.max ≤ κ*min (M.maxDiameter^(-(4/5:ℝ))) (g.dt^(-(2/5:ℝ))) →
      let X := M.conformingSpace (dirichletSubspace S)
      let hX := M.conformingSpace_le (dirichletSubspace S)
      PhysicalLoadCarleman ρ w g (galerkinStiffness a X hX) X.subtype
        (conformingAmbientControl X «ω» hω.measurableSet).adjoint.toLinearMap
        X.orthogonalProjectionOnto.toLinearMap C
theorem audit_finite_halfspace_p1_physical_load_carleman : compare_api% audit_old_finite_halfspace_p1_physical_load_carleman to finite_halfspace_p1_physical_load_carleman by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_p1_physical_load_carleman
end Papers.arxiv_2610_02983.Physical

namespace Papers.arxiv_2610_02983.Physical
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_p1_physical_observation_control : Prop :=
  ∀ {d : ℕ} {κidx : Type*} [Fintype κidx]
    (hdim : d + 1 ≤
    3)
    (L : κidx → SpatialCoordinates (d + 1) →L[ℝ] ℝ) (offset : κidx → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, offset i<L i x})
    {«ω» : Set (SpatialCoordinates (d + 1))} (hω : IsOpen «ω») (hne : «ω».Nonempty)
    (hωS : «ω» ⊆ {x | ∀ i, offset i<L i x})
    (shape cmesh Bmesh γ : ℝ) (hshape : 0 < shape) (hcmesh : 0 < cmesh) (hBmesh : 0 < Bmesh)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit (d + 1)),
    let S := {x | ∀ i, offset i<L i x}
    letI : IsFiniteMeasure (volume.restrict S) :=
      ⟨by simpa using hbounded.measure_lt_top (μ := volume)⟩
    let a := boundedDirichletOriginalForm (finite_halfspace_isOpen L offset) (Nat.zero_lt_succ d)
      hbounded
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
          (conformingRegionControl X «ω») Cphys d0 Smax
theorem audit_finite_halfspace_p1_physical_observation_control : compare_api% audit_old_finite_halfspace_p1_physical_observation_control to finite_halfspace_p1_physical_observation_control by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_p1_physical_observation_control
end Papers.arxiv_2610_02983.Physical

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_dirichlet_domain_le_h2 : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hb : Bornology.IsBounded {x | ∀ i, b i<ℓ i x}) {c : SpatialCoordinates d} (hc : ∀ i,
      b i<ℓ i c),
    (boundedDirichletOriginalForm (finite_halfspace_isOpen ℓ b) hd hb).model.domain≤
      sobolevSubspace d 2 (volume.restrict {x | ∀ i, b i<ℓ i x}) {x | ∀ i, b i<ℓ i x}
theorem audit_finite_halfspace_dirichlet_domain_le_h2 : compare_api% audit_old_finite_halfspace_dirichlet_domain_le_h2 to finite_halfspace_dirichlet_domain_le_h2 by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_dirichlet_domain_le_h2
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_dirichlet_domain_eq_h2 : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hb : Bornology.IsBounded {x | ∀ i, b i<ℓ i x}) {c : SpatialCoordinates d} (hc : ∀ i,
      b i<ℓ i c),
    (boundedDirichletOriginalForm (finite_halfspace_isOpen ℓ b) hd hb).model.domain=
      sobolevSubspace d 2 (volume.restrict {x | ∀ i, b i<ℓ i x}) {x | ∀ i, b i<ℓ i x} ⊓
        dirichletSubspace {x | ∀ i, b i<ℓ i x}
theorem audit_finite_halfspace_dirichlet_domain_eq_h2 : compare_api% audit_old_finite_halfspace_dirichlet_domain_eq_h2 to finite_halfspace_dirichlet_domain_eq_h2 by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_dirichlet_domain_eq_h2
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_dirichlet_graph_estimate : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hb : Bornology.IsBounded {x | ∀ i, b i<ℓ i x}) {c : SpatialCoordinates d} (hc : ∀ i,
      b i<ℓ i c),
    let hS := finite_halfspace_isOpen ℓ b
    let a := boundedDirichletOriginalForm hS hd hb
    let hD := finite_halfspace_dirichlet_domain_le_h2 hd ℓ b hb hc
    ∃ Creg > (0:ℝ), ∀ z : a.model.domain,
      ‖domainSobolevJet hS (ae_restrict_mem hS.measurableSet) hD z‖≤Creg*‖a.model.operator z‖
theorem audit_finite_halfspace_dirichlet_graph_estimate : compare_api% audit_old_finite_halfspace_dirichlet_graph_estimate to finite_halfspace_dirichlet_graph_estimate by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_dirichlet_graph_estimate
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_weak_C2_heat_both_signs : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, b i<ℓ i x})
    {W : Set (SpatialCoordinates d)} (hW : IsOpen W) (hne : W.Nonempty)
    (hWS : W ⊆ {x | ∀ i, b i<ℓ i x}),
    ∃ (c : SpatialCoordinates d) (l β qc C : ℝ), c ∈ W ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < C ∧
      (∀ x, -2 < interiorCarlemanProfile c l x ∧ interiorCarlemanProfile c l x ≤ -1) ∧
      ∀ (g : TimeGrid) (w : TimeWeight), ContDiffOn ℝ 2 w.q (Icc 0 g.period) →
      w.q 0=w.q g.period →
      derivWithin w.q (Icc 0 g.period) 0=derivWithin w.q (Icc 0 g.period) g.period →
      derivWithin (derivWithin w.q (Icc 0 g.period)) (Icc 0 g.period) 0=
        derivWithin (derivWithin w.q (Icc 0 g.period)) (Icc 0 g.period) g.period →
      (∀ t ∈ Icc 0 g.period, qc ≤ w.q t) →
      (∀ t ∈ Icc 0 g.period, |derivWithin w.q (Icc 0 g.period) t| ≤ β*(w.q t)^2) →
      (∀ t ∈ Icc 0 g.period,
        |derivWithin (derivWithin w.q (Icc 0 g.period)) (Icc 0 g.period) t| ≤ β^2*(w.q t)^3) →
      ∀ ε : ℝ, (ε=1 ∨ ε=-1) →
      let ρ := interiorSpatialProfile (volume.restrict {x | ∀ i,
        b i<ℓ i x}) c (zero_le_one.trans hl)
      ∀ p : (boundedDirichletOriginalForm (finite_halfspace_isOpen ℓ b) hd
          hbounded).model.PeriodicGraph g,
        dirichletHeatLeft (finite_halfspace_isOpen ℓ b) hd
          hbounded g ρ w p ≤
        C*dirichletHeatRight (finite_halfspace_isOpen ℓ b) hd
          hbounded g ρ w ε W hW.measurableSet p
theorem audit_finite_halfspace_weak_C2_heat_both_signs : compare_api% audit_old_finite_halfspace_weak_C2_heat_both_signs to finite_halfspace_weak_C2_heat_both_signs by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_weak_C2_heat_both_signs
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_weak_interval_C2_heat_both_signs : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, b i<ℓ i x})
    {W : Set (SpatialCoordinates d)} (hW : IsOpen W) (hne : W.Nonempty)
    (hWS : W ⊆ {x | ∀ i, b i<ℓ i x}),
    ∃ (c : SpatialCoordinates d) (l β qc C : ℝ), c ∈ W ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < C ∧
      (∀ x, -2 < interiorCarlemanProfile c l x ∧ interiorCarlemanProfile c l x ≤ -1) ∧
      ∀ (g : TimeGrid) (q : ℝ → ℝ), ContDiffOn ℝ 2 q (Icc 0 g.period) →
      q 0=q g.period →
      derivWithin q (Icc 0 g.period) 0=derivWithin q (Icc 0 g.period) g.period →
      derivWithin (derivWithin q (Icc 0 g.period)) (Icc 0 g.period) 0=
        derivWithin (derivWithin q (Icc 0 g.period)) (Icc 0 g.period) g.period →
      (∀ t ∈ Icc 0 g.period, qc ≤ q t) →
      (∀ t ∈ Icc 0 g.period, |derivWithin q (Icc 0 g.period) t| ≤ β*(q t)^2) →
      (∀ t ∈ Icc 0 g.period,
        |derivWithin (derivWithin q (Icc 0 g.period)) (Icc 0 g.period) t| ≤ β^2*(q t)^3) →
      ∀ ε : ℝ, (ε=1 ∨ ε=-1) →
      let ρ := interiorSpatialProfile (volume.restrict {x | ∀ i,
        b i<ℓ i x}) c (zero_le_one.trans hl)
      ∀ p : (boundedDirichletOriginalForm (finite_halfspace_isOpen ℓ b) hd
          hbounded).model.PeriodicGraph g,
        dirichletIntervalHeatLeft (finite_halfspace_isOpen ℓ b) hd
          hbounded g ρ q p ≤
        C*dirichletIntervalHeatRight (finite_halfspace_isOpen ℓ b) hd
          hbounded g ρ q ε W hW.measurableSet p
theorem audit_finite_halfspace_weak_interval_C2_heat_both_signs : compare_api% audit_old_finite_halfspace_weak_interval_C2_heat_both_signs to finite_halfspace_weak_interval_C2_heat_both_signs by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_weak_interval_C2_heat_both_signs
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_original_weak_C2_heat_both_signs : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, b i<ℓ i x})
    {W : Set (SpatialCoordinates d)} (hW : IsOpen W) (hne : W.Nonempty)
    (hWS : W ⊆ {x | ∀ i, b i<ℓ i x}),
    ∃ (c : SpatialCoordinates d) (l β qc C : ℝ), c ∈ W ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < C ∧
      (∀ x, -2 < interiorCarlemanProfile c l x ∧ interiorCarlemanProfile c l x ≤ -1) ∧
      ∀ (g : TimeGrid) (q : ℝ → ℝ), ContDiffOn ℝ 2 q (Icc 0 g.period) →
      q 0=q g.period →
      derivWithin q (Icc 0 g.period) 0=derivWithin q (Icc 0 g.period) g.period →
      derivWithin (derivWithin q (Icc 0 g.period)) (Icc 0 g.period) 0=
        derivWithin (derivWithin q (Icc 0 g.period)) (Icc 0 g.period) g.period →
      (∀ t ∈ Icc 0 g.period, qc ≤ q t) →
      (∀ t ∈ Icc 0 g.period, |derivWithin q (Icc 0 g.period) t| ≤ β*(q t)^2) →
      (∀ t ∈ Icc 0 g.period,
        |derivWithin (derivWithin q (Icc 0 g.period)) (Icc 0 g.period) t| ≤ β^2*(q t)^3) →
      ∀ ε : ℝ, (ε=1 ∨ ε=-1) →
      let B := (boundedDirichletOriginalForm (finite_halfspace_isOpen ℓ b) hd
        hbounded).model
      let ρ := interiorSpatialProfile (volume.restrict {x | ∀ i,
        b i<ℓ i x}) c (zero_le_one.trans hl)
      ∀ u : PeriodicWeakTrajectory g B.domain B.operator,
        timeSq g q 3 (fun t => (ρ.expMultiplier (q t)).seminorm) u.value+
          timeSq g q 1 (fun t => (ρ.expMultiplier (q t)).seminorm)
            (fun t => WeakSobolevJet.field 1 (dirichletDomainJet (finite_halfspace_isOpen ℓ b)
              hd hbounded (u.domainValue t))) ≤
        C*(timeSq g q 0 (fun t => (ρ.expMultiplier (q t)).seminorm)
            (fun t => ε • u.derivative t+B.operator (u.domainValue t))+
          timeSq g q 3 (fun t => (ρ.expMultiplier (q t)).seminorm)
            (fun t => (BoundedMultiplier.cutoff W hW.measurableSet).map (u.value t)))
theorem audit_finite_halfspace_original_weak_C2_heat_both_signs : compare_api% audit_old_finite_halfspace_original_weak_C2_heat_both_signs to finite_halfspace_original_weak_C2_heat_both_signs by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_original_weak_C2_heat_both_signs
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_p1_realization : Prop :=
  ∀ {d : ℕ} {κidx : Type*} [Fintype κidx]
    (hdpos : 0 < d) (hdim : d ≤ 3)
    (L : κidx → SpatialCoordinates d →L[ℝ] ℝ) (b : κidx → ℝ)
    (hb : Bornology.IsBounded {x | ∀ i, b i < L i x})
    {z : SpatialCoordinates d} (hz : ∀ i, b i < L i z)
    (ρ : SpatialProfile (volume.restrict {x | ∀ i, b i < L i x}))
    (hρ : ContDiffOn ℝ 2 ρ.value (closure {x | ∀ i, b i < L i x}))
    (κ c B γ β τStar : ℝ) (hκ : 0 < κ) (hcpos : 0 < c) (hBpos : 0 < B)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit d) (hβ : 0 < β) (hτStar : 0 ≤ τStar)
    («ω₀» «ω» : Set (SpatialCoordinates d)) (hω₀ : MeasurableSet «ω₀») (hinc : «ω₀» ⊆ «ω»),
    let S := {x | ∀ i, b i < L i x}
    letI : IsFiniteMeasure (volume.restrict S) :=
      ⟨by simpa using hb.measure_lt_top (μ := volume)⟩
    let a := boundedDirichletOriginalForm (finite_halfspace_isOpen L b) hdpos hb
    let hD := finite_halfspace_dirichlet_domain_le_h2 hdpos L b hb hz
    ∃ δ > (0:ℝ), δ ≤ 1 ∧ ∃ Ctime > (0:ℝ), ∃ Csuper > (0:ℝ),
      ∃ (Capp : ℝ) (hCa : 0 < Capp),
    ∀ (ι : Type*) [Fintype ι] (M : SimplicialPartition S ι),
      M.FaceMatching → M.BoundaryFitted →
    ∀ (centers : ι → SpatialCoordinates d) (r ℓ : ι → ℝ),
      (∀ i, 0 < r i) → (∀ i, Metric.ball (centers i) (r i) ⊆ M.cell i) →
      (∀ i, M.cellDiameter i ≤ κ*r i) → (∀ i, 0 < ℓ i) →
      (∀ i, c*M.cellDiameter i ≤ ℓ i) → (∀ i, ℓ i ≤ B*M.cellDiameter i) →
      (∀ i j, M.VertexNeighbors i j → ℓ j ≤ γ*ℓ i) →
    ∀ (w : TimeWeight) (g : TimeGrid) (_H : TimeWeightRegularity w g β), M.maxDiameter*w.max ≤ δ →
    let X := M.conformingSpace (dirichletSubspace S)
    let hX := M.conformingSpace_le (dirichletSubspace S)
    Nonempty (Section5.NumericalData a hD (Physical.conformingReconstruction
        (dirichletSubspace S) X hX)
      (Physical.galerkinStiffness a X hX).toLinearMap 0 (Physical.conformingLoad
          (dirichletSubspace S) X hX)
      (Physical.conformingRegionControl X «ω»).adjoint.toLinearMap g w ρ «ω₀» hω₀
      (Physical.conformingWeightedState X ρ w) (fun t => (ρ.multiplier w 0 t).seminorm)
      (fun t => ((ρ.multiplier w 0 t).restrictMeasure Measure.restrict_le_self).seminorm)
      τStar Ctime Csuper 1 M.maxDiameter (p1ErrorScales Capp M.maxDiameter hCa.le
          M.maxDiameter_nonneg))
theorem audit_finite_halfspace_p1_realization : compare_api% audit_old_finite_halfspace_p1_realization to finite_halfspace_p1_realization by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_p1_realization
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_positive_potential_heat_CE : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0 < d)
    (L : ι → SpatialCoordinates d →L[ℝ] ℝ) (a : ι → ℝ)
    (hSbdd : Bornology.IsBounded {x | ∀ i, a i < L i x})
    {W : Set (SpatialCoordinates d)} (hW : IsOpen W) (hne : W.Nonempty)
    (hWS : W ⊆ {x | ∀ i, a i < L i x})
    (b : BoundedMultiplier (volume.restrict {x | ∀ i, a i < L i x}))
    (hb : ∀ᵐ x ∂volume.restrict {x | ∀ i, a i < L i x}, 0 ≤ b.value x),
    ∃ (c : SpatialCoordinates d) (l β qc C : ℝ), c ∈ W ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < C ∧
      (∀ x, -2 < interiorCarlemanProfile c l x ∧ interiorCarlemanProfile c l x ≤ -1) ∧
      let S := {x | ∀ i, a i < L i x}
      let hS := finite_halfspace_isOpen L a
      let Q := dirichletPositivePotential hS hd hSbdd b hb
      let ρ := interiorSpatialProfile (volume.restrict S) c (zero_le_one.trans hl)
      ∀ (g : TimeGrid) (w : TimeWeight), IntervalQClass w.q g.period β qc →
        ∀ ε : ℝ, (ε = 1 ∨ ε = -1) → ∀ U : PeriodicWeakTrajectory g Q.domain Q.operator,
        timeSq g w.q 3 (fun t ↦ (ρ.expMultiplier (w.q t)).seminorm) U.value +
          timeSq g w.q 1 (fun t ↦ (ρ.expMultiplier (w.q t)).seminorm)
            (fun t ↦ WeakSobolevJet.field 1 (dirichletDomainJet hS hd hSbdd
              ((dirichletUnperturbedTrajectory hS hd hSbdd b hb U).domainValue t))) ≤
        C * (timeSq g w.q 0 (fun t ↦ (ρ.expMultiplier (w.q t)).seminorm)
          (fun t ↦ ε • U.derivative t + Q.operator (U.domainValue t)) +
          timeSq g w.q 3 (fun t ↦ (ρ.expMultiplier (w.q t)).seminorm)
            (fun t ↦ (BoundedMultiplier.cutoff W hW.measurableSet).map (U.value t)))
theorem audit_finite_halfspace_positive_potential_heat_CE : compare_api% audit_old_finite_halfspace_positive_potential_heat_CE to finite_halfspace_positive_potential_heat_CE by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_positive_potential_heat_CE
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983.Physical
attribute [local instance] Classical.propDecidable
abbrev audit_old_positive_potential_conforming_continuous_data : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι] (hd : 0<d)
    (ℓ : ι → SpatialCoordinates d →L[ℝ] ℝ) (b : ι → ℝ)
    (hb : Bornology.IsBounded {x | ∀ i, b i<ℓ i x})
    {W : Set (SpatialCoordinates d)} (hW : IsOpen W) (hne : W.Nonempty)
    (hWS : W ⊆ {x | ∀ i, b i<ℓ i x})
    (potential : BoundedMultiplier (volume.restrict {x | ∀ i, b i < ℓ i x}))
    (hpos : ∀ᵐ x ∂volume.restrict {x | ∀ i, b i < ℓ i x}, 0 ≤ potential.value x),
    ∃ (c : SpatialCoordinates d) (l β qc C : ℝ), c ∈ W ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < C ∧
      (∀ x, -2 < interiorCarlemanProfile c l x ∧ interiorCarlemanProfile c l x ≤ -1) ∧
      let B := positivePotentialOriginalForm (finite_halfspace_isOpen ℓ b) hd hb potential hpos
      let ρ := interiorSpatialProfile (volume.restrict ({x | ∀ i,
        b i<ℓ i x})) c (zero_le_one.trans hl)
      ∀ (X : Submodule ℝ (Lp ℝ 2 (volume.restrict ({x | ∀ i, b i<ℓ i x}))))
        [FiniteDimensional ℝ X] (g : TimeGrid) (w : TimeWeight), IntervalQClass w.q g.period β qc →
      let p := conformingHeatGeometry B ρ heatDifferentialFamily W hW.measurableSet X w
      ∀ (s : Orientation) (U : PeriodicWeakTrajectory g B.model.domain B.model.operator),
        p.continuousEnergy g (p.trajectory g B.domain_le U) ≤ C *
          (timeSq g w.q 0 p.space (fun t => s.sign • U.derivative t+B.model.operator
              (U.domainValue t))+
            timeSq g w.q CarlemanExponents.heat.o p.observation
              (fun t => (U.domainValue t : Lp ℝ 2 (volume.restrict ({x | ∀ i, b i<ℓ i x})))))
theorem audit_positive_potential_conforming_continuous_data : compare_api% audit_old_positive_potential_conforming_continuous_data to positive_potential_conforming_continuous_data by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_positive_potential_conforming_continuous_data
end Papers.arxiv_2610_02983.Physical

namespace Papers.arxiv_2610_02983.Physical
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_p1_positive_potential_physical_control : Prop :=
  ∀ {d : ℕ} {κidx : Type*} [Fintype κidx]
    (hdim : d + 1 ≤ 3)
    (L : κidx → SpatialCoordinates (d + 1) →L[ℝ] ℝ) (offset : κidx → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, offset i<L i x})
    (potential : BoundedMultiplier (volume.restrict {x | ∀ i, offset i < L i x}))
    (hpos : ∀ᵐ x ∂volume.restrict {x | ∀ i, offset i < L i x}, 0 ≤ potential.value x)
    {«ω» : Set (SpatialCoordinates (d + 1))} (hω : IsOpen «ω») (hne : «ω».Nonempty)
    (hωS : «ω» ⊆ {x | ∀ i, offset i<L i x})
    (shape cmesh Bmesh γ : ℝ) (hshape : 0 < shape) (hcmesh : 0 < cmesh) (hBmesh : 0 < Bmesh)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit (d + 1)),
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
          (conformingRegionControl X «ω») Cphys d0 Smax
theorem audit_finite_halfspace_p1_positive_potential_physical_control : compare_api% audit_old_finite_halfspace_p1_positive_potential_physical_control to finite_halfspace_p1_positive_potential_physical_control by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_p1_positive_potential_physical_control
end Papers.arxiv_2610_02983.Physical

namespace Papers.arxiv_2610_02983.Physical
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_p1_positive_potential_carleman : Prop :=
  ∀ {d : ℕ} {κidx : Type*} [Fintype κidx] (hdim : d + 1 ≤ 3)
    (L : κidx → SpatialCoordinates (d + 1) →L[ℝ] ℝ) (b : κidx → ℝ)
    (hbounded : Bornology.IsBounded {x | ∀ i, b i<L i x})
    (potential : BoundedMultiplier (volume.restrict {x | ∀ i, b i < L i x}))
    (hpos : ∀ᵐ x ∂volume.restrict {x | ∀ i, b i < L i x}, 0 ≤ potential.value x)
    {«ω» : Set (SpatialCoordinates (d + 1))} (hω : IsOpen «ω») (hne : «ω».Nonempty)
    (hωS : «ω» ⊆ {x | ∀ i, b i<L i x})
    (shape cmesh Bmesh γ : ℝ) (hshape : 0 < shape) (hcmesh : 0 < cmesh) (hBmesh : 0 < Bmesh)
    (hγ : 1 ≤ γ) (hΓ : γ < p1GradingLimit (d + 1)),
    let S := {x | ∀ i, b i<L i x}
    letI : IsFiniteMeasure (volume.restrict S) :=
      ⟨by simpa using hbounded.measure_lt_top (μ := volume)⟩
    let a := positivePotentialOriginalForm (finite_halfspace_isOpen L b) (Nat.zero_lt_succ d)
      hbounded potential hpos
    ∃ (c : SpatialCoordinates (d+1)) (l β qc κ h0 Δ0 C : ℝ), c ∈ «ω» ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < κ ∧ 0 < h0 ∧ h0 ≤ 1 ∧ 0 < Δ0 ∧ Δ0 ≤ 1 ∧ 0 < C ∧
      let ρ := interiorSpatialProfile (volume.restrict S) c (zero_le_one.trans hl)
      ∀ (ι : Type*) [Fintype ι] (M : SimplicialPartition S ι),
        M.FaceMatching → M.BoundaryFitted →
      ∀ (centers : ι → SpatialCoordinates (d+1)) (r ℓ : ι → ℝ),
        (∀ i, 0 < r i) → (∀ i, Metric.ball (centers i) (r i) ⊆ M.cell i) →
        (∀ i, M.cellDiameter i ≤ shape*r i) → (∀ i, 0 < ℓ i) →
        (∀ i, cmesh*M.cellDiameter i ≤ ℓ i) → (∀ i, ℓ i ≤ Bmesh*M.cellDiameter i) →
        (∀ i j, M.VertexNeighbors i j → ℓ j ≤ γ*ℓ i) →
        M.maxDiameter ≤ h0 →
      ∀ (g : TimeGrid) (w : TimeWeight), IntervalQClass w.q g.period β qc → g.dt ≤ Δ0 →
        w.max ≤ κ*min (M.maxDiameter^(-(4/5:ℝ))) (g.dt^(-(2/5:ℝ))) →
      let X := M.conformingSpace (dirichletSubspace S)
      let hX := M.conformingSpace_le (dirichletSubspace S)
      ConformingHeatEstimates a ρ heatDifferentialFamily «ω» hω.measurableSet X hX
        (galerkinStiffness a X hX) g w C
theorem audit_finite_halfspace_p1_positive_potential_carleman : compare_api% audit_old_finite_halfspace_p1_positive_potential_carleman to finite_halfspace_p1_positive_potential_carleman by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_p1_positive_potential_carleman
end Papers.arxiv_2610_02983.Physical

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_halfspace_positive_potential_interval_heat_CE : Prop :=
  ∀ {d : ℕ} {ι : Type*} [Fintype ι]
    (hd : 0 < d)
    (L : ι → SpatialCoordinates d →L[ℝ] ℝ) (a : ι → ℝ)
    (hSbdd : Bornology.IsBounded {x | ∀ i, a i < L i x})
    {W : Set (SpatialCoordinates d)} (hW : IsOpen W) (hne : W.Nonempty)
    (hWS : W ⊆ {x | ∀ i, a i < L i x})
    (b : BoundedMultiplier (volume.restrict {x | ∀ i, a i < L i x}))
    (hb : ∀ᵐ x ∂volume.restrict {x | ∀ i, a i < L i x}, 0 ≤ b.value x),
    ∃ (c : SpatialCoordinates d) (l β qc C : ℝ), c ∈ W ∧ ∃ hl : 1 ≤ l,
      0 < β ∧ β ≤ 1 ∧ 1 ≤ qc ∧ 0 < C ∧
      (∀ x, -2 < interiorCarlemanProfile c l x ∧ interiorCarlemanProfile c l x ≤ -1) ∧
      let S := {x | ∀ i, a i < L i x}
      let hS := finite_halfspace_isOpen L a
      let Q := dirichletPositivePotential hS hd hSbdd b hb
      let ρ := interiorSpatialProfile (volume.restrict S) c (zero_le_one.trans hl)
      ∀ (g : TimeGrid) (q : ℝ → ℝ), IntervalQClass q g.period β qc →
        ∀ ε : ℝ, (ε = 1 ∨ ε = -1) → ∀ U : PeriodicWeakTrajectory g Q.domain Q.operator,
        timeSq g q 3 (fun t ↦ (ρ.expMultiplier (q t)).seminorm) U.value +
          timeSq g q 1 (fun t ↦ (ρ.expMultiplier (q t)).seminorm)
            (fun t ↦ WeakSobolevJet.field 1 (dirichletDomainJet hS hd hSbdd
              ((dirichletUnperturbedTrajectory hS hd hSbdd b hb U).domainValue t))) ≤
        C * (timeSq g q 0 (fun t ↦ (ρ.expMultiplier (q t)).seminorm)
          (fun t ↦ ε • U.derivative t + Q.operator (U.domainValue t)) +
          timeSq g q 3 (fun t ↦ (ρ.expMultiplier (q t)).seminorm)
            (fun t ↦ (BoundedMultiplier.cutoff W hW.measurableSet).map (U.value t)))
theorem audit_finite_halfspace_positive_potential_interval_heat_CE : compare_api% audit_old_finite_halfspace_positive_potential_interval_heat_CE to finite_halfspace_positive_potential_interval_heat_CE by iff := by
  constructor
  · intro h d index inst
    exact @h d index (Fintype.ofFinite index)
  · intro h d index inst
    exact @h d index (inferInstance : Finite index)
#print axioms audit_finite_halfspace_positive_potential_interval_heat_CE
end Papers.arxiv_2610_02983

namespace Papers.arxiv_2610_02983
attribute [local instance] Classical.propDecidable
abbrev audit_old_finite_tensor_test_bounds : Prop :=
  ∀ {d : ℕ} {S : Set (SpatialCoordinates d)} {L : Type*} [Fintype L]
    (T : ℝ) (η f : L → ℝ → ℝ) (ψ : L → SpatialTest S)
    (hη : ∀ l, ContinuousOn (η l) (Icc 0 T)) (hf : ∀ l, ContinuousOn (f l) (Icc 0 T))
    (hd : ∀ l t, t ∈ Icc 0 T → HasDerivWithinAt (η l) (f l t) (Icc 0 T) t),
    ∃ A B C D : L → ℝ≥0,
      (∀ l t, t ∈ Icc 0 T → |η l t| ≤ A l) ∧
      (∀ l, LipschitzOnWith (C l) (η l) (Icc 0 T)) ∧
      (∀ l x, |(ψ l).value x| ≤ B l) ∧ (∀ l, LipschitzWith (D l) (ψ l).value)
theorem audit_finite_tensor_test_bounds : compare_api% audit_old_finite_tensor_test_bounds to finite_tensor_test_bounds by iff := by
  constructor
  · intro h d S L T η f ψ hη hf hd
    have one (l : L) := @h d S (ULift Unit) inferInstance T (fun _ => η l)
      (fun _ => f l) (fun _ => ψ l) (fun _ => hη l) (fun _ => hf l) (fun _ => hd l)
    choose A B C D hA hC hB hD using one
    exact ⟨fun l => A l default, fun l => B l default, fun l => C l default,
      fun l => D l default, fun l => hA l default, fun l => hC l default,
      fun l => hB l default, fun l => hD l default⟩
  · intro h d S L _
    exact @h d S L
#print axioms audit_finite_tensor_test_bounds
end Papers.arxiv_2610_02983
