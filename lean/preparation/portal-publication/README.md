# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Configurations maximizing the modulus of a graph amplitude

## Original statement

    Given a finite simple undirected graph $G$, find a configuration $x_*\in C_G(\mathbb R^3)$ that maximizes the modulus of Malkoun's graph amplitude $A_G$. A construction should give the configuration for the input graph and prove its global optimality as expressed by
    $$M=|A_G(x_*)|,\qquad |A_G(y)|\le M\quad \forall\,y\in C_G(\mathbb R^3).$$
    Universal attainment can also be refuted by exhibiting a graph and proving that no admissible configuration of that graph maximizes the modulus.

## Source or original work

    Joseph Malkoun, Finite graphs and configurations of points, arXiv version three, 2026. Section Eight, opening paragraph on page eighteen.

## Definitions and assumptions

    Let $G=(V,E)$ be a finite simple undirected graph. Its configuration space is
    $$C_G(\mathbb R^3)=\{x:V\to\mathbb R^3\mid \forall\,\{i,j\}\in E,\ x_i\ne x_j\}.$$
    Vertices with no edge between them may occupy the same point. Put $S_G=\{(i,j)\mid \{i,j\}\in E\}$, write $\bar a=(j,i)$ for the reversal of $a=(i,j)$, and let $P_G$ consist of all permutations of $S_G$ preserving the first vertex of each pair. Choose a set $\Delta$ containing one direction of each edge.
    
    For each $a=(i,j)\in S_G$, let $v_a=(x_j-x_i)/\lVert x_j-x_i\rVert_2$. Write $v_a=(v_{a,1},v_{a,2},v_{a,3})$ and let $\psi_a\in\mathbb C^2$ be a unit eigenvector of $\sum_{k=1}^3 v_{a,k}\sigma_k$ with eigenvalue $+1$, where
    $$\sigma_1=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
    \sigma_2=\begin{pmatrix}0&-\mathrm i\\\mathrm i&0\end{pmatrix},\qquad
    \sigma_3=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.$$
    With $\omega(u,w)=u_1w_2-u_2w_1$, the normalized amplitude is
    $$A_G(x)=
    \frac{\displaystyle\sum_{\pi\in P_G}\ \prod_{a\in\Delta}
    \omega(\psi_{\pi(a)},\psi_{\pi(\bar a)})}
    {\displaystyle\prod_{a\in\Delta}\omega(\psi_a,\psi_{\bar a})}.$$
    The denominator is nonzero because opposite directions give orthogonal eigenvectors. The amplitude is independent of the choices of phases and edge directions.

## Source attribution

Authors: Joseph Malkoun

Location: Section Eight, page eighteen, first paragraph on maximizing the modulus for a given graph.

Joseph Malkoun posed the graph optimization question and defined the amplitude. The same paragraph cites a figure of Atiyah and Sutcliffe for the Atiyah determinant as motivation. Joseph Malkoun 提出图振幅的最大化问题并定义了振幅。同一段引用 Atiyah 与 Sutcliffe 的图示说明 Atiyah 行列式的极值构型所提供的动机。

Previous manuscript commit: `b73e177c4b9bb998030d1ec374b2c349501d7d44`

## 中文题面

给定有限无向简单图 $G$，求一个构型 $x_*\in C_G(\mathbb R^3)$，使 Malkoun 定义的图振幅 $A_G$ 的模达到最大值。解答应根据给定的图给出该构型，并证明它的全局最优性，即
$$M=|A_G(x_*)|,\qquad |A_G(y)|\le M\quad \forall\,y\in C_G(\mathbb R^3).$$
若要否证每个图都可达到最大值，可给出一个具体的图，并证明其任意可行构型都无法使振幅的模达到最大值。
