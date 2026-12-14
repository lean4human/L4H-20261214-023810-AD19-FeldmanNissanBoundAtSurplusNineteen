# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Feldman–Nissan bound at surplus nineteen

## Original statement

    For every integer $n>6$, does there exist a strictly positive real additive valuation profile $w$ for $n$ agents and exactly $m=n+19$ indivisible goods such that its optimal pairwise maximin share (PMMS) approximation score satisfies
    $$
    \rho(w)\le q_{\mathrm{FN}}=\frac{\sqrt{79}-5}{4}\,?
    $$

## Source or original work

    Haoyu Wu, Zhe Hou, and Jin Song Dong. Sharp Nonexistence Threshold and Constant-Surplus Lifting for Pairwise Maximin Share. arXiv:2612.14349v1, 2026. PDF p. 7, paragraph after Corollary 2 in §5.2. Fixed-surplus setup in §5.1, p. 6.

## Definitions and assumptions

    Each agent $i$ assigns a strictly positive real weight $w_{ig}$ to each good $g$, with bundle value $v_i(S)=\sum_{g\in S}w_{ig}$. A complete allocation $A=(A_1,\ldots,A_n)$ is a labelled partition of all goods, with empty bundles allowed. For a pool $S$, the two-way maximin share is
    $$
    \mu_i^2(S)=\max_{T\subseteq S}\min\{v_i(T),v_i(S\setminus T)\}.
    $$
    For each allocation write $\mu_{ij}(A)=\mu_i^2(A_i\cup A_j)$. The optimal score is
    $$
    \rho(w)=\max_A\min\left(\{1\}\cup
    \left\{\frac{v_i(A_i)}{\mu_{ij}(A)}: i\ne j,\ \mu_{ij}(A)>0\right\}\right).
    $$
    For each fixed size, continuity on strictly positive real profiles, rational approximation and clearing denominators would also give $\inf_{w\in(\mathbb{Z}_{>0})^{n\times(n+19)}}\rho(w)\le q_{\mathrm{FN}}$ from a real witness. This infimum bound allows the positive integer profile to depend on $\varepsilon>0$ when requiring a score below $q_{\mathrm{FN}}+\varepsilon$.
