# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liu–Qiu–Dahlsten–Vedral conjecture on pure product witnesses of quantum signalling

## Original statement

    For every finite-dimensional bipartite quantum channel $\mathcal{P}$ from $A_1 B_1$ to $A_2 B_2$ that permits signalling from $B_1$ to $A_2$, show that there exist unit vectors $a$ on $A_1$ and $b$ on $B_1$ such that the pure product input $|a\rangle\langle a|\otimes |b\rangle\langle b|$ gives $f(R_{B_1 A_2})>0$.

## Source or original work

    Xiangjing Liu, Yixian Qiu, Oscar Dahlsten and Vlatko Vedral, Quantum causal inference with extremely light touch, npj Quantum Information 11, 54 (2025). DOI 10.1038/s41534-024-00956-0. Fixed text arXiv:2303.10544v4 (30 March 2025). arXiv:2303.10544v4, printed and PDF p. 3, right column, the unnumbered conjecture beginning “We moreover conjecture that if the channel is signalling from B to A” in the paragraph beginning “Theorem 3 additionally has value”.

## Definitions and assumptions

    The four subsystem Hilbert spaces have positive finite dimension, and $\mathcal{P}$ is completely positive and trace preserving (CPTP). Signalling from $B_1$ to $A_2$ means that there is no CPTP map $\mathcal{T}$ from $A_1$ to $A_2$ satisfying the following identity for every complex input matrix $X$.
    
    $$
    \operatorname{Tr}_{B_2}\mathcal{P}(X)
    =\mathcal{T}(\operatorname{Tr}_{B_1}X)
    $$
    
    Let $E_{ij}$ denote the matrix units of an orthonormal product basis of $A_1 B_1$. Use the input-transposed Choi–Jamiołkowski convention and the algebraic two-time pseudo-density matrix (PDM) from Eqs. (2), (4) and (5).
    
    $$
    M_{12}=\sum_{i,j} E_{ji}\otimes\mathcal{P}(E_{ij}),\qquad
    \rho=(|a\rangle\langle a|\otimes |b\rangle\langle b|)\otimes I_{A_2 B_2},
    $$
    
    $$
    R_{12}=\tfrac12(M_{12}\rho+\rho M_{12}),\qquad
    R_{B_1 A_2}=\operatorname{Tr}_{A_1 B_2}R_{12},\qquad
    f(R)=\operatorname{Tr}\sqrt{RR^\dagger}-1.
    $$

## Source attribution

Authors: Xiangjing Liu, Yixian Qiu, Oscar Dahlsten, Vlatko Vedral

Location: arXiv:2303.10544v4, printed and PDF p. 3, right column, the unnumbered conjecture beginning “We moreover conjecture that if the channel is signalling from B to A” in the paragraph beginning “Theorem 3 additionally has value”.

Liu, Qiu, Dahlsten and Vedral pose the conjecture after Theorem 3 and treat a restricted family of two-qubit unitary channels in Supplementary Information §VI. TrureTuring proves the witness statement for arbitrary positive finite dimensions in D5.S3.Quantum.QuantumChannels.SignallingPureProductNegativity.result at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5.

Previous manuscript commit: `a0394f0a109b358f29e94a5f1215ef281c3ce871`

## 中文题面

设 $\mathcal{P}$ 是任意从 $A_1 B_1$ 到 $A_2 B_2$ 的有限维二体量子信道，且允许从 $B_1$ 向 $A_2$ 传信。证明存在 $A_1$ 上的单位向量 $a$ 和 $B_1$ 上的单位向量 $b$，使得以 $|a\rangle\langle a|\otimes |b\rangle\langle b|$ 为纯乘积输入态时，约化伪密度矩阵满足 $f(R_{B_1 A_2})>0$。
