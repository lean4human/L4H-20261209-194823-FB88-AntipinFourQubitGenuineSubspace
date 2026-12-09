# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Antipin's conjecture on genuinely entangled four-qubit subspaces for all parameters

## Original statement

    Let $\lambda=(\lambda_1,\ldots,\lambda_7)\in(0,1)^7$. Write $e_0,e_1,e_2,e_3$ for the standard basis of $\mathbb C^4$. In equation (35) of Antipin (2021), the seven vectors in $\mathbb C^4\otimes\mathbb C^4$ are given by
    
    $$
    v_i=\sqrt{\lambda_i}\,e_{a_i}\otimes e_{b_i}
    +\sqrt{1-\lambda_i}\,e_{c_i}\otimes e_{d_i}
    $$
    
    with the following indices.
    
    $$
    \begin{array}{c|cccc}
    i&a_i&b_i&c_i&d_i\\ \hline
    1&0&0&2&1\\
    2&1&2&3&3\\
    3&0&1&3&2\\
    4&3&0&2&2\\
    5&1&1&0&3\\
    6&1&0&2&3\\
    7&2&0&3&1
    \end{array}
    $$
    
    Let $U,T:\mathbb C^4\to\mathbb C^2\otimes\mathbb C^2$ be the linear maps in equations (39) and (40), respectively. In the output basis ordered as $00,01,10,11$, their matrices are
    
    $$
    U=\frac{1}{6}\begin{pmatrix}
    5&-1&3&-1\\
    -1&5&3&-1\\
    3&3&-3&3\\
    -1&-1&3&5
    \end{pmatrix},\qquad
    T=\frac{1}{3}\begin{pmatrix}
    -1&2&0&2\\
    2&-1&0&2\\
    0&0&3&0\\
    2&2&0&-1
    \end{pmatrix}.
    $$
    
    The four parties are ordered as $A_1,A_2,B_1,B_2$. Define
    
    $$
    S_\lambda=\operatorname{span}_{\mathbb C}
    \{(U\otimes T)v_i:1\le i\le7\}
    \subseteq(\mathbb C^2)^{\otimes4}.
    $$
    
    Is $S_\lambda$ genuinely multipartite entangled for every $\lambda\in(0,1)^7$? Equivalently, for every such $\lambda$, every nonzero vector $z\in S_\lambda$, and every nonempty proper subset $I$ of the four parties, the vector $z$ cannot be written as $x\otimes y$ across the bipartition $I\mid I^c$, with $x$ and $y$ in the respective tensor products of the local qubit spaces.

## Source or original work

    K. V. Antipin, Construction of genuinely multipartite entangled subspaces and the associated bounds on entanglement measures for mixed states, arXiv:2104.09664v1 (2021), DOI 10.1088/1751-8121/ac37e5. Section III.B.2, PDF p. 8, equations (35a)–(35g), (39), and (40), final paragraph before subsection III.B.3. “We can conjecture that eqs. (35) together with eqs. (39) and (40) determine a GES for any set of values of λ_i.” The parameter bounds are immediately below (35g).

## Definitions and assumptions

    Each of the seven real parameters $\lambda_i$ may be chosen arbitrarily in $(0,1)$. The ambient vector spaces and spans are over $\mathbb C$. Genuine entanglement means absence of a product decomposition across every nontrivial bipartition for each nonzero vector.
