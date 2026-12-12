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

## Source attribution

Authors: Chai Wah Wu

Location: Section 2.3, Conjecture 2, printed page 18. Definitions on printed page 2 and Algorithm 1 on printed page 4.

Chai Wah Wu proposed this conjecture in Algorithms for Complementary Sequences. Wu credits J. Lambek and L. Moser with the iteration from the index and cites their earlier bound under a pointwise gap condition.

Previous manuscript commit: `8217be34930b362933269c75dc15494a742a6cda`

## 中文题面

吴的猜想二断言，对每个符合条件的谓词 $P$ 和每个整数 $k\ge 1$，若 $f_{\neg P}(m)$ 的增长快于 $m^{1+1/k}$，则对每个正整数 $n$，函数迭代至多更新 $k+1$ 次就到达 $f_P(n)$。

这里将“增长快于”理解为以下渐近条件
$$
\lim_{m\to\infty}\frac{f_{\neg P}(m)}{m^{1+1/k}}=+\infty.
$$
到达不动点后，继续更新也保持原值，所以猜想的步数上界等价于 $x_{k+1}=f_P(n)$。
