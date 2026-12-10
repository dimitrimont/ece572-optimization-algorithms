# Homework 1: Mathematical Preliminaries and Optimality Conditions

Analytical solutions covering:

1. **Rotation Matrix Powers ($A^n$)**: Induction on $A = \begin{bmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{bmatrix}$ showing $A^n = \begin{bmatrix} \cos(n\theta) & -\sin(n\theta) \\ \sin(n\theta) & \cos(n\theta) \end{bmatrix}$.
2. **First- and Second-Order Conditions (FONC/SONC/SOSC)**: Locating stationary points of $f(x_1, x_2) = x_1^2 + x_2^2 + 4x_1 x_2 + \frac{2}{3}x_2^3 - 2x_2 + 7$ and verifying positive definiteness of the Hessian ($\det H = 4\sqrt{13} > 0$, $H_{11} = 2 > 0$) at $x^* = (-3-\sqrt{13}, \frac{3+\sqrt{13}}{2})$.
3. **Linear System Uniqueness**: Determinant criterion $\det(A) = 2pqr \neq 0$.
4. **Directional Derivatives and Steepest Ascent**: Evaluating $\nabla f(1, 1) = [2e, e]^T$ for $f(x_1, x_2) = e^{x_1^2 x_2}$, unit directional derivative $e/\sqrt{10}$ along $[-1, 3]^T$, and maximum rate $e\sqrt{5}$ along $[2/\sqrt{5}, 1/\sqrt{5}]^T$.
5. **Multivariate Taylor Expansions**: Linear and quadratic approximations at $x^{(0)} = [1, 2]^T$.
6. **Symmetric Quadratic Forms**: Converting polynomial forms into $\frac{1}{2} x^T Q x$ with $Q = Q^T$.
7. **Matrix Polynomials**: Computing $f_1(A) + 5 f_2(A)$ for $2 \times 2$ symmetric $A$.
8. **Matrix Calculus**: Computing gradients and Hessians of non-symmetric quadratic forms via $\frac{1}{2}(Q + Q^T)$.
