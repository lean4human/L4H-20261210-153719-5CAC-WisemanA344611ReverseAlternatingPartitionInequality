# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wiseman’s inequality for partitions with nonnegative reverse-alternating sum (OEIS A344611)

## Original statement

    Write each integer partition as a weakly decreasing list of positive parts $\lambda=(\lambda_1,\ldots,\lambda_k)$. Define its reverse-alternating sum by
    $$R(\lambda)=\sum_{i=1}^{k}(-1)^{k-i}\lambda_i.$$
    
    For $n\in\mathbb{N}_0$, let $a(n)$ count the partitions of $2n$ with $R(\lambda)\ge 0$, and let $b(n)$ count the partitions of $2n+1$ into an odd number of parts. Prove that $a(n)\le b(n)$ for every $n\in\mathbb{N}_0$.

## Source or original work

    Gus Wiseman, The On-Line Encyclopedia of Integer Sequences, A344611 (oeis2021a344611), entry created May 30, 2021. Revision 27 (May 17, 2026), first line of FORMULA, at https://oeis.org/A344611.

## Definitions and assumptions

    Parts may repeat. The empty partition is the unique partition of $0$ and has $R(())=0$. On the right-hand side the number of parts is odd, and individual part sizes are unrestricted.
