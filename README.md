# ARA Transform Package for Mathematica

A Wolfram Language package for computing the **ARA integral transform** symbolically.

For a function $f$ on $(0,\infty)$, the ARA transform of order $n \in \mathbb{N}$ is

$$
G_n[f(t)](s) = s \int_0^{\infty} t^{\,n-1} e^{-st} f(t)\,dt, \qquad s>0 .
$$

For $n=1$ this is $s$ times the Laplace transform. The transform was introduced in:

> R. Saadeh, A. Qazza, A. Burqan, "A New Integral Transform: ARA Transform and Its Properties and Applications", *Symmetry* 12(6), 925 (2020). https://doi.org/10.3390/sym12060925

## Commands

| Command | Purpose |
|---|---|
| `ARATransform[f, t, s, n]` | The $n$th-order ARA transform of `f` |
| `ARAFirstFive[f, t, s]`, `ARAFirstFiveGrid[f, t, s]` | The transforms for $n=1,\dots,5$ (list or formatted grid) |
| `ARABasicTable[t, s, n]` | Table of transforms of common functions |
| `ARAConvergenceCheck[f, t, s, n]` | Checks whether the integrand vanishes as $t\to\infty$ (necessary, not sufficient, for convergence) |
| `ARARegionOfConvergence[f, t, s, n]` | Lets `Integrate` return the conditions under which the integral converges |

## Installation

1. Download or clone this repository.
2. In Mathematica run (adjust the path):

```mathematica
Get["C:/path/to/ARA-Transform-Mathematica/InstallARA.wls"]
```

This copies `ARA_Transform_Package` to `$UserBaseDirectory/Applications`.

3. Load it:

```mathematica
Needs["ARA_Transform_Package`"]
ARATransform[Exp[a t], t, s, 1, Assumptions -> s > a && a > 0]
```

More examples are in `ARA_Transform_Package/Examples/Examples.wls`.

## Reference formulas

The following closed forms hold under the stated conditions (they are the entries used by `ARABasicTable`):

| $f(t)$ | $G_n[f](s)$ |
|---|---|
| $1$ | $\Gamma(n)/s^{\,n-1}$ |
| $t^m$ ($m>-n$) | $\Gamma(m+n)/s^{\,m+n-1}$ |
| $e^{at}$ ($s>a$) | $s\,\Gamma(n)/(s-a)^n$ |
| $\sinh at$ ($s>|a|$) | $\tfrac{s\,\Gamma(n)}{2}\big[(s-a)^{-n}-(s+a)^{-n}\big]$ |
| $\cosh at$ ($s>|a|$) | $\tfrac{s\,\Gamma(n)}{2}\big[(s-a)^{-n}+(s+a)^{-n}\big]$ |

These five closed forms were also compared with numerical quadrature (mpmath, 30 digits, $n=3$) and agree to better than $10^{-20}$.

## Licence and citation

MIT License (see `LICENSE`). If you use the ARA transform in your work, please cite the paper above; `CITATION.cff` describes this package.
