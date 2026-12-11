# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schur log-concavity of the weighted bond chromatic symmetric function

## Original statement

    Let $G$ be any finite graph. For every integer $d\ge 1$, write $\Psi_{G,d}(x)$ for the degree-$d$ homogeneous component of the weighted bond chromatic symmetric function $\Psi_G(x)$. Then
    $$\Psi_{G,d}(x)^2-\Psi_{G,d-1}(x)\,\Psi_{G,d+1}(x)$$
    is Schur-positive. That is, in its expansion in the Schur basis $\{s_\lambda(x):\lambda\vdash 2d\}$, every coefficient is nonnegative.

## Source or original work

    Rafael S. González D’León and Michelle L. Wachs, Weighted bond posets and a new chromatic symmetric function, arXiv:2608.08692v1 (2026), Conjecture 7.3 on page 55.

## Definitions and assumptions

    The vertices of $G$ form a finite set. Disconnected graphs are included. An element $\pi$ of the countably weighted bond poset $\Pi_G^\infty$ is a partition of the vertex set into nonempty blocks $B$ such that each induced graph $G[B]$ is connected. Each block has a finitely supported weight $\nu_B=(\nu_B(i))_{i\ge 1}$ of nonnegative integers with $\sum_{i\ge 1}\nu_B(i)=|B|-1$.
    
    A weighted partition $\alpha$ is below a weighted partition $\beta$ if the underlying partition of $\alpha$ refines that of $\beta$ and the weight of each block of $\beta$ dominates coordinatewise the sum of the weights of the blocks of $\alpha$ contained in it. The minimum $\hat 0$ is the partition into singleton blocks of weight zero. With $w(\pi)=\sum_{B\in\pi}\nu_B$ and $x^{w(\pi)}=\prod_{i\ge1}x_i^{w(\pi)(i)}$, equation (7.1) defines
    $$\Psi_G(x)=\sum_{\pi\in\Pi_G^\infty}\mu_{\Pi_G^\infty}(\hat 0,\pi)\,x^{w(\pi)},$$
    where $\mu_{\Pi_G^\infty}$ is the poset Möbius function and $x=(x_1,x_2,\ldots)$. The sum runs over all weighted bond partitions. Homogeneous components outside the degree range are zero.

## Source attribution

Authors: Rafael S. González D’León, Michelle L. Wachs

Location: Conjecture 7.3 on page 55 of arXiv version 1. Equation (7.1) on page 54 and Section 5.1 on pages 28–31 give the definitions.

González D’León and Wachs proposed the conjecture. As described on pages 55–56, June Huh proved the chromatic polynomial specialization in 2012.

Previous manuscript commit: `17a2dc1004471dbc0963ff66f0d1644b730f2bd0`

## 中文题面

设 $G$ 为任意有限图。对每个整数 $d\ge 1$，记 $\Psi_{G,d}(x)$ 为加权键染色对称函数 $\Psi_G(x)$ 的 $d$ 次齐次分量。则
$$\Psi_{G,d}(x)^2-\Psi_{G,d-1}(x)\,\Psi_{G,d+1}(x)$$
是 Schur 正的，即它在 Schur 基 $\{s_\lambda(x):\lambda\vdash 2d\}$ 下展开的每个系数都非负。

## Mathematical value

The conjecture extends chromatic polynomial log-concavity by asking whether the square of each positive-degree homogeneous component minus the product of its two neighboring components has nonnegative Schur coefficients.

## 中文价值说明

该猜想把染色多项式的对数凹性推广到对称函数，询问每个正次数齐次分量的平方减去相邻两个分量的乘积后，Schur 展开的系数是否均为非负。
