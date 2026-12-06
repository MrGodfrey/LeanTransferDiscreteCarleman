module

public import Carleman.Geometry.StretchedClippedPatch
public import Carleman.Spatial.BoxAllowedComparison

/-! A mesh-independent weight comparison on a clipped physical radius-one patch. -/

public noncomputable section

open MeasureTheory Set

namespace Carleman.StretchedCartesian.TensorGrid

variable {d : ℕ} (G : TensorGrid d)

/-- Every signed allowed weight, with arbitrary real power, is uniformly comparable at two
arbitrary points of the clipped patch when the mesh times the time weight is at most one. -/
theorem clippedPatch_weight_compare (b : ∀ j, Fin (G.count j)) (h : ℝ) (hh : 0 < h)
    (hup : ∀ j (k : Fin (G.count j)), G.width j (k.val : ℤ) ≤ h)
    (ρ : SpatialProfile (volume.restrict G.domain)) (L : ℝ) (hL : 0 ≤ L)
    (hLip : ∀ x ∈ closure G.domain, ∀ y ∈ closure G.domain, |ρ.value x - ρ.value y| ≤ L * dist x y)
    (w : TimeWeight) (τ t η : ℝ) (hη : |η| = 1) (hm : h * w.q t ≤ 1)
    {x y : SpatialCoordinates d} (hx : x ∈ G.clippedPatch b) (hy : y ∈ G.clippedPatch b) :
    |((ρ.scaled η).multiplier w τ t).value x| ≤
        Real.exp (L * (d : ℝ) * 3) * ((ρ.scaled η).multiplier w τ t).value y ∧
      ((ρ.scaled η).multiplier w τ t).value y ≤
        Real.exp (L * (d : ℝ) * 3) * |((ρ.scaled η).multiplier w τ t).value x| :=
  allowedWeight_box_comparison ρ L 3 hL (by norm_num) hLip
    (G.patchLower b) (G.patchUpper b) (G.patch_pos b) (G.clippedPatch_subset_domain b) h hh
    (G.patch_width_upper b h hh.le hup) w τ t η hη hm hx hy

end Carleman.StretchedCartesian.TensorGrid
