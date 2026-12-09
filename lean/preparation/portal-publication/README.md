# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fixed-field column limit for maximum rank distance code density (Gruica–Ravagnani–Sheekey–Zullo, Problem A)

## Original statement

    For each $m\ge n$, put $k=m(n-d+1)$. Among the $k$-dimensional $K$-linear subspaces of $K^{n\times m}$, let $\delta_q^{\mathrm{rk}}(n\times m,k,d)$ be the proportion of subspaces $C$ for which every nonzero matrix in $C$ has rank at least $d$. At this dimension, these are the maximum rank distance (MRD) codes of minimum distance $d$.
    
    Compute the limit by proving the following formula for every such fixed field and pair of parameters.
    
    $$
    \lim_{m\to\infty}\delta_q^{\mathrm{rk}}\bigl(n\times m,m(n-d+1),d\bigr)
    =\left(\prod_{j=1}^{\infty}(1-q^{-j})\right)^{\genfrac{[}{]}{0pt}{}{n}{d-1}_q}.
    $$
    
    Here $\genfrac{[}{]}{0pt}{}{n}{d-1}_q=\prod_{h=0}^{d-2}\frac{q^n-q^h}{q^{d-1}-q^h}$ is the Gaussian binomial coefficient, which counts the $(d-1)$-dimensional subspaces of $K^n$.

## Source or original work

    Anina Gruica, Alberto Ravagnani, John Sheekey, and Ferdinando Zullo, Rank-Metric Codes, Semifields, and the Average Critical Problem, arXiv:2201.07193v1 (18 January 2022). §1.1, p. 4, Problem A, the clause for m → ∞ and the following paragraph beginning “In the past few years, Problem A was mainly studied”. Published as Problem 2.6, p. 1082.

## Definitions and assumptions

    Let $K$ be a finite field with $q=|K|$. Fix integers $n$ and $d$ with $n\ge 2$ and $2\le d\le n$. Let the integer $m\ge n$ tend to infinity.
