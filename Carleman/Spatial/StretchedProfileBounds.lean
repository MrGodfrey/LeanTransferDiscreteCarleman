module

public import Carleman.Spatial.StretchedTestTime

/-! Uniform time-dependent physical testing for one smooth profile on the fixed chart box. -/
public noncomputable section

open MeasureTheory Set
namespace Carleman.StretchedCartesian
variable {d : ℕ}
namespace TensorGrid
variable (G : TensorGrid d)

theorem interior_node_mem_closure (i : CartesianInteriorIndex G.count) :
    G.node (cartesianInteriorLatticeIndex G.count i) ∈ closure G.domain := by
  have he : (G.loadSimplex i).points 0 = G.node (cartesianInteriorLatticeIndex G.count i) := by
    rw [G.cell_vertex]
    apply congrArg G.node
    funext j
    simp [kuhnVertexIndex,cellIndex,loadCell,cartesianInteriorToBox,cartesianInteriorLatticeIndex]
  apply G.cell_inside (G.loadCell i)
  exact he ▸ subset_convexHull ℝ _ (Set.mem_range_self 0)

end TensorGrid
namespace ChartFamily
variable (F : ChartFamily d)

/-- The pointwise profile and Lipschitz constants can be fixed on the physical box
before every choice of mesh and all of its interior nodes. -/
theorem fixed_profile_bounds (ρ : SpatialCoordinates d → ℝ)
    (hρ : ContDiffOn ℝ 1 ρ (closure
      (openCoordinateBox (fun j => F.coord j 0) (fun j => F.coord j 1)))) :
    ∃ L ≥ (1:ℝ), ∃ R ≥ (0:ℝ), ∀ (N : Fin d → ℕ) (_ : ∀ j, 0 < N j),
      let G := F.grid N
      (∀ x ∈ closure G.domain, ∀ y ∈ closure G.domain, |ρ x-ρ y| ≤ L*dist x y) ∧
      ∀ i, |ρ (G.node (cartesianInteriorLatticeIndex N i))| ≤ R := by
  let S := openCoordinateBox (fun j => F.coord j 0) (fun j => F.coord j 1)
  have hS : IsCompact (closure S) := (openCoordinateBox_isBounded _ _).isCompact_closure
  obtain ⟨L,hL,HL⟩ := smooth_profile_lipschitz (openCoordinateBox_isOpen _ _)
    (openCoordinateBox_convex _ _) hS hρ
  obtain ⟨R,hR⟩ := hS.bddAbove_image hρ.continuousOn.abs
  refine ⟨L,hL,max R 0,le_max_right _ _,?_⟩
  intro N hN G
  have he : G.domain = S := F.grid_domain N hN
  refine ⟨he.symm ▸ HL,?_⟩
  intro i
  exact (hR (mem_image_of_mem _ (he ▸ G.interior_node_mem_closure i))).trans (le_max_left _ _)

end ChartFamily
end Carleman.StretchedCartesian
