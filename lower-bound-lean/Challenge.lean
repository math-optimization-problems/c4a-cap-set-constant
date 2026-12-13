module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Pi

/-!
# Palomar Challenge: Cap Set Constant Lower Bound `C_4a > 2.2296736675`

Canonical formalization of `teorth/optimizationproblems` constant `4a` (the asymptotic
growth constant of cap sets in `𝔽₃ⁿ`, i.e., subsets of `𝔽₃ⁿ` containing no nontrivial
three-term arithmetic progression).

Target theorem:
`(22296736675 / 10000000000 : ℝ) < capSetConstant`
(improving previously recorded lower bounds on `teorth/optimizationproblems` `constants/4a.md`,
including Alexander LaVerdi (2026, `2.2296357841*`, `[LaV2026]`) and
Jack Linge (2026, `2.2296496059*`, `[Lin2026]`)).
-/

@[expose] public section

namespace C4aCapSet

/-- A finite subset `S ⊆ (Fin n → ZMod 3)` is a cap set if it contains no nontrivial
three-term arithmetic progression, equivalently no three not-all-equal elements summing to `0`. -/
def IsCapSet {n : ℕ} (S : Finset (Fin n → ZMod 3)) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a + b + c = 0 → a = b ∧ b = c

/-- `maxCapSet n` is the maximum cardinality of a cap set in `𝔽₃ⁿ`. -/
noncomputable def maxCapSet (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ S : Finset (Fin n → ZMod 3), IsCapSet S ∧ S.card = k}

/-- The cap set constant `C_4a := sup_{n ≥ 1} (maxCapSet n)^(1/n)`. -/
noncomputable def capSetConstant : ℝ :=
  sSup {x : ℝ | ∃ n : ℕ, 1 ≤ n ∧ x = (maxCapSet n : ℝ) ^ ((n : ℝ)⁻¹)}

/-- Target lower bound `2.2296736675 < capSetConstant`. -/
theorem cap_set_lower_bound : (22296736675 / 10000000000 : ℝ) < capSetConstant := by
  sorry

end C4aCapSet
