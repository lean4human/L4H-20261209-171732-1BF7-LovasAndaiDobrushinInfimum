# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lovas–Andai Conjecture 1 on the least quantum Dobrushin coefficient over a fixed classical channel

## Original statement

    For every $a,f\in[0,1]$, let $\mathcal Q_{\mathbb C}(a,f)$ consist of the complex qubit channels $Q$ such that the diagonals of $Q(E_{00})$ and $Q(E_{11})$ are $(a,1-a)$ and $(f,1-f)$ respectively. Here $E_{ii}$ is the projection onto the $i$th standard basis vector of $\mathbb C^2$, with $i\in\{0,1\}$. The paper writes the underlying classical transition matrix with rows $(1-a,a)$ and $(1-f,f)$.
    
    For each $Q$, define its trace-distance contraction coefficient by
    $$
    \eta^{\mathrm{Tr}}(Q)=\sup_{\rho,\sigma}
    \frac{\lVert Q(\rho)-Q(\sigma)\rVert_1}{\lVert\rho-\sigma\rVert_1},
    $$
    where $\rho,\sigma$ range over all qubit density states and equal pairs contribute zero.
    
    Conjecture 1 asserts that
    $$
    \inf_{Q\in\mathcal Q_{\mathbb C}(a,f)}\eta^{\mathrm{Tr}}(Q)=|a-f|,
    $$
    the trace-distance contraction coefficient of the underlying classical channel. The Lean target expresses the attained form of this equality. Every $Q$ in the fiber satisfies $\eta^{\mathrm{Tr}}(Q)\ge |a-f|$, and some $Q$ in the fiber satisfies $\eta^{\mathrm{Tr}}(Q)=|a-f|$.

## Source or original work

    Attila Lovas and Attila Andai, Volume of the space of qubit channels and some new results about the distribution of the quantum Dobrushin coefficient, arXiv:1607.01215v1 (2016). §3.3, question (ii), p. 16, and Conjecture 1, p. 17. See the introduction, p. 2, for the coefficient and §2.1, equation (2), p. 6, for the channel parameters.

## Definitions and assumptions

    A qubit state is a positive semidefinite complex $2\times 2$ matrix of trace one. A qubit channel is a completely positive trace-preserving complex-linear map on $2\times 2$ matrices, so its Choi matrix is positive semidefinite. The parameter interval $[0,1]$ includes both endpoints. The trace norm is $\lVert X\rVert_1=\operatorname{Tr}\sqrt{X^\dagger X}$. The factor $1/2$ in trace distance cancels in the ratio.

## Source attribution

Authors: Attila Lovas, Attila Andai

Location: §3.3, question (ii), p. 16, and Conjecture 1, p. 17. See the introduction, p. 2, for the coefficient and §2.1, equation (2), p. 6, for the channel parameters.

Registration kind: `written-result`

Attila Lovas and Attila Andai posed question (ii) and stated Conjecture 1 in arXiv:1607.01215v1. On the full complex CPTP domain of their opening definition, equation (7) gives the universal lower bound and the channel family in the proof of Theorem 5 attains it at d = e = 0. Their numerical study concerns unital channels. The cited TrureTuring declaration gives a fixed Lean proof of the lower bound and attainment for all parameters in the closed unit interval.

Previous manuscript commit: `b6fde77a62624d3d6a593c69a27dec61fde8e947`

## 中文题面

对任意 $a,f\in[0,1]$，设 $\mathcal Q_{\mathbb C}(a,f)$ 为满足下列条件的所有复量子比特信道 $Q$ 的集合。$Q(E_{00})$ 与 $Q(E_{11})$ 的对角线分别为 $(a,1-a)$ 与 $(f,1-f)$。这里 $E_{ii}$ 是到 $\mathbb C^2$ 的第 $i$ 个标准基向量所张成子空间的投影，$i\in\{0,1\}$。原论文将底层经典转移矩阵的两行写为 $(1-a,a)$ 与 $(1-f,f)$。

对每个 $Q$，定义其迹距离收缩系数
$$
\eta^{\mathrm{Tr}}(Q)=\sup_{\rho,\sigma}
\frac{\lVert Q(\rho)-Q(\sigma)\rVert_1}{\lVert\rho-\sigma\rVert_1},
$$
其中 $\rho,\sigma$ 遍历所有量子比特密度态，相同的态对按零计。

猜想 1 断言
$$
\inf_{Q\in\mathcal Q_{\mathbb C}(a,f)}\eta^{\mathrm{Tr}}(Q)=|a-f|,
$$
即这个下确界等于底层经典信道的迹距离收缩系数。Lean 目标还要求下确界可达。集合中每个 $Q$ 均满足 $\eta^{\mathrm{Tr}}(Q)\ge |a-f|$，且其中存在一个 $Q$ 满足 $\eta^{\mathrm{Tr}}(Q)=|a-f|$。
