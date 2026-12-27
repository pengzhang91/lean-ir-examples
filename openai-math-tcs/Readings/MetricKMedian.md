# The metric k-median approximation threshold and recovery (result 125)

Declarations: ComparatorChallenges/MetricKMedian.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main_finite_work`

Let ε ∈ ℝ.

Suppose that 0 < ε.

Then there are a function algorithm from *k-median instance* to lists of Booleans and an element P of *polynomial-time Turing computation*(*instance encoding*, *identity*, algorithm) with the following properties:
- *stack alphabet*(the *underlying machine* of (the *computation data* of P), k) is *finite* for every element k of *stack index*(the *underlying machine* of (the *computation data* of P)).
- algorithm(I) is *threshold-approximate* for I with excess ε for every *k-median instance* I.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MetricKMedian.lean#L59) · `OAI.MetricKMedian.main_finite_work`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Z is *threshold-approximate* for Y with excess X” stands for *threshold-approximate*(X, Y, Z). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *computation data* of X” stands for *computation data*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *finite* | `Finite` |
| *identity* | `id` |
| *instance encoding* | `OAI.MetricKMedian.encodeInstance` |
| *k-median instance* | `OAI.MetricKMedian.Instance` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *threshold-approximate* | `OAI.MetricKMedian.Correct` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
