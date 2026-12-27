# Average sensitivity of polynomial threshold functions (result 127)

Declarations: ComparatorChallenges/GotsmanLinial.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `gotsmanLinialStatement`

Let n and d be natural numbers.

Suppose that 1 ≤ n. Suppose that 1 ≤ d. Suppose that d ≤ n.

Let p be an element of *multivariate polynomial ring*({0, …, n − 1}, ℝ).

Suppose that p *is multilinear*. Suppose that *total degree*(p) ≤ d.

Then *average sensitivity*(*polynomial threshold function*(p)) ≤ 8 · d · √n.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GotsmanLinial.lean#L49) · `OAI.LeanBlast.GotsmanLinial.gotsmanLinialStatement`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *average sensitivity* | `OAI.LeanBlast.GotsmanLinial.averageSensitivity` |
| *is multilinear* | `OAI.LeanBlast.GotsmanLinial.IsMultilinear` |
| *multivariate polynomial ring* | `MvPolynomial` |
| *polynomial threshold function* | `OAI.LeanBlast.GotsmanLinial.polynomialThreshold` |
| *total degree* | `MvPolynomial.totalDegree` |
