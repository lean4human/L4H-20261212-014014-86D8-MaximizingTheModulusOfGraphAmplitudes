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
