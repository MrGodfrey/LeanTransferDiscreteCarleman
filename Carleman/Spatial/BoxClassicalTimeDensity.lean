module

public import Carleman.Spatial.ClassicalHarmonicTimeCore
public import Carleman.Spatial.BoxSmoothGraphDensity

/-! Full weak graph approximation with the actual classical time derivative and negative Laplacian.
   -/
public noncomputable section

open MeasureTheory Set Filter
open scoped Topology ContDiff
namespace Carleman
variable {d : ℕ}

theorem box_classicalDirichletTimeCore_dense (hd : 0 < d) (a b : Fin d → ℝ)
    (hpos : ∀ i, a i < b i) (g : TimeGrid) :
    Dense (classicalDirichletTimeCore (openCoordinateBox_isOpen a b) hd
      (openCoordinateBox_isBounded a b) g : Set
        ((boundedDirichletOriginalForm (openCoordinateBox_isOpen a b) hd
          (openCoordinateBox_isBounded a b)).model.PeriodicGraph g)) := by
  let B := (boundedDirichletOriginalForm (openCoordinateBox_isOpen a b) hd
    (openCoordinateBox_isBounded a b)).model
  let S := classicalDirichletTimeCore (openCoordinateBox_isOpen a b) hd
    (openCoordinateBox_isBounded a b) g
  apply B.dense_of_harmonic_approximation g S
  intro n x y
  have approx (z : B.operatorGraph) := exists_box_smooth_operator_graph_approximation hd a b hpos z
  let F := fun z => (approx z).choose
  let Z := fun z => (approx z).choose_spec.choose
  have bounds (z : B.operatorGraph) := (approx z).choose_spec.choose_spec
  refine ⟨Z x, Z y, (bounds x).2.2.2, (bounds y).2.2.2, ?_⟩
  intro k
  exact harmonicGraph_mem_classicalDirichletTimeCore (openCoordinateBox_isOpen a b) hd
    (openCoordinateBox_isBounded a b) g n (Z x k) (Z y k) (F x k) (F y k)
    ((bounds x).2.1 k) ((bounds y).2.1 k) ((bounds x).2.2.1 k) ((bounds y).2.2.1 k)
    ((bounds x).1 k) ((bounds y).1 k)

/-- One sequence controls the continuous trace, time derivative and actual Dirichlet operator. -/
theorem exists_box_classical_periodic_graph_approximation (hd : 0 < d) (a b : Fin d → ℝ)
    (hpos : ∀ i, a i < b i) (g : TimeGrid) :
    let B := (boundedDirichletOriginalForm (openCoordinateBox_isOpen a b) hd
      (openCoordinateBox_isBounded a b)).model
    ∀ p : B.PeriodicGraph g,
      ∃ F : ℕ → (ℝ × SpatialCoordinates d) → ℝ, ∃ P : ℕ → B.PeriodicGraph g,
        (∀ n, ContDiff ℝ ∞ (F n)) ∧
        (∀ n, Function.Periodic (F n) (g.period,0)) ∧
        (∀ n t, ∀ x ∈ frontier (openCoordinateBox a b), F n (t,x)=0) ∧
        (∀ n, ∀ t : Icc 0 g.period,
          (P n).val.1 t =ᵐ[volume.restrict (openCoordinateBox a b)] (fun x => F n (t,x))) ∧
        (∀ n, ∀ᵐ t ∂g.timeMeasure,
          ((P n).val.2.1 t =ᵐ[volume.restrict (openCoordinateBox a b)]
            (fun x => deriv (fun s => F n (s,x)) t)) ∧
          ((P n).val.2.2 t =ᵐ[volume.restrict (openCoordinateBox a b)]
            (fun x => -spatialLaplacian (fun y => F n (t,y)) x))) ∧
        Tendsto P atTop (𝓝 p) := by
  intro B p
  let S := classicalDirichletTimeCore (openCoordinateBox_isOpen a b) hd
    (openCoordinateBox_isBounded a b) g
  have hp : p ∈ closure (S : Set (B.PeriodicGraph g)) :=
    box_classicalDirichletTimeCore_dense hd a b hpos g p
  have seq := mem_closure_iff_seq_limit.mp hp
  let P := seq.choose
  have hP := seq.choose_spec.1
  have hF (n : ℕ) : ∃ F : (ℝ × SpatialCoordinates d) → ℝ,
      ContDiff ℝ ∞ F ∧ Function.Periodic F (g.period, 0) ∧
      (∀ t x, x ∈ frontier (openCoordinateBox a b) → F (t, x) = 0) ∧
      (∀ t : Icc 0 g.period, (P n).val.1 t =ᵐ[volume.restrict (openCoordinateBox a b)]
        (fun x => F (t, x))) ∧
      ∀ᵐ t ∂g.timeMeasure,
        ((P n).val.2.1 t =ᵐ[volume.restrict (openCoordinateBox a b)]
          (fun x => smoothD (1, 0) F (t, x))) ∧
        ((P n).val.2.2 t =ᵐ[volume.restrict (openCoordinateBox a b)]
          (fun x => -directionalLap spaceTimeSpatialDirection F (t, x))) := hP n
  let F := fun n => (hF n).choose
  have props (n : ℕ) := (hF n).choose_spec
  refine ⟨F, P, fun n => (props n).1, fun n => (props n).2.1, fun n => (props n).2.2.1,
    fun n => (props n).2.2.2.1, ?_, seq.choose_spec.2⟩
  intro n
  filter_upwards [(props n).2.2.2.2] with t ht
  constructor
  · filter_upwards [ht.1] with x hx
    simpa only [spaceTime_timeD (props n).1] using hx
  · filter_upwards [ht.2] with x hx
    simpa only [spaceTime_directionalLap (props n).1] using hx

end Carleman
