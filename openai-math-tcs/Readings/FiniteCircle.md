# The sharp exponential scale of edit-distance distortion (result 099)

Declarations: ComparatorChallenges/FiniteCircle.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `finiteCircle_fullMain`

There are c, C, a, C', δ, ε ∈ ℝ and d₀ ∈ ℕ with the following properties:
- 0 < c.
- 0 < C.
- 0 < a.
- 0 < C'.
- 0 < δ.
- 0 < ε.
- constants a, C', δ and ε admit *binary coding transfers*.
- C is a *uniform upper constant* for length caps from d₀.
- Let α be a finite type. Suppose that 2 ≤ (the number of elements of α). For every d ≥ d₀, *exp*(c · *scale exponent*(d)) ≤ *edit distortion*(α, d) ≤ *exp*(C · *scale exponent*(d)).
- For every d ≥ d₀, length cap d has a *masked witness* with code constants a and C', locality δ and lower-bound constant c and length cap d has an *excluded-coordinate witness* with code constants a and C', locality ε and lower-bound constant c and *exp*(c · *scale exponent*(d)) ≤ *supremum over alphabets*(d) ≤ *exp*(C · *scale exponent*(d)).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/FiniteCircle.lean#L225) · `OAI.finiteCircle_fullMain`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is a *uniform upper constant* for length caps from Y” stands for *uniform upper constant*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *binary coding transfers* | `OAI.FiniteCircle.TwoCodes` |
| *edit distortion* | `OAI.FiniteCircle.E` |
| *excluded-coordinate witness* | `OAI.FiniteCircle.ExcludedWitness` |
| *exp* | `Real.exp` |
| *masked witness* | `OAI.FiniteCircle.MaskWitness` |
| *scale exponent* | `OAI.FiniteCircle.exponentScale` |
| *supremum over alphabets* | `OAI.FiniteCircle.alphabetSupremum` |
| *uniform upper constant* | `OAI.FiniteCircle.UniformUpper` |
