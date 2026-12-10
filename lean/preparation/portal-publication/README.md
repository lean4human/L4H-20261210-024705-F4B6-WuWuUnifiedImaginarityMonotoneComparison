# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wu–Wu conjecture on comparing two imaginarity monotones induced by unified relative entropy

## Original statement

    For each integer $d\ge 1$, fix an orthonormal basis of $\mathbb C^d$. Let $\rho$ be any density matrix, let $\bar\rho$ denote its entrywise complex conjugate in that basis, and let $\mathcal F_d$ be the set of density matrices whose entries in that basis are real. For real parameters $0<\alpha<1$ and $0<\beta\le 1$, define
    
    $$
    \begin{aligned}
    D_{\alpha,\beta}(\rho\Vert\sigma)
    &=\frac{\bigl(\operatorname{tr}(\rho^\alpha\sigma^{1-\alpha})\bigr)^\beta-1}{(\alpha-1)\beta},\\
    M^H_{\alpha,\beta}(\rho)&=D_{\alpha,\beta}(\rho\Vert\bar\rho),\\
    M^E_{\alpha,\beta}(\rho)&=\inf_{\sigma\in\mathcal F_d}D_{\alpha,\beta}(\rho\Vert\sigma).
    \end{aligned}
    $$
    
    Wu and Wu conjecture that for every such dimension, state and parameter pair,
    
    $$
    M^E_{\alpha,\beta}(\rho)\le M^H_{\alpha,\beta}(\rho).
    $$

## Source or original work

    Chuanfa Wu and Zhaoqi Wu, Two imaginarity monotones induced by unified (α, β)-relative entropy, arXiv:2506.09799v1 (11 June 2025). Commun. Theor. Phys. 77, 095101 (2025), DOI 10.1088/1572-9494/adbdbd. §4, Example 1, p. 14 (printed and PDF), the conjecture paragraph immediately after Remark 3 and before Example 2.

## Definitions and assumptions

    A density matrix is positive semidefinite and has trace one. Matrix powers are spectral powers, so singular states are included. The product of the two positive semidefinite factors has real, nonnegative trace. Lean takes its real part to express it as a real scalar. The divergence is continuous in $\sigma$ on the nonempty compact set $\mathcal F_d$, so the infimum equals the minimum in Eq. (20).
