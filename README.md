# Cap Set Constant Lower Bound (`C_4a`)

Lean 4.36.0 (`Mathlib v4.36.0`) formalization establishing the unconditional lower bound `C4aCapSet.cap_set_lower_bound`:

$$C_{4a} = \sup_{n \ge 1} r_3(n)^{1/n} > 2.2296736675$$

for constant `4a` in [`teorth/optimizationproblems`](https://teorth.github.io/optimizationproblems/constants/4a.html), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` in proofs and zero `native_decide`.

## Repository Layout

- [`lower-bound-lean/`](lower-bound-lean/) — Complete Lean 4.36.0 formalization (`Challenge.lean`, `Solution.lean`, `CapSetLowerBound/*.lean`, `formalization.yaml`, `comparator.json`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `SHA256SUMS.txt`). See [`lower-bound-lean/README.md`](lower-bound-lean/README.md) for the full proof architecture, literature references, verification tactics, and scope/limitations.
- `LICENSE` — Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (`CC-BY-NC-SA-4.0`).

## Building

```bash
cd lower-bound-lean
lake build
```

## AI Assistance

Prepared with AI assistance.

---

## License

This repository is licensed under [CC-BY-NC-SA-4.0](LICENSE) (Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International).
