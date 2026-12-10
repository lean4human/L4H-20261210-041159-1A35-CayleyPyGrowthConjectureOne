# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    CayleyPy Growth Conjecture 1 for a square-dependent transposition family

## Original statement

    For the generator family below, let $D(n)$ be the diameter of the undirected Cayley graph on $S_n$. Is $D(n)$ eventually a quasipolynomial with constituents of degree at most two? That is, do there exist a positive integer $p$, a natural-number threshold $N$, and polynomials $P_0,\ldots,P_{p-1}\in\mathbb Q[X]$ of degree at most two such that $D(n)=P_{n\bmod p}(n)$ for every natural number $n\ge N$?

## Source or original work

    A. Chervov et al., CayleyPy Growth: Efficient Growth Computations and Hundreds of New Conjectures on Cayley Graphs (Brief Version), arXiv:2509.19162v2, 1 April 2026. DOI 10.48550/arXiv.2509.19162. §3.2, Conjecture 1, PDF and printed p. 14, the eventual linear or quadratic diameter claim for polynomial-time generator families. This target fixes the square-dependent transposition family on the symmetric groups.

## Definitions and assumptions

    Write $T_n$ for the set of all transpositions of $\{0,\ldots,n-1\}$. If $n$ is a perfect square, take all products of at most three elements of $T_n$, including the empty product. At every other size, take $T_n$. In each graph the vertices are all permutations in $S_n$. Distinct vertices $g$ and $gt$ are adjacent for every chosen generator $t$. Both sets are inverse-closed and generate $S_n$.
