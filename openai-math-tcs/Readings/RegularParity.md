# Parity is not in QAC⁰ (result 274)

Declarations: ComparatorChallenges/RegularParity.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `parity_lower_bound_polynomial_size`

Let d, k and C be natural numbers.

Suppose that 0 < d. Suppose that 0 < k. Suppose that 0 < C.

Then there is n₀ ∈ ℕ, depending only on d, k and C, with the following property.

Let n ∈ ℕ.

Suppose that n ≥ n₀.

Let N ≥ n with N ≤ C · (n + 1)<sup>k</sup>. Let layers be a list of elements of *circuit layer*(N) with *length*(layers) ≤ d. Let out ∈ {0, …, N − 1}.

Then there is an element x of *word*(n) such that *success probability*(*circuit matrix*(layers), out, x) < 2 / 3.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RegularParity.lean#L63) · `OAI.QAC.parity_lower_bound_polynomial_size`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *circuit layer* | `OAI.QAC.PhysicalLayer` |
| *circuit matrix* | `OAI.QAC.physicalCircuitMatrix` |
| *length* | `List.length` |
| *success probability* | `OAI.QAC.successProbability` |
| *word* | `OAI.QAC.Word` |
