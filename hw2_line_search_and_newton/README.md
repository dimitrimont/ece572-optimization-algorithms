# Homework 2: 1D Line Search, Gradient Descent, Steepest Descent, and Newton's Method

## Contents

- `hw2_prob2.m`: 3D mesh (`3D_mesh.png`) and 20-level contour plot (`contour.png`) of $f(x_1, x_2) = (x_1 - x_2)^4 + 12 x_1 x_2 - x_1 + x_2 - 3$ on $[-1, 1]^2$.
- `hw2_prob3.m`: Fixed-step Gradient Descent ($\alpha = 0.02$, 50 iterations) and exact-line-search Steepest Descent (`fminbnd`, 50 iterations) from starts $[0.55, 0.7]^T$ and $[-0.9, -0.5]^T$.
- `hw2_prob4.m`: Unmodified Newton's method ($x^{(k+1)} = x^{(k)} - F(x^{(k)})^{-1} g(x^{(k)})$) from the same two starting points.

## Key Numerical Results

1. **1D Search Comparison (Analytical)**:
   - Bracketing along $-\nabla f(x^{(0)})$ for $f(x) = \frac{1}{2}x^T \begin{bmatrix} 2 & 1 \\ 1 & 2 \end{bmatrix} x$ yields $[0.225, 1.125]$.
   - Golden Section Search and Fibonacci Search ($F_{11} = 144$) both reach interval width $< 0.01$ in 10 iterations (`[0.4110, 0.4183]` and `[0.4125, 0.4188]`).
2. **Gradient / Steepest Descent (`hw2_prob3.m`)**:
   - Start 1 $[0.55, 0.7]^T$ converges to `[0.6504, -0.6504]` ($f = -6.5139$).
   - Start 2 $[-0.9, -0.5]^T$ converges to `[-0.5655, 0.5655]` ($f = -4.0702$).
3. **Unmodified Newton Saddle-Point Trap (`hw2_prob4.m`)**:
   - The Hessian has eigenvalues $12$ and $24(x_1 - x_2)^2 - 12$, making it indefinite whenever $|x_1 - x_2| < 1/\sqrt{2} \approx 0.7071$.
   - Both starting points ($|x_1 - x_2| = 0.15$ and $0.40$) lie inside the indefinite region, so unmodified Newton converges from **both** starts to the saddle point `[-0.0850, 0.0850]` ($f = -2.9159$, Hessian eigenvalues `[-11.31, +12.0]`).
