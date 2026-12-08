# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alhasan–Fawwaz inequality in fixed dimension with a density-independent bound

## Original statement

    For each integer $n\ge1$, let $\rho$ vary over all positive definite matrices in $M_n(\mathbb C)$. Define the Alhasan–Fawwaz violation constant by
    $$
    a(\rho)=\sup\left\{
    \frac{\operatorname{Tr}(\rho A)}{\operatorname{Tr}(\rho |A+iB|)}
    \mathrel{\Big|} A\ge0,\ B=B^*,\ A+iB\ne0
    \right\},
    \qquad |X|=(X^*X)^{1/2}.
    $$
    Does every fixed $n$ admit a real constant $C_n\ge0$ such that $a(\rho)\le C_n$ for every positive definite $\rho$ in that dimension?

## Source or original work

    Abed, Nikolaeva and Novikov, arXiv:2610.34388v1 (25 October 2026), §11.2(5), p. 59, the sentence asking about boundedness independently of the density. The conventions and quotient are in §3.1, p. 8, and §5.12, p. 32.

## Definitions and assumptions

    All matrices have complex entries and size $n\times n$. The density $\rho$ is positive definite with arbitrary positive scale. The matrix $A$ is positive semidefinite, $B$ is Hermitian, and $X=A+iB$ may be singular but must be nonzero. The trace is the ordinary unnormalized matrix trace. Both traces in the quotient are real, and the denominator is strictly positive. The Lean statement includes nonemptiness and the least-upper-bound property for the quotient set.
