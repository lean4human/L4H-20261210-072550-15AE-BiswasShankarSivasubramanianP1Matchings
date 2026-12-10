# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Biswas–Shankar–Sivasubramanian Question 1 on perfect matchings avoiding {123, 132, 213}

## Original statement

    For each integer $n\ge 0$, let $a_n$ count the perfect matchings of the ordered set $[2n]=\{1,\ldots,2n\}$ avoiding $P_1=\{123,132,213\}$. Draw each matched pair as an arc from its smaller endpoint to its larger one. A pattern $p=p_1p_2p_3$ occurs if three arcs $(\ell_i,r_i)$ satisfy
    $$\ell_1<\ell_2<\ell_3<\min(r_1,r_2,r_3)$$
    and $r_i<r_j$ if and only if $p_i>p_j$ for all $i,j\in\{1,2,3\}$. A matching avoids $P_1$ if no pattern in $P_1$ occurs.
    
    Enumerate these matchings for every $n$. The Lean target verifies the following generating function. Let $C_k$ be the $k$th Catalan number, let $F_k$ be the Fibonacci numbers with $F_0=0$ and $F_1=1$, and put
    $$A(z)=\sum_{n\ge 0}a_nz^n,\qquad H(z)=\sum_{k\ge 0}C_kF_{k+3}z^k.$$
    Prove that
    $$A(z)=\frac{1-zH(z)}{1-z-zH(z)}.$$
    The denominator has coefficient $1$ in degree zero, so the Lean target states the equivalent product identity $(1-z-zH(z))A(z)=1-zH(z)$ in $\mathbb{Z}[[z]]$.

## Source or original work

    Sucharita Biswas, Umesh Shankar, and Sivaramakrishnan Sivasubramanian, Matchings and shape-Wilf-Equivalence of sets of patterns of length three I: Triples, arXiv:2609.08562v1, 8 September 2026. p. 33, §6, Question 1, the P₁ = {123, 132, 213} clause. pp. 18–19, §4, definition of Mₙ and Mₙ(P), equation (1) and Figure 1. DOI 10.48550/arXiv.2609.08562.

## Definitions and assumptions

    Each vertex belongs to exactly one pair. Every perfect matching of the ordered vertex set is eligible, and the empty matching is included at $n=0$.
