# Problem 3

**Variables:** $p_j$ = power level of transmitter $j$, for $j = 1, \dots, n$

**Objective:** minimize the total transmitted power

$$\text{minimize} \quad \sum_{j=1}^{n} p_j$$

**Received power at location $i$:** transmitter $j$ delivers $g_{i,j}\,p_j$, so the total from all transmitters is

$$\sum_{j=1}^{n} g_{i,j}\,p_j$$

**Constraints:** every location must receive at least $P$, and power cannot be negative

$$\sum_{j=1}^{n} g_{i,j}\,p_j \ge P, \quad i = 1, \dots, m$$

$$p_j \ge 0, \quad j = 1, \dots, n$$

**Final optimization problem:**

$$
\begin{aligned}
\text{minimize} \quad & \sum_{j=1}^{n} p_j \\
\text{subject to} \quad & \sum_{j=1}^{n} g_{i,j}\,p_j \ge P, \quad i = 1, \dots, m \\
& p_j \ge 0, \quad j = 1, \dots, n
\end{aligned}
$$
