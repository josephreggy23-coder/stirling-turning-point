<!-- umbrella-banner -->
<p align="center"><img src=".github/banner-figure.png" alt="A Closed-Form Turning Point for Third-Order Stirling Polynomial Zeros" width="100%"></p>
<!-- /umbrella-banner -->

# Exact turning point for Stirling polynomial zeros

A turning point for the zeros of third-order Stirling cycle polynomials (Deb–Sokal, Problem 7.4) in closed form. The closed form is proved and its key identities are checked in Lean. Convergence of the zeros to it is heuristic and numerical.

- Paper: [paper.pdf](paper.pdf)
- Verify: `lake exe cache get && lake env lean StirlingTip.lean` (Lean 4.36.0, pinned in `lean-toolchain`)
- Python dependencies: `python -m pip install python-flint numpy mpmath`
- Numerics: `python check_tip_numerics.py` (needs python-flint, numpy, mpmath)
- Constants: `python tip_constants.py` prints the turning point and the three Airy branches (needs mpmath)
- Collection: [lean-conjecture-notes](https://github.com/josephreggy23-coder/lean-conjecture-notes)

Not peer reviewed. Priority is not asserted; corrections are welcome through issues.
