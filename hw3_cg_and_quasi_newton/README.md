# Homework 3: Conjugate Gradient and Quasi-Newton Methods

## Contents

- `hw3_prob1_cg_derivation.md`: Exact 2-step Conjugate Gradient derivation minimizing $f(x_1, x_2) = x_1^2 + x_2^2 + x_1 x_2 - 3x_1$ from $[0, 0]^T$ to $x^* = [2, -1]^T$ ($f^* = -3$).
- `Hw3_rank_one_correction_algorithm.m` (`Rank_one_correction.png`)
- `Hw3_DFP_algorithm.m` (`DFP.png`)
- `Hw3_BFGS_algorithm.m` (`BFGS.png`)
- `hw3_prob2_contour.png`: Level-set contour reference.

## Implementation & Stability Analysis

All three quasi-Newton scripts run exact forward line search (`fminbnd(..., 0, 1)`) on $f(x_1, x_2) = (x_2 - x_1)^4 + 12 x_1 x_2 - x_1 + x_2 - 3$ from starts $[0.55, 0.7]^T$ and $[-0.9, -0.5]^T$:

- **Start 2 (`[-0.9, -0.5]`)**: DFP and BFGS converge cleanly in 5 iterations to `[-0.5655, 0.5655]` ($f = -4.0702$), whereas Rank-One Correction stalls at `[-0.5676, 0.5694]` (`||g|| = 8.23e-2`).
- **Curvature Condition Lesson (Start 1 `[0.55, 0.7]`)**: Because the update guards check `abs(dx_dg) > 1e-8` rather than strict positive curvature `dx_dg > 0`, iteration 1 lands across the indefinite saddle band at `[-0.0658, 0.0653]`. Updating $H$ on negative curvature destroys positive definiteness ($H \succ 0$), causing $d = -Hg$ to become an ascent direction ($g^T d > 0$) by iteration 3 so `fminbnd(..., 0, 1)` stalls at $\alpha_k \to 0$ near $f \approx -3.60$. Adding a `dx_dg > 1e-8` skip condition preserves positive definiteness across the saddle region.
- **MATLAB Plotting Note**: `quiver` inside a loop appends multiple graphics handles before Start 2 is plotted, shifting the `legend(...)` handle mapping in the generated figures.
