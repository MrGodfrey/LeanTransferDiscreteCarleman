# Remarks in arXiv:2610.02983v1

The numbered theorem inventory remains in `state/paper_coverage.json`. This supplement
records the scope of formal results for the remarks in the [first public version](https://arxiv.org/abs/2610.02983v1).

## Remark 6.1

For smooth axis charts with positive lower derivative bounds,
`Carleman.StretchedCartesian.ChartFamily.physical_stiffness_defect` compares the
diagonal-mass pairing of the conservative difference operator with the continuous
gradient pairing of the two zero-boundary nodal reconstructions. Its error is at
most $C h^2$ times the product of their oppositely weighted physical Sobolev norms.
The constant is uniform in the mesh, time, weight parameter and nodal values. The
hypotheses include a fixed Lipschitz bound for the profile and $h q(t)\leq 1$.

The construction uses the physical simplicial partition of the box, identifies both
global reconstructions in $H^1_0$, and retains every interior node.
`TensorGrid.reconstruction_scalarForm` identifies the gradient pairing with the
original Dirichlet form. For the physical diagonal mass,
`TensorGrid.loadLift_pairing` identifies the pairing of the continuous load lift
with each reconstructed test function. `ChartFamily.physical_load_right_inverse`
gives the right inverse of the moment map and its mesh-uniform, oppositely weighted
$L^2$ bounds. These prove the load-lifting estimate for the stretched scheme.
`ChartFamily.physical_hat_mass_defect` compares the integral of each true nodal
hat with its physical dual mass, including nodes next to the boundary. The relative
difference is bounded by $C h^2$.
`ChartFamily.physical_mass_comparison` bounds the continuous weighted reconstruction
norm above and below by the physical mass norm of its interior nodal data.
Both bounds hold uniformly on the admissible meshes, including the unweighted
case. `ChartFamily.physical_observation` proves the regional estimate for a compactly
contained observation set. On sufficiently fine meshes its weighted reconstruction
norm is bounded by the weighted norm of the observed nodal values. This holds for
both allowed weight signs, with zero extension as the mass-adjoint of restriction.
The remaining weighted mass defect, approximation and test estimates are required
to apply the transfer theorem.

## Remarks 7.1 and 7.3

`Carleman.Physical.physicalMeshScale_parabolic_bounds` bounds the actual physical mesh
scale above and below by fixed multiples of $h^{-4/5}$ for positive $h$ and $\Delta t$
with $\Delta t \le c h^2$. The lower prefactor is $\kappa\min(1,c^{-2/5})$.
`physicalMeshScale_parabolic_terminal_factor` gives a mesh-independent exponential
rate for $c=T^{-2}$. The limit `parabolic_spatial_power_ratio` compares the scalar
powers $h^{-4/5}$ and $h^{-1/2}$. The cited backward Euler control estimate remains an
external result.

## Remark 7.2

`Carleman.Physical.physicalNullPenalty` is $\phi=\exp(-2 d_0 S_{h,\Delta t})$.
Its square root is the terminal factor $\exp(-d_0 S_{h,\Delta t})$, and the penalty
tends to zero under independent spatial and temporal refinement.
`physical_control_with_null_penalty` turns relaxed observability with coefficient
$C$ into an actual solution and control with cost at most $\sqrt C\,\|y_0\|$ and
terminal norm at most $\sqrt{\phi}\sqrt C\,\|y_0\|$.

## Remark 7.4

`Carleman.Physical.spectralFilter_physical_rayleigh` supplies the Rayleigh cutoff
for the span of the low eigenspaces of a finite-dimensional self-adjoint operator
with the physical threshold. The Rayleigh condition in the control results can
therefore be checked on this actual spectral choice.

## Remark 7.6

For a fixed $0<\theta<1$, the geometric results start from the established filtered
control estimates. They construct actual controls on sufficiently fine independently
refined meshes for filters satisfying the stated eventual Rayleigh cutoff. The
retained terminal projection is exactly zero. The full terminal norm decays like
$C\exp(-(1-\theta)d_0 S_{\max})$ times the projected initial norm and tends to
zero along the mesh sequence. The reconstructed controls have uniformly bounded
norms, and every weak accumulation point is a regional null control for a continuous
Dirichlet solution with the prescribed initial data.

The three direct statements are
`Carleman.Physical.box_p1_filtered_controls_null_limits`,
`Carleman.Physical.finite_halfspace_p1_filtered_controls_null_limits` and
`Carleman.Physical.box_cartesian_filtered_controls_null_limits`. The conforming
full P1 theorems retain the grading and shape hypotheses in dimensions up to three.
The finite-difference theorem uses the original Cartesian box grids and observation
margins in arbitrary positive dimension. The underlying
`Carleman.full_p1_filtered_weak_accumulation` applies to any controlled P1 sequence
on a nonempty bounded open convex domain satisfying the cost and exponential
terminal estimates and the same space-time consistency hypotheses.

## Remark A.1

`Carleman.finite_halfspace_positive_potential_domain_and_graph` identifies the domain
of the Dirichlet variational operator with a bounded, almost-everywhere nonnegative
spatial potential on a bounded convex polytope as $H^2\cap H^1_0$. The same theorem
bounds a full second-order Sobolev jet by the norm of the perturbed operator applied
to its value. On the common domain,
`Carleman.CoerciveForm.boundedPerturbation_graph_norms` compares both graph norms with
factor $1+\lVert P\rVert$ for the bounded perturbation $P$.

`Carleman.finite_halfspace_positive_potential_interval_heat_CE` proves the continuous
Carleman estimate for the perturbed weak periodic trajectories with the original
twice-differentiable interval weights and both signs. For a fixed bounded potential,
write $B$ for its recorded essential upper bound. The threshold
$\max(q_c,1+4CB^2)$ and constant $4C$ are chosen before the time weights and
trajectories. The cubic state term absorbs the
lower-order residual. `Carleman.smoothClosurePotential` realizes a given smooth function on the closure as
the actual multiplication potential and carries pointwise nonnegativity on the
domain to the variational form.

`Carleman.positivePotentialOriginalForm_galerkin` identifies the exact consistent-mass
Galerkin stiffness as the sum of the unperturbed stiffness and the projected
multiplication operator. For conforming full P1 spaces on bounded open convex
domains in dimensions at most three, `Carleman.full_p1_positive_potential_numericalData`
establishes N1–N5 for the perturbed form under the original mesh grading and
approximation hypotheses. `Carleman.positive_potential_allowed_family_uniform`
provides the analytic weight estimates on the same perturbed domain. The
multiplication operators commute, so the added potential contributes its bound
to the operator estimate and leaves the commutator unchanged.
`Carleman.Physical.positive_potential_conforming_continuous_data` gives both time
directions of the continuous estimate in the corresponding conforming geometry.
These ingredients supply the hypotheses for the discrete load transfer.
