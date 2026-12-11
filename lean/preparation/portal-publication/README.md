# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wu’s Conjecture 2 on the iteration bound for complementary sequences

## Original statement

    Wu’s Conjecture 2 asserts that for every such predicate $P$ and every integer $k\ge 1$, if $f_{\neg P}(m)$ grows faster than $m^{1+1/k}$, then the function iteration reaches $f_P(n)$ in at most $k+1$ updates for every positive integer $n$.
    
    Here “grows faster than” has the asymptotic meaning
    $$
    \lim_{m\to\infty}\frac{f_{\neg P}(m)}{m^{1+1/k}}=+\infty.
    $$
    A fixed point stays fixed under further updates, so the asserted bound is $x_{k+1}=f_P(n)$.

## Source or original work

    Chai Wah Wu, Algorithms for Complementary Sequences, INTEGERS 25 (2025), A95. Conjecture 2 appears in Section 2.3 on printed page 18. The definitions and Algorithm 1 appear on printed pages 2 through 4.

## Definitions and assumptions

    Let $P$ be a predicate on the natural numbers for which infinitely many positive integers satisfy $P$ and infinitely many fail it. Write $f_P(m)$ and $f_{\neg P}(m)$ for the $m$-th positive integers in the respective sets, listed in increasing order starting with index one. For a nonnegative integer $x$, let
    $$
    C_{\neg P}(x)=\#\{b\in\mathbb{N}:1\le b\le x,\ \neg P(b)\}.
    $$
    For each positive integer $n$, set $g_n(x)=n+C_{\neg P}(x)$. The function iteration starts at $x_0=n$ and updates by $x_{j+1}=g_n(x_j)$ until it reaches the least fixed point $f_P(n)$.
