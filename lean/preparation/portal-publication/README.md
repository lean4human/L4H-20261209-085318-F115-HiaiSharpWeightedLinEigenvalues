# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hiai Problem 4.15 on the sharp weighted Lin eigenvalue bound for positive definite matrices

## Original statement

    For the weighted Rényi mean and the weighted arithmetic power mean defined by
    
    $$
    R_{\alpha,p}(A,B)=\bigl(A^{(1-\alpha)p/2}B^{\alpha p}A^{(1-\alpha)p/2}\bigr)^{1/p},
    \qquad
    \mathcal A_{\alpha,q}(A,B)=\bigl((1-\alpha)A^q+\alpha B^q\bigr)^{1/q}.
    $$
    
    If $q\ge\alpha(1-\alpha)p$, does the following inequality hold in every finite dimension for every positive definite pair $A,B$ and every $j=1,\ldots,n$?
    
    $$
    \lambda_j\bigl(R_{\alpha,p}(A,B)\bigr)
    \le \lambda_j\bigl(\mathcal A_{\alpha,q}(A,B)\bigr)
    $$

## Source or original work

    Fumio Hiai, Various inequalities between quasi-arithmetic mean and quasi-geometric type means for matrices, arXiv:2508.20309v2 (25 September 2025). §4.3, Problem 4.15, p. 26, the eigenvalue-order sufficiency gap at the threshold in Theorem 4.10, p. 23. See also §5(1), p. 44.

## Definitions and assumptions

    Let $0<\alpha<1$ and $p,q>0$. For each positive integer $n$, both $A$ and $B$ are positive definite Hermitian $n\times n$ matrices over $\mathbb C$. Matrix powers are taken by spectral functional calculus. The notation $\lambda_j$ lists eigenvalues in nonincreasing order with multiplicity.
