# Homogeneous depth-five lower bounds for iterated matrix multiplication (result 135)

Declarations: ComparatorChallenges/DepthFive.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main`

All of the following hold:
- There is threshold ∈ ℕ with the following property. Let N ≥ threshold. Let circuit be an element of *homogeneous depth-five circuit*(ℂ, N). Suppose that the *computed polynomial* of circuit = *iterated matrix multiplication polynomial*(ℂ, N). Then in ℝ, N<sup>√N / 400</sup> ≤ the *number of nodes* of circuit.
- There is threshold ∈ ℕ with the following property. Let F be a type that is a *field*. Assume that F *has characteristic zero*. Let N ≥ threshold. Let circuit be an element of *homogeneous depth-five circuit*(F, N). Suppose that the *computed polynomial* of circuit = *iterated matrix multiplication polynomial*(F, N). Then in ℝ, N<sup>√N / 400</sup> ≤ the *number of nodes* of circuit.
- Let F be a type that is a *field*. Let N ≥ 2. Then there is an element circuit of *homogeneous depth-five circuit*(F, N) such that the *computed polynomial* of circuit = *iterated matrix multiplication polynomial*(F, N) and the *number of nodes* of circuit ≤ *explicit gate count*(N) and in ℝ, *explicit gate count*(N) ≤ N<sup>√N + 4</sup>.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/DepthFive.lean#L118) · `OAI.Problem335.main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some functions read as a noun phrase: “the *computed polynomial* of X” stands for *computed polynomial*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *computed polynomial* | `OAI.Problem335.circuitValue` |
| *explicit gate count* | `OAI.Problem335.upperGateBound` |
| *field* | `Field` |
| *has characteristic zero* | `CharZero` |
| *homogeneous depth-five circuit* | `OAI.Problem335.Depth5Circuit` |
| *iterated matrix multiplication polynomial* | `OAI.Problem335.imm` |
| *number of nodes* | `OAI.Problem335.circuitSize` |
