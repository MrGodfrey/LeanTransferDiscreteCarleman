# Remarks in arXiv:2610.02983v1

The numbered theorem inventory remains in `state/paper_coverage.json`. This supplement
records the scope of formal results for the remarks in the [first public version](https://arxiv.org/abs/2610.02983v1).

## Remark 6.1

`Carleman.StretchedCartesian.ChartFamily.physical_box_heat_estimates` proves the
fully discrete box heat estimates for conservative differences on smoothly stretched
Cartesian grids in every positive dimension. The axis charts are fixed and have
a positive lower derivative bound. For comparable axis counts, the theorem chooses
the phase and all cutoff and estimate constants before the spatial grid and time
step. The load and direct residual estimates hold for both time orientations under
the original frequency ceiling in the actual largest physical width and time step.

For the explicit chart $x \mapsto x+x^2$ on every axis,
`ChartFamily.quadratic_box_heat_estimates` gives both estimates on $(0,2)^d$
with observation on $(1/4,7/4)^d$. At each fixed positive period, arbitrarily
fine admissible grids exist and adjacent physical widths differ by $2/n^2$.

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
difference is bounded by $C h^2$. For the same physical hat and node,
`ChartFamily.physical_hat_vector_moment` bounds the norm of the centered first
moment by $C h^2$ times its dual mass. The physical mesh geometry gives uniform
inballs and diameter bounds for comparable axis counts.
`ChartFamily.physical_mass_comparison` bounds the continuous weighted reconstruction
norm above and below by the physical mass norm of its interior nodal data.
Both bounds hold uniformly on the admissible meshes, including the unweighted
case. `ChartFamily.physical_observation` proves the regional estimate for a compactly
contained observation set. On sufficiently fine meshes its weighted reconstruction
norm is bounded by the weighted norm of the observed nodal values. This holds for
both allowed weight signs, with zero extension as the mass-adjoint of restriction.
`ChartFamily.chart_test_residual` controls the true weak gradient error between
the reconstructed nodal test and the continuously weighted reconstruction. Its
bound is $C h q_{\max}$ times the weighted reconstruction norm, with the opposite
weight on the residual. `ChartFamily.physical_test_time` controls the derivative
of the time-dependent nodal test and proves its endpoint and mass pairing identities.
The square-root mass coordinates identify the physical diagonal inner product with
a finite-dimensional Hilbert inner product. `TensorGrid.hilbertOperator_selfAdjoint`
gives self-adjointness of the conservative operator in those coordinates.

For each physical simplex, the clipped patch supports a boundary-compatible affine
approximation of the original $H^2\cap H^1_0$ function. The patch multiplicity is
at most $3^d d!$. The zeroth and first moments control the error when the normalized
load map acts on an affine function. Given an unweighted cellwise quadratic
value-and-gradient estimate, `TensorGrid.physical_patch_approximation` gives
the global weighted $L^2$ and first-order error bounds of orders $h^2$ and $h$.
The local stability estimate for the mass-normalized projection bounds its value and
weak derivative on the central simplex. Boundary-compatible affine comparison
and the mass and first moment estimates give the quadratic cellwise error for
every Dirichlet $H^2$ input. `ChartFamily.physical_weighted_approximation`
therefore proves N3 for the physical moment projection on comparable chart grids.
Its weighted energy and value errors are at most $Ch$ and $Ch^2$ times the
weighted second-order parameter norm. The constant precedes the grid, the
domain subspace, and the positive or negative weight.
`ChartFamily.hilbert_weighted_test` realizes N4 on the same Dirichlet state space.
The physical diagonal test satisfies the two weighted mass bounds, the derivative
and periodic endpoint conditions, and the weak-gradient superapproximation estimate. `heat_scale_smallness` verifies the heat smallness conditions,
including the nonzero stiffness defect of order $h^2$, under the spatial and
temporal spectral ceilings. The largest physical width tends to zero when the
counts along all coordinate axes tend to infinity. `ChartFamily.hilbert_numerical_bounds`
proves the mass, load, and observation inequalities with one uniform constant.
`ChartFamily.hilbert_defect_uniform` controls the stiffness defect of the physical
Hilbert operator by the product of the two oppositely weighted norms.
`ChartFamily.physical_numerical_data` assembles N1–N5 on the same physical
Hilbert space, using the actual reconstruction, load lift, and regional observation.
The constants controlling the approximation, stiffness defect and test are
uniform in the mesh sizes and allowable time weights.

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

## Remark 7.5

Suppose a given operator and observation satisfy the partial spectral inequality
with exponent $\beta>0$ and cutoff prefactor $\kappa$. With
$\eta=\max(h,\Delta t^{1/\beta})$, one has $\Delta t\le\eta^\beta$ and
$\eta^{-\beta}\le h^{-\beta}$. The theorem
`Carleman.Physical.partial_spectral_bound_at_effective_cutoff` retains that
operator, observation, prefactor and inequality throughout the smaller range.
Independent refinements give $\eta\to0$ and $\eta^{-\beta}\to\infty$.
The cited external control theorems supply the subsequent control conclusion
under their own hypotheses.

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
`Carleman.Physical.finite_halfspace_p1_positive_potential_carleman` applies these
interfaces to all admissible full P1 meshes on the bounded convex polytope. It
yields the periodic load and direct residual estimates, including the state and
gradient node energies for both orientations, and the physical load estimate.
The constants are chosen before the meshes and weights.
`Carleman.Physical.finite_halfspace_p1_positive_potential_physical_control` gives
observability and an actual regional control with mesh-independent cost and the
exponential terminal estimate. A further bounded time-dependent potential may
appear in the step equations in addition to the fixed spatial potential.
