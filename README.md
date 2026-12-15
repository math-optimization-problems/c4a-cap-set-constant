# A Lower Bound for the Cap Set Constant (`C_4a`)

We prove `C4aCapSet.cap_set_lower_bound` in Lean 4.36.0 (`Mathlib v4.36.0`): for constant `4a` in [`teorth/optimizationproblems`](https://teorth.github.io/optimizationproblems/constants/4a.html),

$$C_{4a} = \sup_{n \ge 1} r_3(n)^{1/n} \ge \frac{222967366751}{10^{11}} > 2.2296736675.$$

The Lean project lives in [`lower-bound-lean/`](lower-bound-lean/), with Comparator configuration in [`lower-bound-lean/comparator.json`](lower-bound-lean/comparator.json). See [`lower-bound-lean/README.md`](lower-bound-lean/README.md) for the proof overview, prior bounds, attribution, and verification instructions.

## Building

```bash
cd lower-bound-lean
lake exe cache get
lake build
```

## AI Assistance

Prepared with AI assistance.

---

## License

Copyright (c) 2026 G. Du.

This repository is licensed under [CC-BY-NC-SA-4.0](LICENSE) (Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International). Third-party numeric data attribution is recorded in [`NOTICE`](NOTICE).
