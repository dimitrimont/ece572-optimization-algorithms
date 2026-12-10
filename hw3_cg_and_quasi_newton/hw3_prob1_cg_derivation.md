# Problem 1 (Minimal Handwritten Version)

$$f(x_1, x_2) = x_1^2 + x_2^2 + x_1 x_2 - 3x_1, \quad x^{(0)} = \begin{bmatrix} 0 \\ 0 \end{bmatrix}$$

**Matrix Form:** $f(x) = \frac{1}{2} x^T Q x - x^T b$
$$Q = \begin{bmatrix} 2 & 1 \\ 1 & 2 \end{bmatrix}, \quad b = \begin{bmatrix} 3 \\ 0 \end{bmatrix}$$

---

### Iteration 0 ($k = 0$)
*   $g^{(0)} = Q x^{(0)} - b = \begin{bmatrix} -3 \\ 0 \end{bmatrix}$
*   $d^{(0)} = -g^{(0)} = \begin{bmatrix} 3 \\ 0 \end{bmatrix}$
*   $\alpha_0 = \frac{g^{(0)T} g^{(0)}}{d^{(0)T} Q d^{(0)}} = \frac{9}{18} = \frac{1}{2}$
*   $x^{(1)} = x^{(0)} + \alpha_0 d^{(0)} = \begin{bmatrix} 0 \\ 0 \end{bmatrix} + \frac{1}{2} \begin{bmatrix} 3 \\ 0 \end{bmatrix} = \begin{bmatrix} 1.5 \\ 0 \end{bmatrix}$

---

### Iteration 1 ($k = 1$)
*   $g^{(1)} = Q x^{(1)} - b = \begin{bmatrix} 2 & 1 \\ 1 & 2 \end{bmatrix} \begin{bmatrix} 1.5 \\ 0 \end{bmatrix} - \begin{bmatrix} 3 \\ 0 \end{bmatrix} = \begin{bmatrix} 0 \\ 1.5 \end{bmatrix}$
*   $\beta_0 = \frac{g^{(1)T} g^{(1)}}{g^{(0)T} g^{(0)}} = \frac{1.5^2}{(-3)^2} = \frac{2.25}{9} = \frac{1}{4}$
*   $d^{(1)} = -g^{(1)} + \beta_0 d^{(0)} = -\begin{bmatrix} 0 \\ 1.5 \end{bmatrix} + \frac{1}{4} \begin{bmatrix} 3 \\ 0 \end{bmatrix} = \begin{bmatrix} 0.75 \\ -1.5 \end{bmatrix}$
*   $\alpha_1 = -\frac{g^{(1)T} d^{(1)}}{d^{(1)T} Q d^{(1)}} = \frac{2.25}{3.375} = \frac{2}{3}$
*   $x^{(2)} = x^{(1)} + \alpha_1 d^{(1)} = \begin{bmatrix} 1.5 \\ 0 \end{bmatrix} + \frac{2}{3} \begin{bmatrix} 0.75 \\ -1.5 \end{bmatrix} = \begin{bmatrix} 2 \\ -1 \end{bmatrix}$

---

### Stop & Solution ($k = 2$)
*   $g^{(2)} = Q x^{(2)} - b = \begin{bmatrix} 2 & 1 \\ 1 & 2 \end{bmatrix} \begin{bmatrix} 2 \\ -1 \end{bmatrix} - \begin{bmatrix} 3 \\ 0 \end{bmatrix} = \begin{bmatrix} 0 \\ 0 \end{bmatrix} \implies \text{STOP}$

$$\boxed{x^* = \begin{bmatrix} 2 \\ -1 \end{bmatrix}}, \quad \boxed{f(x^*) = -3}$$
