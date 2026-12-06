module

public import Carleman.Spatial.StretchedApproximationInterface
public import Carleman.Spatial.StretchedRefinement
public import Carleman.Spatial.StretchedLocalProjectionError

/-! The original N3 weighted approximation interface for physical mass-normalized moments. -/
public noncomputable section

open MeasureTheory Set
namespace Carleman.StretchedCartesian.ChartFamily

variable {d : ℕ}

/-- On the physical chart meshes, the actual mass-normalized projection has order one in
the weighted energy norm and order two in weighted L² on the Dirichlet operator domain. -/
theorem physical_weighted_approximation (F : ChartFamily (d + 1)) {γ L : ℝ}
    (hγ : 0 < γ) (hL : 0 ≤ L) :
    ∃ C > (0 : ℝ), ∀ (N : Fin (d + 1) → ℕ), (∀ j, 0 < N j) →
      (∀ j k, (N j : ℝ) ≤ γ * N k) →
      let G := F.grid N
      let h := F.meshSize N
      ∀ (ρ : SpatialProfile (volume.restrict G.domain)),
      (∀ x ∈ closure G.domain, ∀ y ∈ closure G.domain,
        |ρ.value x - ρ.value y| ≤ L * dist x y) →
      ∀ (D : Submodule ℝ (Lp ℝ 2 (volume.restrict G.domain)))
        (hD : D ≤ sobolevSubspace (d + 1) (2 * 1) (volume.restrict G.domain) G.domain)
        (hDV : D ≤ dirichletSubspace G.domain) (w : TimeWeight) (g : TimeGrid) (τ η : ℝ),
      |η| = 1 → h * w.max ≤ 1 →
      let hS := openCoordinateBox_isOpen (fun j => G.coord j 0)
        (fun j => G.coord j (G.count j))
      Section4.WeightedApproximation hS (ae_restrict_mem hS.measurableSet)
        (dirichletSubspace_sobolev G.domain) hD hDV G.hilbertReconstruction
        g (ρ.scaled η) w τ (C * h) (C * h ^ 2) := by
  obtain ⟨κ, hκ, lower⟩ := F.physical_step_comparability hγ
  let A := max κ 1
  have hA : 1 ≤ A := le_max_right _ _
  obtain ⟨C, hC, localBound⟩ := F.physical_local_projection_error hA
  obtain ⟨K, hK, globalBound⟩ :=
    TensorGrid.hilbert_approximation_of_local (d := d + 1) hL hC.le
  refine ⟨K, hK, ?_⟩
  intro N hN hratio G h ρ hLip D hD hDV w g τ η hη hsmall
  have hh : 0 < h := F.meshSize_pos (by omega) N hN
  have hh1 : h ≤ 1 := calc
    h = h * 1 := (mul_one _).symm
    _ ≤ h * w.max := mul_le_mul_of_nonneg_left ((w.lower 0).trans (w.upper 0)) hh.le
    _ ≤ 1 := hsmall
  have lo (j : Fin (d + 1)) (k : Fin (N j)) :
      h / A ≤ step (F.coord j) (N j) k.val :=
    (div_le_div_of_nonneg_left hh.le hκ (le_max_left _ _)).trans (lower N hN hratio j k)
  have up (j : Fin (d + 1)) (k : Fin (N j)) :
      step (F.coord j) (N j) k.val ≤ h := F.step_le_meshSize N j k
  refine globalBound G h hh (fun j k => (F.width_nat N j k.val).trans_le (up j k)) ρ hLip
    ?_ D hD hDV w g τ η hη hsmall
  intro u hu i
  simpa only [TensorGrid.elementSize, TensorGrid.projectionError, WeakSobolevJet.truncate_value]
    using localBound N i h hh hh1 lo up u hu
end Carleman.StretchedCartesian.ChartFamily
