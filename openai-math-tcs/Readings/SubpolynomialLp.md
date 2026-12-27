# Subpolynomial dimension reduction in Lₚ (result 094)

Declarations: ComparatorChallenges/SubpolynomialLp.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `source_main`

Let p ∈ ℝ.

Suppose that 1 < p. Suppose that p ≠ 2.

All of the following hold:
- Let D ∈ ℝ. Suppose that 1 < D. Then there is C ∈ ℝ, depending only on p and D, with the following property. For every n ≥ 2, *least dimension*(p, n, D) is a *sufficient dimension* for n points with exponent p and distortion D and *natural logarithm*(n) / *natural logarithm*(1 + 2 · D) ≤ *least dimension*(p, n, D) ≤ *exp*(C · *natural logarithm*(n)<sup>*γ*(p)</sup>).
- For every n ≥ 9, *least dimension*(p, n, 1) is a *sufficient dimension* for n points with exponent p and distortion 1 and ⌊(n − 1)₊ / 4⌋<sup>2</sup> ≤ *least dimension*(p, n, 1) ≤ (n choose 2).
- For every D ∈ ℝ with 1 ≤ D, *natural logarithm*(*least dimension*(p, n, D)) / *natural logarithm*(n) → (0 if 1 < D, and 2 otherwise) as n → ∞ in ℕ.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubpolynomialLp.lean#L32) · `OAI.SubpolynomialLp.source_main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “W is a *sufficient dimension* for Y points with exponent X and distortion Z” stands for *sufficient dimension*(X, Y, Z, W). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *exp* | `Real.exp` |
| *least dimension* | `OAI.SubpolynomialLp.dimension` |
| *natural logarithm* | `Real.log` |
| *sufficient dimension* | `OAI.SubpolynomialLp.GoodDimension` |
| *γ* | `OAI.SubpolynomialLp.gamma` |
