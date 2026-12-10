# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum Seidel energy of chain graphs

## Original statement

    Fix positive integers $n,k$ with $2k\le n$. Let $G$ be the connected chain graph encoded by
    $$
    b=0^{s_1}1^{t_1}\cdots 0^{s_k}1^{t_k},
    \qquad s_i,t_i\ge 1\ (1\le i\le k),\qquad
    \sum_{i=1}^k(s_i+t_i)=n.
    $$
    Prove that for every $H\in\Gamma_{n,k}$,
    $$
    \operatorname{SE}(G)\ge \operatorname{SE}(H)
    \qquad\text{and}\qquad
    \operatorname{SE}(G)=\operatorname{SE}(H)\ \Longleftrightarrow\ G\in\Gamma_{n,k}.
    $$

## Source or original work

    Santanu Mandal, Ranjit Mehatari, and Kinkar Chandra Das. On the spectrum and energy of Seidel matrix for chain graphs. arXiv:2205.00310v1 (2022). Conjecture 4.14, p. 25. Seidel energy on p. 2 and the comparison family on p. 21.

## Definitions and assumptions

    The vertices are the positions in the binary word. Two positions $i<j$ are adjacent exactly when the bit at $i$ is $0$ and the bit at $j$ is $1$.
    
    For a graph with adjacency matrix $A$, its Seidel matrix is $S=J-I-2A$, where $J$ is the all-ones matrix and $I$ is the identity. Its Seidel energy $\operatorname{SE}$ is the sum of the absolute values of the eigenvalues of $S$, counted with multiplicity.
    
    The family $\Gamma_{n,k}$ consists of the graphs encoded by
    $$
    0^u(10)^{k-1}1^v,\qquad 1\le u,v\le n-2k+1,\qquad u+v=n-2k+2.
    $$
    Here powers denote repetition, so the middle word is empty when $k=1$.
