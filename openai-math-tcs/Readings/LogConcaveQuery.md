# Subpolynomial query complexity for log-concave sampling (result 139)

Declarations: ComparatorChallenges/LogConcaveQuery.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `exact_source_main`

All of the following hold:
- Let ε ∈ ℝ. Suppose that 0 < ε. Then there is C ∈ ℝ, depending only on ε, with the following property. For every d ≥ 2, *extended real value*(*query complexity*(d)) ≤ *extended positive part*(C · d<sup>ε</sup>).
- There is c ∈ ℝ with the following properties:
  - 0 < c.
  - There is d₀ ∈ ℕ with the following properties:
    - 2 ≤ d₀.
    - For every d ≥ d₀, *extended positive part*(c · *natural logarithm*(d)) ≤ *extended real value*(*query complexity*(d)).
- *infimal polynomial exponent* = 0.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/LogConcaveQuery.lean#L81) · `OAI.LogConcaveSampling.exact_source_main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *extended positive part* | `ENNReal.ofReal` |
| *extended real value* | `ENat.toENNReal` |
| *infimal polynomial exponent* | `OAI.LogConcaveSampling.gammaStar` |
| *natural logarithm* | `Real.log` |
| *query complexity* | `OAI.LogConcaveSampling.queryComplexity` |
