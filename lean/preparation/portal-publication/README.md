# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the degrees of Cloitre’s V-toothpick kernels grow at most linearly?

## Original statement

    For each nonnegative integer $n$, let $J_n$ be the largest degree among the kernel polynomials $E_0,\ldots,E_n$ defined below. Is $J_n=O(n)$ as $n\to\infty$?
    
    Equivalently, is there a single positive integer $K$ such that $\deg E_c\le Kc$ for every integer $c\ge 0$? In coefficient form, the question is whether
    $$
    \exists K\in\mathbb{Z}_{>0}\quad
    \forall c,j\in\mathbb{Z}_{\ge 0},\quad j>Kc\ \Longrightarrow\ [z^j]E_c(z)=0.
    $$
    The equivalence uses $E_0=1$. A bound valid for sufficiently large $n$ can be extended to all positive $n$ by increasing the constant to cover the finitely many smaller indices.

## Source or original work

    Benoît Cloitre, On the V-toothpick sequence, arXiv preprint version one, November 2026. Section Nine, page thirty, the final sentence of the paragraph on degree bounds.

## Definitions and assumptions

    The vertices of the honeycomb graph are $A(x,y)=(0,x,y)$ and $B(x,y)=(1,x,y)$ for $x,y\in\mathbb Z$. The three neighbors of $A(x,y)$ are $B(x,y)$, $B(x-1,y)$, and $B(x,y-1)$.
    
    For integers $M\ge 1$ and $0\le d\le M$, restrict to the induced graph on
    $$
    \Omega_{M,d}=\{(p,x,y):p\in\{0,1\},\ x,y\in\mathbb Z_{\ge 0},\ x+y<M,\ 2x+y+p<2M-d\}.
    $$
    At time zero only the seed $A(0,0)$ is born. At time $t+1$, each vertex born at time $t$ sends one proposal to each of its neighbors in the domain. A vertex that has neither been born nor been blocked is born if it receives exactly one proposal in that round and is permanently blocked if it receives two or three. A vertex that receives none remains intact. Born and blocked vertices ignore all later proposals. Let $L_{M,d}(z)$ be the sum of $z^t$ over all vertices born at time $t$, for all $t\ge 0$.
    
    For $c\ge 0$, choose any power of two $M>c$. Equation Seventeen defines the signed kernel
    $$
    E_c(z)=z^{-(2M-c-1)}\bigl(L_{M,c}(z)-L_{M,c+1}(z)\bigr).
    $$
    Lemma Seventeen shows that this is a polynomial in $\mathbb Z[z]$ with constant term one and is independent of the choice of $M$. Thus the coefficient of degree $j$ is the difference of the two birth counts at time $2M-c-1+j$.
