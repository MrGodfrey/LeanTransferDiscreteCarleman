# Remarks in arXiv:2610.02983v1

The numbered theorem inventory remains in `state/paper_coverage.json`. This supplement
records the scope of formal results for the remarks in the [first public version](https://arxiv.org/abs/2610.02983v1).

## Remarks 7.1 and 7.3

`Carleman.Physical.physicalMeshScale_parabolic_bounds` bounds the actual physical mesh
scale above and below by fixed multiples of $h^{-4/5}$ for positive $h$ and $\Delta t$
with $\Delta t \le c h^2$. The lower prefactor is $\kappa\min(1,c^{-2/5})$.
`physicalMeshScale_parabolic_terminal_factor` gives a mesh-independent exponential
rate for $c=T^{-2}$. The limit `parabolic_spatial_power_ratio` compares the scalar
powers $h^{-4/5}$ and $h^{-1/2}$. The cited backward Euler control estimate remains an
external result.

## Remark A.1

`Carleman.finite_halfspace_positive_potential_domain_and_graph` identifies the domain
of the Dirichlet variational operator with a bounded, almost-everywhere nonnegative
spatial potential on a bounded convex polytope as $H^2\cap H^1_0$. The same theorem
bounds a full second-order Sobolev jet by the norm of the perturbed operator applied
to its value. On the common domain,
`Carleman.CoerciveForm.boundedPerturbation_graph_norms` compares both graph norms with
factor $1+\lVert P\rVert$ for the bounded perturbation $P$. The Carleman residual
absorption and the perturbed full P1 application require additional arguments.
