# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pascadi’s Conjecture 6.1 for six-letter return words

## Original statement

    Let $c$ be a positive integer and $R=\mathbb Z/c\mathbb Z$. Put
    $$
    T^x=\begin{pmatrix}1&x\\0&1\end{pmatrix},\qquad
    S=\begin{pmatrix}0&-1\\1&0\end{pmatrix}\qquad (x\in R).
    $$
    Use $\mathrm{PSL}_2(R)=\mathrm{SL}_2(R)/Z(\mathrm{SL}_2(R))$, where the full center consists of the matrices $\gamma I$ with $\gamma\in R$ and $\gamma^2=1$.
    
    For $a_1,a_2\in R^\times$ and real $1\le H_1\le H_2$, let $N_6(c,a_1,a_2;H_1,H_2)$ count the ordered integer tuples $(h_1,\ldots,h_6)$ with $|h_i|\le H_1$ for odd $i$ and $|h_i|\le H_2$ for even $i$ that satisfy
    $$
    T^{a_1 h_1}S\,T^{a_2 h_2}S\,T^{a_1 h_3}S\,T^{a_2 h_4}S\,T^{a_1 h_5}S\,T^{a_2 h_6}S=I
    \quad\text{in }\mathrm{PSL}_2(R).
    $$
    The exponents are taken in $R$. Distinct integer tuples count separately even when their coordinate residues coincide.
    
    Pascadi conjectures that for every fixed $A\ge1$ and every $\varepsilon>0$ there is $C_{A,\varepsilon}>0$ such that, uniformly for all $c,a_1,a_2,H_1,H_2$ as above with $H_2\le Ac$,
    $$
    N_6(c,a_1,a_2;H_1,H_2)
    \le C_{A,\varepsilon}c^\varepsilon
    \left(H_2^2+\frac{(H_1H_2)^3}{c^3}\right).
    $$
    This is the $q=6$ case of (6.2). Proposition 6.2 proves the weaker bound with $(H_1H_2)^2/c$ in the second term. The remark after it obtains the conjectured bound when $H_1^2\ll c$ or when $H_1,H_2\asymp c$. The intervening range still requires a uniform estimate.

## Source or original work

    Alexandru Pascadi, Non-abelian amplification and bilinear forms with Kloosterman sums, arXiv:2511.08445v2 (2026). §6, Conjecture 6.1, equations (6.1)–(6.2), and the following median-range remark, at q=6. The partial upper bound is Proposition 6.2 and equation (6.3).

## Definitions and assumptions

    The positive modulus includes 1 and composite moduli. The two coefficients are independent units modulo c. Widths are real and both integer interval endpoints are included when integral. The constant is independent of the modulus, units and widths once A and ε are fixed.
