# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s ternary-digit residue conjecture for OEIS A246056

## Original statement

    For each nonnegative integer $j$, let $Q_j(t)=\sum_{k=0}^{j}\binom{j}{k}^{2}t^k$. Define $a(n)=[x^n]A(x)$ for every nonnegative integer $n$, where
    $$
    A(x)=\sum_{j=0}^{\infty}\frac{x^jQ_j(2x)Q_j(3x)}{(1-2x)^{2j+1}}.
    $$
    Prove that every $a(n)$ is an integer. If $n=2m$ for a nonnegative integer $m$ with no digit $2$ in its base-$3$ expansion, prove that $a(n)\equiv 1\pmod{3}$. For every other $n$, prove that $a(n)\equiv 0\pmod{3}$. The case $m=0$ satisfies the digit condition.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A246056 (2014).

## Definitions and assumptions

    The series is interpreted in $\mathbb{Q}[[x]]$. For each $n$, only $0\le j\le n$ can contribute to $[x^n]A(x)$.
