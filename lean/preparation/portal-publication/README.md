# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liu–Takagi–Lloyd conjecture on marginal pinching of mixed-unitary qubit channels

## Original statement

    Let $A$ and $B$ be qubits. For a bipartite state $\tau$, write $\tau_A=\operatorname{tr}_B\tau$. When $\tau_A$ has two distinct eigenvalues, let $P_0,P_1$ be its rank-one spectral projectors and define
    $$\pi_A(\tau)=\sum_{i=0}^{1}(P_i\otimes I_B)\,\tau\,(P_i\otimes I_B).$$
    
    Prove or disprove that for every non-isotropic mixed-unitary channel $\Phi$ on $A$ there exists a density matrix $\rho$ on $A\otimes B$ such that both $\rho_A$ and $\Phi(\rho_A)$ have two distinct eigenvalues and
    $$\pi_A\big((\Phi\otimes\mathrm{id}_B)(\rho)\big)\ne (\Phi\otimes\mathrm{id}_B)\big(\pi_A(\rho)\big).$$
    On the left, the spectral projectors are those of the output marginal $\Phi(\rho_A)$.

## Source or original work

    Zi-Wen Liu, Ryuji Takagi, and Seth Lloyd, *Diagonal quantum discord*, J. Phys. A: Math. Theor. 52, 135301 (2019), DOI 10.1088/1751-8121/ab0774, arXiv:1708.09076v2. Section III.B.2(a), p. 6, the second sentence of the unnumbered conjecture immediately after the probabilistic Hadamard example. “That is, qubit mixed-unitary channels that are not isotropic all fail to satisfy the condition.”

## Definitions and assumptions

    All matrices are complex. A density matrix is positive semidefinite with trace one. A mixed-unitary channel is a finite mixture $\Phi(X)=\sum_{j=1}^k p_j U_j X U_j^\dagger$ with unitary $U_j$, real $p_j\ge 0$, and $\sum_{j=1}^k p_j=1$.
    
    The channel $\Phi$ is isotropic if there are a unitary $U$ and a real $\gamma\in[0,1]$ for which either formula below holds for every $X\in M_2(\mathbb{C})$.
    $$\Phi(X)=(1-\gamma)UXU^\dagger+\gamma\frac{\operatorname{tr}(X)}{2}I_A.$$
    
    $$\Phi(X)=(1-\gamma)UX^{\mathsf T}U^\dagger+\gamma\frac{\operatorname{tr}(X)}{2}I_A.$$
    Here $X^{\mathsf T}$ is the transpose in the computational basis. The second formula gives the complex-linear extension of the antiunitary action on states.
