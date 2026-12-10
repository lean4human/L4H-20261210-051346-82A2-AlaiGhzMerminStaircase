# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alai’s Staircase Conjecture for faithful GHZ–Mermin measurement dependence

## Original statement

    For every integer $n\ge 3$, let $R(n)=2^{\lfloor(n-1)/2\rfloor}$ be the Mermin violation ratio and let $s(n)=(R(n)+1)/(2R(n))$ be the classical satisfiability fraction given in the conjecture. Prove that the exact minimum $F_{\min}(n)$ of the surrendered fraction of measurement independence over all faithful local deterministic models of the $n$-party GHZ–Mermin correlations satisfies
    
    $$
    F_{\min}(n)=\frac{R(n)}{2(R(n)+1)}=\frac{1}{4s(n)},\qquad F_{\min}(n)s(n)=\frac14.
    $$
    
    The minimum must be attained by a faithful model and must be a lower bound for every faithful model.

## Source or original work

    Aaron Alai, Exact minimum measurement dependence for faithful local deterministic models of multipartite GHZ–Mermin correlations, arXiv:2608.00124v1 (2026), DOI 10.48550/arXiv.2608.00124. Section IX, Conjecture 1 (Staircase), equation (5), PDF p. 4. Section II, equations (1)–(2), PDF p. 2, and Appendix A, Lemmas 1 and 3, PDF pp. 5–6.

## Definitions and assumptions

    Write $[n]=\{1,\ldots,n\}$. The allowed setting strings $x\in\{X,Y\}^n$ have an even number $w(x)$ of $Y$ entries. A deterministic strategy $\lambda$ specifies an $X$ answer and a $Y$ answer in $\{-1,+1\}$ for each party, with $4^n$ such tables in total. Write $a_i(x_i,\lambda)$ for party $i$'s prescribed answer to its local setting $x_i$. A model assigns each allowed $x$ a probability mass function $\rho_x(\lambda)\ge 0$ with $\sum_\lambda \rho_x(\lambda)=1$.
    
    Faithfulness requires that for every allowed $x$ the full correlator $\sum_\lambda \rho_x(\lambda)\prod_{i\in[n]}a_i(x_i,\lambda)$ equals $(-1)^{w(x)/2}$. For every nonempty proper subset $I\subsetneq[n]$, the correlator $\sum_\lambda \rho_x(\lambda)\prod_{i\in I}a_i(x_i,\lambda)$ must be zero. The surrendered fraction is
    
    $$
    F(\rho)=\frac12\max_{x,x'}\sum_\lambda |\rho_x(\lambda)-\rho_{x'}(\lambda)|,
    $$
    
    where the maximum ranges over all pairs of allowed settings.
