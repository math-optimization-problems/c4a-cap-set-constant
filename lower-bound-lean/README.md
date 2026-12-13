# CapSetLowerBound: Lower Bound `C_4a > 2.2296736675` on the Cap Set Constant

This directory contains a self-contained Lean 4.36.0 (`Mathlib v4.36.0`) formalization proving `C4aCapSet.cap_set_lower_bound`: the cap set growth constant in $\mathbb{F}_3^n$ satisfies $C_{4a} > 2.2296736675$. All combinatorial constructions and product bounds are verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) without `native_decide`.

## Mathematical Background & Comparison with Prior Literature

A **cap set** in $\mathbb{F}_3^n$ is a subset $S \subseteq \mathbb{F}_3^n$ containing no nontrivial three-term arithmetic progression (equivalently, no three not-all-equal elements $a, b, c \in S$ satisfying $a + b + c = 0$). Writing $r_3(n)$ for the maximum cardinality of a cap set in $\mathbb{F}_3^n$, the cap set constant tracked as constant `4a` in [`teorth/optimizationproblems`](https://teorth.github.io/optimizationproblems/constants/4a.html) is

$$C_{4a} := \sup_{n \ge 1} r_3(n)^{1/n} = \lim_{n \to \infty} r_3(n)^{1/n}.$$

- **Ellenberg and Gijswijt (2017)** (`[EG2016]`, [doi:10.4007/annals.2017.185.1.8](https://doi.org/10.4007/annals.2017.185.1.8)) proved the upper bound $C_{4a} \le 2.756$.
- **Tyrrell (2023)** (`[T2023]`, [doi:10.48550/arXiv.2209.10045](https://doi.org/10.48550/arXiv.2209.10045)) proved $C_{4a} \ge 2.2180$.
- **Lu (2026)** (`[L2026]`, [doi:10.48550/arXiv.2611.30110](https://doi.org/10.48550/arXiv.2611.30110)) introduced two-color recursion over 7-dimensional slot alphabets ($U = 64 + 136$, $M = 16 + 83 + 83$), closed-walk synchronization, grouped-node binary-flag cone filling (Proposition 5.2), and spectral bootstrapping to prove $C_{4a} > 2.229206468135$.
- **LaVerdi (2026)** (`[LaV2026]`) and **Linge (2026)** (`[Lin2026]`) refined Lu's synchronizer to report candidate bounds $2.2296357841^*$ and $2.2296496059^*$, respectively (an asterisk `*` denotes an unrefereed entry on `teorth/optimizationproblems`), where Linge recorded a 27-row 8-bit gadget family extracted from LaVerdi's 372-row construction.

Adapting Lu's (2026) two-color 7-dimensional slot recursion, binary-flag cone filling, and spectral bootstrap—formalizing these recursion, cone-filling, and spectral-bootstrap steps in Lean 4.36.0—and using the 27-row 8-bit gadget family recorded by Linge (`[Lin2026]`) in the LaVerdi–Linge construction to certify a 28-step closed-walk AB-block synchronizer $A^{14} B^{14}$ (14 $A$-layout steps followed by 14 $B$-layout steps, with positions $0$ and $27$ handled separately in the DP certificate and $A^{13} B^{13}$ on the middle 26 steps), this repository proves unconditionally:

$$C_{4a} \ge \frac{222967366751}{10^{11}} > \frac{22296736675}{10^{10}} = 2.2296736675.$$

## Proof Architecture

The Lean project contains 24 `.lean` source files (`Solution.lean` imports `CapSetLowerBound.BootstrapCertsAndMain`, never `Challenge.lean`) across five stages:

1. **Cap-Set Fundamentals, 28-Step AB-Block Synchronizer & Spectral Recursion (`CapBasicsAndSlots`, `Gadget28Sync`, `SpectralTwoColor`)**:
   Defines `IsCapSet`, `maxCapSet`, and `capSetConstant` mirroring `Challenge.lean`, proves supermultiplicativity and two-color slot realization, verifies the 28-step AB-block synchronizing gadget $A^{14} B^{14}$ (14 $A$-layout steps and 14 $B$-layout steps, with endpoints $0$ and $27$ handled separately in `WalkDPAndLiveBad`) over the 27-row 8-bit gadget family of `[Lin2026]` (`admittedAB28_isSynchronizing`), and derives the Perron–Frobenius and Chernoff cone-tail lower bound (`spectral_lower_bound_AB28`).
2. **7-Dimensional Two-Color Slot Alphabets (`AlphabetCoreAndMasks`, `AlphabetSpecs`)**:
   Constructs the 200-point ordinary alphabet $U = U_{\mathrm{iso}} \cup U_{\mathrm{act}}$ and 182-point marked alphabet $M$ in $\mathbb{F}_3^7$ together with their bitmask leaf checks and star-fiber specifications.
3. **Pivot Matching, Binary-Flag Full-Rank Bound & Acceptance Recurrence (`WindowDPAndMatching`, `SchurPivotAndQPoch`, `BinGLAndJacobi`, `NodeColorAndMixed`, `NodeRecoveryAndAllNZ`, `BinGLFullRankAndS1`, `WindowPreAcceptAndMartingale`, `PreAcceptSoundAndEta`)**:
   Proves the lifted 83-entry pivot matching, Schur-complement and $q$-Pochhammer determinant-free binary-flag full-rank bounds over $\mathbb{F}_2$, zero-sum recovery, and a parameterized counting recurrence over binary-matrix rows deriving a one-zero acceptance-rate lower bound for every block size $b \ge 144$ used in cone filling.
4. **Fiber Pullback & Layered Cone Filling (`GenCapAndFiberPullback`, `SignedFlipAndType1`, `BaseNodeAndRays`, `DimPadAndConeFilling`)**:
   Builds the three-level fiber hierarchy, dimension padding, and Type-1 ray chains to prove the layered cone-filling theorem (`filling_on_cone`, a Lean 4.36.0 version of Lu's cone-filling argument, Proposition 5.2).
5. **Paraboloid Base & Four-Step 64-Bit Fixed-Point Spectral Bootstrap (`ParaboloidAndFP64`, `WeightsAndStepMatrix`, `WalkDPAndLiveBad`, `KMatricesAndInclExcl`, `BootstrapCertsAndMain`, `Solution`)**:
   Certifies the explicit 9-point paraboloid in $\mathbb{F}_3^3$ ($2 < C_{4a}$), formalizes 1D shifted-score Laurent-polynomial inclusion-exclusion in 64-bit fixed-point `Nat` interval arithmetic (`fpScale = 2^64`), and chains four kernel-checked bootstrap steps ($2 \to 2.2293319717 \to 2.2296731831 \to 2.2296736668 \to 2.22967366751$) to conclude `C4aCapSet.cap_set_lower_bound`.

### Arithmetic and Tactics

All bitmask alphabet checks, 28-step synchronizer verifications, 83-entry pivot matchings, and four 64-bit fixed-point spectral bootstrap certificates are checked inside the Lean 4.36.0 kernel using `decide +kernel` and `decide` (without `native_decide`); algebraic, probabilistic, and spectral proofs use `omega`, `simp`, `positivity`, `ring`, `linarith`, `norm_num`, `field_simp`, and `nlinarith`.

## Scope & Limitations

- The proof holds unconditionally under standard Lean 4 foundations (`propext`, `Classical.choice`, `Quot.sound`). Offline discovery of the 28-step synchronizer parameters and four bootstrap certificates lies outside Lean; every mathematical step and fixed-point check is verified inside Lean 4.36.0.
- The lower bound $C_{4a} > 2.2296736675$ remains well below the Ellenberg–Gijswijt upper bound $2.756$ and does not determine the exact value of $C_{4a}$.

## Building

```bash
lake build
```

## AI Assistance

Prepared with AI assistance.

---

## License

This repository is licensed under [CC-BY-NC-SA-4.0](../LICENSE) (Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International).
