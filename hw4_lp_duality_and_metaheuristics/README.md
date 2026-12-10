# Homework 4: Linear Programming, Duality, and Population Metaheuristics

## Contents

- `hw4_Q2.m`: Standard-form transportation LP (`linprog`) shipping from two bakeries (supply 70, 80) to two stores (demand 50, 60). Optimal flow $x^* = [50, 20, 0, 40, 0, 40]^T$, minimum cost `250`.
- `hw4_Q3.md`: LP formulation minimizing total transmit power across $n$ broadcast nodes subject to minimum received power thresholds at $m$ receivers.
- `Hw4_Q4_CGA.m` (archived originally as `Hw4_Q4_GCA.m`) and `CGA_Graph.png`: Binary Canonical Genetic Algorithm (`pop_n=50`, `N=100`, 16-bit encoding per variable in $[-1, 1]$, $p_c=0.75$, $p_m=0.01$, 2-elite preservation) minimizing the nonconvex 2D test surface.
- `hw4_Q4_PSO.m` and `PSO_Graph.png`: Particle Swarm Optimization (`d=20`, `N=50`, $c_1=c_2=2$, $v_{\max}=0.2$, linear inertia decay $0.9 \to 0.4$) on the same objective.
- `hw4_Q5.m`: Dual LP formulation (`linprog(-b, A', c)`) of Chong & Zak Example 15.5 (optimal battery-charging power `60` W; script prints `-fval = -60` from the negated minimization objective).

## Metaheuristic Comparison (Q4)

- **PSO** converges best, average, and worst particle fitness curves to $\approx -6.51$ by generation ~33.
- **Binary CGA** reaches the same global minimum $\approx -6.51$ on the best curve while bit-flip mutation ($p_m = 0.01$) keeps worst-member fitness exploratory across generations.
