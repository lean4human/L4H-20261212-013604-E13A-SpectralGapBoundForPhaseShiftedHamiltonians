# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the spectral gap bound extend to phase-shifted EPR-like Hamiltonians?

## Original statement

    For $z\in\mathbb C$, define the two-qubit operator
    
    $$h(z)=|00\rangle\langle 00|+z|11\rangle\langle 00|+\overline{z}|00\rangle\langle 11|+|z|^2|11\rangle\langle 11|.$$
    
    Let $h_{p,q}(z)$ act as $h(z)$ on the qubits at $p$ and $q$ and as the identity on all other qubits. Define the phase-shifted EPR-like Hamiltonian on the full $n$-qubit space by
    
    $$H_s(\theta)=-\sum_{\{p,q\}\in E}h_{p,q}\!\left(s e^{i\theta_{\{p,q\}}}\right).$$
    
    List its eigenvalues in nondecreasing order with multiplicity as $\lambda_1\le\lambda_2\le\cdots\le\lambda_{2^n}$. Is it true that
    
    $$\lambda_2-\lambda_1\ge 1-s^2$$
    
    for every graph, parameter and assignment of edge phases specified above? For every star with at least three vertices, the gap equals $1-s^2$ for all allowed parameters and phases. The authors obtain the star gap at zero phase and show that edge phases preserve the entire spectrum on a tree.

## Source or original work

    Benjamin Wong, Sergey Bravyi, David Gosset and Yinchen Liu. Lee-Yang tensors and Hamiltonian complexity. First arXiv version, 2026. Section Five point Six, page twenty-six, Equation Seventy-Seven and the open question just before Numerical Study Three, specifically the extension of Conjecture Three.

## Definitions and assumptions

    Let $n\ge 2$ be an integer and let $G=(V,E)$ be a connected simple graph with $n$ vertices. Give each vertex one qubit. Take $s\in[0,1)$ and choose an angle $\theta_{\{p,q\}}\in[0,2\pi)$ for each edge $\{p,q\}\in E$, with no constraint relating the angles on different edges.
