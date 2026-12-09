# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hurwitz Stability of Coefficient-Toeplitz Minors (Fisk, Question 10)

## Original statement

    Let $f(x,y)=\sum_{j\ge 0} f_j(x)y^j$ belong to $P_2^+$ and form its infinite coefficient-Toeplitz matrix $T_f=(t_{r,c})_{r,c\ge 0}$, with $t_{r,c}=f_{c-r}(x)$ if $r\le c$ and $t_{r,c}=0$ otherwise. Is $T_f$ totally stable, meaning that every finite square minor is a Hurwitz-stable polynomial in $x$?

## Source or original work

    Steve Fisk, Questions about determinants and polynomials, arXiv:0808.1850v1 (2008). PDF and printed p. 4, Question 10, matrix (5) and the sentence immediately after it. Definition 1 on p. 1 gives the polynomial classes.

## Definitions and assumptions

    Here $P_2^+$ consists of real bivariate polynomials whose nonzero coefficients are strictly positive and for which $f(z,w)\ne 0$ whenever $\operatorname{Im} z>0$ and $\operatorname{Im} w>0$. The coefficients $f_j$ above the degree in $y$ are zero. For every size $n$ the rows and columns of a minor are selected independently, each in strictly increasing order. Hurwitz stability means that each complex root $\zeta$ has $\operatorname{Re}\zeta\le 0$. The Lean target uses the polynomial root multiset convention, under which identically zero minors are allowed and the size-zero determinant is $1$.
