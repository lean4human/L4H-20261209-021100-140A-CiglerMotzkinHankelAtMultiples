# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 1.4 on Motzkin Hankel determinants at multiples of k+1

## Original statement

    Let $k\ge1$ and $n\ge0$ be integers. Prove the polynomial identity in $\mathbb Z[t]$.
    
    $$
    (-1)^{\binom{k+1}{2}n}\,d_2^{(k)}((k+1)n,t)
    =\bigl(F_n^{(k)}(t)\bigr)^2.
    $$

## Source or original work

    Johann Cigler, Some remarks and conjectures about Hankel determinants of polynomials which are related to Motzkin paths, arXiv:2204.09910v4 (2022). DOI 10.48550/arXiv.2204.09910. §1, printed and PDF p. 8, Conjecture 1.4, first equality of (1.33). The positive-column range is introduced on p. 5.

## Definitions and assumptions

    The indeterminate is $t$. For $r,k\ge0$, $M_{r,k}(t)$ is the sum of weights of Motzkin paths from $(0,0)$ to $(r,k)$ that stay at nonnegative height. Up-steps $(1,1)$ and down-steps $(1,-1)$ have weight $1$ and horizontal steps $(1,0)$ have weight $t$ at every height. A path's weight is the product of its step weights. In the last-step recurrence the boundary values are $M_{r,k}(t)=0$ for $k<0$ and $M_{0,k}(t)=[k=0]$.
    
    For integers $m,s\ge0$, define the shift-$m$, size-$s$ determinant of column $k$ by
    
    $$
    d_m^{(k)}(s,t)=\det\bigl(M_{m+i+j,k}(t)\bigr)_{0\le i,j<s},
    \qquad d_m^{(k)}(0,t)=1.
    $$
    
    Define the Lucas and generalized Fibonacci polynomials by
    
    $$
    \begin{aligned}
    L_0(t)&=2,\qquad L_1(t)=t,\qquad L_{r+2}(t)=tL_{r+1}(t)-L_r(t) &&(r\ge0),\\
    F_{-1}^{(k)}(t)&=0,\qquad F_0^{(k)}(t)=1,\qquad
    F_{j+1}^{(k)}(t)=L_{k+1}(t)F_j^{(k)}(t)-F_{j-1}^{(k)}(t) &&(j\ge0).
    \end{aligned}
    $$
