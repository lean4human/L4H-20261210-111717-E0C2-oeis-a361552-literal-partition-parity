# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s ordinary partition parity conjecture for OEIS A361552

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n$ be the unique invertible series in $\mathbb{Z}[[x]]$ that satisfies
    
    $$
    2x = \sum_{k\in\mathbb{Z}} x^{k(3k+1)/2}
    \left(A(x)^{3k}-A(x)^{-(3k+1)}\right).
    $$
    
    The equation gives $a(0)=1$. For every integer $n\ge 1$, Hanna conjectured that $a(n)$ is even and
    
    $$
    \frac{a(n)}{2}\equiv p(n-1)\pmod 2,
    $$
    
    where $p(m)$ is the number of ordinary partitions of $m$ (OEIS A000041). In particular, $p(0)=1$ counts the empty partition.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A361552 (entry dated 19 March 2023), revision #14, COMMENTS (second conjecture) and FORMULA (1).

## Definitions and assumptions

    All powers of $A$ are taken in the unit group of $\mathbb{Z}[[x]]$. The bilateral sum is taken coefficient by coefficient. For each degree $N\ge 0$, only finitely many summands can contribute, since $k(3k+1)/2\ge |k|$ for every integer $k$.
