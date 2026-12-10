# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Van Berkel–Bosma Conjecture 4 on eventual periodicity of greedy strict 3-sumfree sequences

## Original statement

    For each integer $d\ge 3$, let $S_d$ be the sequence starting with $1,d-1,2d-1$. Each subsequent term is the least integer greater than the preceding term that cannot be written as a sum of three distinct earlier terms. Prove that the characteristic sequence of the set of terms of $S_d$ is eventually periodic. In other words, for each such $d$ there exist integers $q>0$ and $N\ge 0$ such that for every integer $n\ge N$, $n+q$ is a term of $S_d$ if and only if $n$ is a term of $S_d$.

## Source or original work

    Daan van Berkel and Wieb Bosma, On t-sumfree sequences, arXiv:2609.16843v2 (2026), DOI 10.48550/arXiv.2609.16843. §1, printed and PDF p. 3, Conjecture 4, first clause. The greedy rule and characteristic sequence are defined on pp. 1–2.

## Definitions and assumptions

    The parameter ranges over all integers $d\ge 3$, including $d=3$ and $d=5$. The cutoff $N$ is a threshold on values, and both $N$ and $q$ may depend on $d$.
