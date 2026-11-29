# Popular Differences for Corners in $\mathbb{F}_2^n \times \mathbb{F}_2^n$ (Green's Open Problem 19, $C = 4$) in Lean 4

A standalone, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization resolving **Ben Green's Open Problem 19** (`Green19.green_19`, `Green19.green_19.lower`, `Green19.green_19.upper` from [`FormalConjectures/GreensOpenProblems/19.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/GreensOpenProblems/19.lean)):

$$C = \inf \{ c \in \mathbb{R} \mid \mathrm{ValidExponent}(c) \} = 4.$$

## Proof Overview

1. **Lower bound ($4 \le C$, Fox–Sah–Sawhney–Stoner–Zhao 2020):**
   Constructs a Behrend 3-AP-free set $B$, builds the associated Ruzsa–Szemerédi triforce triple system $T \subseteq (\mathrm{Fin}\, 3m)^3$, and pulls $T$ back along uniformly random maps $\pi_1, \pi_2, \pi_3 : \mathbb{F}_2^n \to \mathrm{Fin}\, M$. Exact 2nd-moment concentration on $|A|$ and 4th-moment concentration on $|S_d(A)|$ ($d \ne 0$) with a union bound over $d \ne 0$ refute `ValidExponent c` for every $c < 4$.
2. **Upper bound ($C \le 4$, Mandache 2021 / Fox–Sah–Sawhney–Stoner–Zhao 2020):**
   Develops subspace Fourier analysis and $U^2(W)$-control on $\mathbb{F}_2^n$ together with a nested box-norm outer partition regularity and 1-variable inner Fourier regularity loop. Combining a Cauchy–Schwarz triforce lower bound ($\ge \alpha^4 / 256$), 3-step $U^2(W)$ telescoping, and Jensen's inequality proves `ValidExponent 4` with explicit constant $K = 1/1024$.

## Verification

- `lake build`
- `lake env leanchecker Solution`
- Standard Lean axioms only: `propext`, `Classical.choice`, `Quot.sound` (zero `sorry`, zero `native_decide`, zero `set_option`).

## References

- J. Fox, A. Sah, M. Sawhney, D. Stoner, and Y. Zhao, *Triforce and corners*, Math. Proc. Cambridge Philos. Soc. **169**(1) (2020), 209–223, [doi:10.1017/S0305004119000173](https://doi.org/10.1017/S0305004119000173).
- M. Mandache, *A variant of the Corners theorem*, Math. Proc. Cambridge Philos. Soc. **171**(3) (2021), 607–621, [doi:10.1017/S0305004121000049](https://doi.org/10.1017/S0305004121000049).
- B. Green, *100 Open Problems*, Problem 19.

## License

Apache License 2.0. Statement definitions adapted from `google-deepmind/formal-conjectures` (Copyright The Formal Conjectures Authors).
