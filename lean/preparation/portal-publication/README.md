# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kotesovec’s conjecture on the peak coefficient of the toroidal king independence polynomial

## Original statement

    For each integer $n\ge 3$, let $G_n$ be the toroidal king graph on $\{0,\ldots,n-1\}^2$. For $i,j\in\{0,\ldots,n-1\}$, put $d_n(i,j)=\min\{|i-j|,n-|i-j|\}$. Two distinct vertices are adjacent when their distances in both coordinates are at most $1$.
    
    Let $c_{n,k}$ count the independent sets of $G_n$ of size $k$. Define
    $$
    a(n)=\max_{0\le k\le n^2} c_{n,k},
    $$
    the largest coefficient of the independence polynomial of $G_n$.
    
    Let $b(m)$ count the tilings of an ordinary $m\times m$ square grid by $1\times 1$ and $2\times 2$ squares, as in OEIS A063443. A tiling is specified by the lower-left cells of its pairwise disjoint $2\times 2$ squares, with a unit square in every uncovered cell. Write $\lambda=\lim_{m\to\infty} b(m)^{1/m^2}$ for the growth constant in OEIS A247413.
    
    Prove that
    $$
    \lim_{n\to\infty} a(n)^{1/n^2}=\lambda,
    $$
    as $n$ ranges over all integers $n\ge 3$.

## Source or original work

    Vaclav Kotesovec, conjecture dated May 6, 2026, in the COMMENTS of OEIS A394697, an entry by Todd Hildebrant.

## Definitions and assumptions

    The toroidal side length $n$ ranges over integers $n\ge 3$. The tiling sequence counts tilings of ordinary square boards of integer side length $m\ge 1$.
