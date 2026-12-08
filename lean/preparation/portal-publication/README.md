# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sedlák–Reitzner–Chiribella–Ziman question on orthogonality of maximally incompatible one-step testers

## Original statement

    Must every maximally incompatible pair of one-step quantum testers be orthogonal? In the notation below, does the following implication hold for every pair of testers?
    $$
    R_{\mathrm t}(A,B)=\tfrac12\quad\Longrightarrow\quad A_jB_k=0\quad\text{for all }j,k?
    $$
    By Proposition 12, the conclusion is equivalent to $\rho\sigma=0$ for their normalization states.

## Source or original work

    Michal Sedlák, Daniel Reitzner, Giulio Chiribella and Mário Ziman, Incompatible measurements on quantum causal networks, Phys. Rev. A 93, 052323 (2016), DOI 10.1103/PhysRevA.93.052323. arXiv:1511.00976v2 (15 March 2017). End of §V.C, p. 10, “It is an open problem whether maximally incompatible testers must be orthogonal.” See Definitions 10–11 and Proposition 12 on p. 9.

## Definitions and assumptions

    Let $d_0,d_1,p,q$ be positive integers. Testers $A=(A_j)_{j=1}^p$ and $B=(B_k)_{k=1}^q$ act on $\mathbb C^{d_1}\otimes\mathbb C^{d_0}$, with output first and input second. Each effect is positive semidefinite, and $\sum_j A_j=I_{d_1}\otimes\rho$ and $\sum_k B_k=I_{d_1}\otimes\sigma$, where $\rho,\sigma$ are positive semidefinite input matrices of trace one.
    
    The robustness $R_{\mathrm t}(A,B)$ is the infimum of the weights $\lambda\in[0,1]$ for which there exist separate noise testers $E=(E_j)$, $F=(F_k)$ and a joint tester $C=(C_{jk})$ satisfying
    $$
    \sum_k C_{jk}=(1-\lambda)A_j+\lambda E_j,\qquad
    \sum_j C_{jk}=(1-\lambda)B_k+\lambda F_k.
    $$
    Each witness is a tester on the same input and output spaces, with its own density matrix in its normalization identity. The finite-dimensional feasible weights attain their infimum, so it is the minimum in Definition 9. Proposition 10 gives the universal upper bound $1/2$.
