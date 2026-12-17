# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the normalized logarithm of the minimum convex-position subset count converge? (Erdős Problem 838)

## Original statement

    For an admissible point set $P$, count each subset $S\subseteq P$ in convex position once, summing over all sizes. Put
    
    $$N(P)=\sum_{k=0}^{|P|}\#\{S\subseteq P:|S|=k,\ S\text{ is in convex position}\},\qquad f(n)=\min_{P}N(P),$$
    
    where the minimum ranges over all admissible sets of exactly $n$ points. Does there exist a real constant $c$ such that
    
    $$\lim_{n\to\infty}\frac{\log f(n)}{(\log n)^2}=c\,?$$

## Source or original work

    Paul Erdős, Some more problems on elementary geometry, Australian Mathematical Society Gazette 5 (1978), pp. 52–54. The question raised with J. Hammer begins on p. 52 and the limit is displayed on p. 53.

## Definitions and assumptions

    The ambient set $P$ lies in $\mathbb{R}^{2}$ and has no three distinct collinear points. A subset $S$ is in convex position when $p\notin\operatorname{conv}(S\setminus\{p\})$ for every $p\in S$. For $|S|\ge 3$, its points are the vertices of their convex hull. The empty set, singletons and pairs count. Points of $P\setminus S$ may lie inside that hull. Here $\log$ denotes the natural logarithm, and $n$ tends to infinity through integers $n\ge 2$.
