# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A281440 and eventual periods dividing the square of Euler's totient

## Original statement

    Let $H,C\in\mathbb{Q}[[x]]$ be determined by
    $$
    H(0)=0,\qquad H'=C^7,\qquad C=\cosh H.
    $$
    Here $H$ is the formal integral with zero constant term and $\cosh H=(\exp H+\exp(-H))/2$. Write $C(x)=\sum_{n\ge0}a(n)x^{2n}/(2n)!$, so the integers $a(n)=(2n)![x^{2n}]C(x)$ form OEIS A281440 starting at $n=0$.
    
    Show that for every positive integer modulus $k$ this sequence modulo $k$ has an eventual period dividing $\varphi(k)^2$, where $\varphi$ is Euler's totient function. Equivalently, for each $k\ge1$ there is an $N\ge0$ such that
    $$
    a(n+\varphi(k)^2)\equiv a(n)\pmod{k}\qquad\text{for all }n\ge N.
    $$

## Source or original work

    Peter Bala posed this conjecture on February 19, 2026 in the %C of OEIS A281440. Paul D. Hanna is credited for the sequence entry, dated January 21, 2017. Lien-Hung Su gave a written proof in Corollary 3.3 (p. 5) of Quadratic Derivations and Uniform Modular Periods for Six Inverse-Function Sequences, October 31, 2026, DOI 10.5281/zenodo.23835577. A TrureTuring Lean proof is cited at its fixed revision.

## Definitions and assumptions

    Work with rational formal power series. The primitive has constant term zero, and $C(0)=1$ follows from $C=\cosh H$. The index $n$ is a nonnegative integer. The modulus $k$ ranges over all positive integers, including $1$ and even moduli. The Lean target includes existence of $H,C$ and of the integer coefficients $a(n)$.
