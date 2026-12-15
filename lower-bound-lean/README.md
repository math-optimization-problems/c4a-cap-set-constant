# A Lower Bound for the Cap Set Constant (`C_4a > 2.2296736675`)

We prove `C4aCapSet.cap_set_lower_bound` in Lean 4: the cap set growth constant in $\mathbb{F}_3^n$ satisfies $C_{4a} \ge 222967366751 / 10^{11} > 2.2296736675$.

## Background and Prior Bounds

A **cap set** in $\mathbb{F}_3^n$ is a subset $S \subseteq \mathbb{F}_3^n$ containing no nontrivial three-term arithmetic progression (equivalently, no three not-all-equal elements $a, b, c \in S$ with $a + b + c = 0$). Writing $r_3(n)$ for the maximum size of a cap set in $\mathbb{F}_3^n$, constant `4a` in [`teorth/optimizationproblems`](https://teorth.github.io/optimizationproblems/constants/4a.html) is defined as the smallest constant with $r_3(n) \le C_{4a}^{(1+o(1))n}$, equivalently

$$C_{4a} = \lim_{n \to \infty} r_3(n)^{1/n} = \sup_{n \ge 1} r_3(n)^{1/n}$$

by supermultiplicativity $r_3(m + n) \ge r_3(m) r_3(n)$ (Fekete's lemma). Lean formalizes the $\sup$ definition directly and proves `maxCapSet_mul_le`; the $\sup = \lim$ equality itself is not separately formalized.

Relevant bounds (snapshot as of 2026-12-15; an asterisk `*` indicates limited independent verification under `teorth/optimizationproblems` conventions, and this formalization is likewise unreviewed):

- **J. S. Ellenberg and D. Gijswijt (2017)** (*Annals of Mathematics* 185, 339–343, `doi:10.4007/annals.2017.185.1.8`; `[EG2016]`): upper bound $C_{4a} \le 2.756$.
- **F. Tyrrell (2023)** (*Discrete Analysis* 2023:20, `arXiv:2209.10045`): $C_{4a} \ge 2.2180$.
- **B. Romera-Paredes et al. (2024)** (*Nature* 625, 468–475, `doi:10.1038/s41586-023-06924-6`): $C_{4a} \ge 2.2202$.
- **Z. Lu (2026)** (`arXiv:2611.30110`): $C_{4a} > 2.229206468135$ via two-color recursion and cone filling.
- **A. LaVerdi (2026)** ([`aa3817c`](https://github.com/alexanderlvdi/capset-lower-bound-/tree/aa3817c)): $2.2296357841^*$ via a 372-row construction.
- **J. Linge (2026)** ([`9e6632ae`](https://github.com/Jacklinge12/capset-capacity-bound/tree/9e6632aea4ba76622e99885651350e9079aebe4c)): $2.2296496059^*$, recording a 27-row 8-bit gadget whose two-copy gluing yields LaVerdi's 372-row family.
- **J. Qian (2026)** (see [`constants/4a.md`](https://teorth.github.io/optimizationproblems/constants/4a.html)): $2.229671139787$ (the asterisk was removed on 13 December 2026 following A. Canli's independent replay of the certificate).
- **This formalization**: adapts Lu's recursion and cone filling with Linge's 27-row gadget, certifying a 28-step synchronizer $A^{14} B^{14}$, uniform acceptance bounds for $b \ge 144$, and four spectral bootstrap steps giving

$$C_{4a} \ge \frac{222967366751}{10^{11}} > \frac{22296736675}{10^{10}} = 2.2296736675.$$

- **Later bounds**: `@deletfsi` ([`cap-set-growth-constant`](https://github.com/deletfsi/cap-set-growth-constant), whose [`NOTICE.md`](https://github.com/deletfsi/cap-set-growth-constant/blob/main/NOTICE.md) acknowledges inheriting this 28-step construction and Lean base) reports stronger bounds including `2.22967576593*` (`[WU2026]`) and `2.22967738323*` (`[WU2026-v2]`), and `constants/4a.md` lists further candidate bounds (such as `2.229710563*`).

## Proof Overview

The proof consists of 22 transitively imported modules under `CapSetLowerBound/` (plus entry files `Challenge.lean` and `Solution.lean`, 24 `.lean` files total), organized into five stages:

1. **Cap-set fundamentals, 28-step synchronizer, and spectral recursion (`CapBasicsAndSlots`, `Gadget28Sync`, `SpectralTwoColor`)**:
   Defines `IsCapSet`, `maxCapSet`, and `capSetConstant`, proves supermultiplicativity (`maxCapSet_mul_le`) and two-color slot realization, verifies the 28-step synchronizer $A^{14} B^{14}$ over Linge's 27-row 8-bit gadget (`admittedAB28_isSynchronizing`), and derives positive-vector spectral bounds and exponential cone-tail estimates (`spectral_lower_bound_AB28`).
2. **7-dimensional two-color slot alphabets (`AlphabetCoreAndMasks`, `AlphabetSpecs`)**:
   Constructs the 200-point ordinary alphabet $U = U_{\mathrm{iso}} \cup U_{\mathrm{act}}$ ($64 + 136$) and 182-point marked alphabet $M$ ($16 + 83 + 83$) in $\mathbb{F}_3^7$ with bitmask leaf checks and star-fiber specifications.
3. **Pivot matching, binary-matrix rank bounds, and acceptance recurrence (`WindowDPAndMatching`, `SchurPivotAndQPoch`, `BinGLAndJacobi`, `NodeColorAndMixed`, `NodeRecoveryAndAllNZ`, `BinGLFullRankAndS1`, `WindowPreAcceptAndMartingale`, `PreAcceptSoundAndEta`)**:
   Verifies two pivot-matching tables (`table26` with 22 entries, `table37` with 61 entries; 83 total) and establishes rank, recovery, and uniform conservative acceptance bounds for every block size $b \ge 144$ (replacing Lu's block-specific Table 2 bounds): `etaOpt1` ($\eta = 313235968350 / 10^{12}$, giving a single-zero-position word acceptance lower bound $\eta$ and $\eta/2$ per specified nonzero output color) and `bOpt1` ($B = 288788 / 10^6$, bounding the joint average over configurations and all-nonzero words).
4. **Fiber pullback and layered cone filling (`GenCapAndFiberPullback`, `SignedFlipAndType1`, `BaseNodeAndRays`, `DimPadAndConeFilling`)**:
   Builds the three-level fiber hierarchy, dimension padding, and Type-1 ray chains to prove `filling_on_cone` (adapting Lu's Proposition 5.2).
5. **Paraboloid base and four-step spectral bootstrap (`ParaboloidAndFP64`, `WeightsAndStepMatrix`, `WalkDPAndLiveBad`, `KMatricesAndInclExcl`, `BootstrapCertsAndMain`, `Solution`)**:
   Certifies the 9-point paraboloid in $\mathbb{F}_3^3$ ($2 < C_{4a}$). Uses a first-order Bonferroni lower bound ($K_{\mathrm{all}} - K_{\mathrm{bad1}} - K_{\mathrm{bad2}} \le K_{\mathrm{admitted}}$) computed by two 1D shifted-score dynamic programs in fixed-point arithmetic (`fpScale = 2^64` over `Nat`). Chains four spectral bootstrap steps:
   $2 \to 2.2293319717$, $2.2293319716 \to 2.2296731831$, $2.2296731830 \to 2.2296736668$, and $2.2296736667 \to 2.22967366751$, where each subsequent step subtracts $10^{-10}$ from the preceding certified target to satisfy the strict input hypothesis $z < C_{4a}$ of `bootstrapStep_sound`, concluding `C4aCapSet.cap_set_lower_bound`.

## Sources and Attribution

- **Method**: Two-color recursion, 7D slot alphabets, grouped-node binary-flag cone filling (Proposition 5.2), closed-walk synchronization, and spectral bootstrapping are adapted from ZeHua Lu (`arXiv:2611.30110`).
- **Gadget data**: `gadgetRows` in `CapSetLowerBound/Gadget28Sync.lean` is reused verbatim from Jack Linge (`Jacklinge12/capset-capacity-bound`, commit `9e6632aea4ba76622e99885651350e9079aebe4c`), whose two-copy gluing yields Alexander LaVerdi's 372-row family (`aa3817c`). See [`NOTICE`](NOTICE) for third-party data boundaries.
- **New here**: Verification of the 28-step $A^{14} B^{14}$ synchronizer, uniform $b \ge 144$ acceptance proofs, four fixed-point spectral certificates, and the Lean formalization.

## Verification & Building

Toolchain: Lean 4.36.0 with Mathlib v4.36.0.

- `Solution.lean` and its 22 transitively imported modules contain no `sorry` or `native_decide`; finite checks use `decide +kernel` and `decide`. The main theorem `C4aCapSet.cap_set_lower_bound` depends only on `propext`, `Classical.choice`, and `Quot.sound`.
- Offline discovery of the synchronizer and bootstrap certificates lies outside Lean (search scripts are not included); Lean verifies the resulting certificates.
- `SHA256SUMS.txt` covers the 32 files in `lower-bound-lean/` other than itself. Comparator configuration is provided in `comparator.json`.

```bash
sha256sum -c SHA256SUMS.txt
lake exe cache get
lake build
```

The default build includes `Challenge.lean`, which carries the single intentional Comparator `sorry` placeholder (one expected warning). To inspect axioms of the main theorem, run `#print axioms C4aCapSet.cap_set_lower_bound` in an environment importing `Solution`.

## License

Copyright (c) 2026 G. Du. Licensed under [CC-BY-NC-SA-4.0](../LICENSE). See [`NOTICE`](NOTICE) for third-party data attribution.
