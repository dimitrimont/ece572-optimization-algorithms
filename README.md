# ECE 572: Optimization and Algorithms

MATLAB implementations and analytical derivations covering unconstrained 1D/multivariate optimization, quasi-Newton methods, linear programming duality, and population metaheuristics.

For the semester capstone benchmark suite on Multi-Robot Task Allocation (exact DP/MILP, greedy, auctions, CBBA, coalition deadlocks, and RL baselines), see the companion repository `ECE-572-MRTA`.

## Modules

| Directory | Topics | Key Implementations & Findings |
|---|---|---|
| [hw1_foundations/](hw1_foundations/README.md) | Matrix algebra, FONC/SONC/SOSC, Taylor approximations | Hessian definiteness classification for strict local minimizers, quadratic form symmetrization |
| [hw2_line_search_and_newton/](hw2_line_search_and_newton/README.md) | Bracketing, Golden Section, Fibonacci, GD, Steepest Descent, Newton | Fixed-step GD and Steepest Descent reach distinct local minima `[0.6504, -0.6504]` and `[-0.5655, 0.5655]`; unmodified Newton converges from both starts to the saddle point `[-0.0850, 0.0850]` |
| [hw3_cg_and_quasi_newton/](hw3_cg_and_quasi_newton/README.md) | Conjugate Gradient, Rank-One Correction (SR1), DFP, BFGS | Exact 2-step CG convergence on convex quadratic; numerical analysis of how missing curvature guards (`dx' * dg > 0`) turn inverse Hessian approximations indefinite near a saddle band |
| [hw4_lp_duality_and_metaheuristics/](hw4_lp_duality_and_metaheuristics/README.md) | Transportation LP, Wireless Broadcast LP, Dual LP (`linprog`), Binary CGA, PSO | Standard-form and dual LP optimization (`250` min cost, `60` W max battery charging power); PSO converges all particles to `-6.51` by gen ~33 while binary CGA maintains mutation diversity |

## Running the Code

All scripts run in MATLAB (or GNU Octave with the Optimization package for `linprog`). Each subfolder lists entry-point scripts and generated plots.
