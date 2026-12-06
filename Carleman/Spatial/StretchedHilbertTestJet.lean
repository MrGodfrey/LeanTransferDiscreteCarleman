module

public import Carleman.Spatial.StretchedHilbertDefect
public import Carleman.Spatial.StretchedHilbertTest

/-! The reconstructed Hilbert test residual represents precisely the physical weak jet. -/
public noncomputable section

open MeasureTheory Set
namespace Carleman.StretchedCartesian.TensorGrid

variable {d : ℕ} (G : TensorGrid d)

/-- A physical weak residual jet gives the conforming weighted norm of the doubly
weighted reconstruction error with exactly the same zeroth field. -/
theorem hilbert_test_residual_norm (hd : 0 < d) (σ ξ : BoundedMultiplier (volume.restrict G.domain))
    (q : ℝ) (f : CartesianInteriorIndex G.count → ℝ)
    (J : WeakSobolevJet d 1 (volume.restrict G.domain) G.domain)
    (hJ : WeakSobolevJet.value J = G.reconstruction (G.diagonalTest σ.value f) -
      (σ.mul σ).map (G.reconstruction f))
    (hw : ∀ v : dirichletSubspace G.domain, σ.map (v : Lp ℝ 2 (volume.restrict G.domain)) ∈
      dirichletSubspace G.domain) :
    let hS : IsOpen G.domain := openCoordinateBox_isOpen _ _
    let a := boundedDirichletOriginalForm hS hd (openCoordinateBox_isBounded _ _)
    conformingWeightedNorm hS (ae_restrict_mem hS.measurableSet) a.sobolev q ξ
      (G.hilbertReconstruction.R (G.massCoordinates (G.diagonalTest σ.value f)) -
        conformingWeight σ hw (conformingWeight σ hw (G.hilbertReconstruction.R
          (G.massCoordinates f)))) = WeakSobolevJet.weightedNorm q ξ J := by
  intro hS a
  unfold conformingWeightedNorm
  apply congrArg (WeakSobolevJet.weightedNorm q ξ)
  apply WeakSobolevJet.value_injective hS (ae_restrict_mem hS.measurableSet)
  refine (domainSobolevJet_value hS (ae_restrict_mem hS.measurableSet) a.sobolev _).trans ?_
  rw [hJ, BoundedMultiplier.mul_map]
  change G.hilbertReconstruction.RH (G.massCoordinates (G.diagonalTest σ.value f)) -
      σ.map (σ.map (G.hilbertReconstruction.RH (G.massCoordinates f))) = _
  rw [G.hilbertReconstruction_RH, G.hilbertReconstruction_RH]

end Carleman.StretchedCartesian.TensorGrid
