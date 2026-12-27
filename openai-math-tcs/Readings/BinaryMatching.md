# Approximate counting and entropy of perfect matchings (result 113)

Declarations: ComparatorChallenges/BinaryMatching.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `deterministic_approximate_counting`

There are a function A from *multigraph instance* to ℕ and an element M of *polynomial-time Turing computation*(*binary input encoding*, *binary digits*, A) with the following properties:
- *stack alphabet*(the *underlying machine* of (the *computation data* of M), k) is *finite* for every element k of *stack index*(the *underlying machine* of (the *computation data* of M)).
- There is a *polynomial* P over ℕ, depending only on A and M, with the following property. Let G be a *multigraph instance*. Then *length*(the *binary digits* of A(G)) ≤ (the value of P at *length*(*binary input encoding*(G))).
- Let G be a *multigraph instance*. All of the following hold:
  - A(G) ≤ *weighted perfect matching count*(G).
  - *weighted perfect matching count*(G) ≤ 2<sup>9 · (the *vertex count* of G)</sup> · A(G).
  - A(G) = 0 if and only if *weighted perfect matching count*(G) = 0.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryMatching.lean#L66) · `OAI.BinaryMatching.deterministic_approximate_counting`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some functions read as a noun phrase: “the *binary digits* of X” stands for *binary digits*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *binary digits* | `Nat.bits` |
| *binary input encoding* | `OAI.BinaryMatching.encodeInput` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *finite* | `Finite` |
| *length* | `List.length` |
| *multigraph instance* | `OAI.BinaryMatching.Input` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *vertex count* | `OAI.BinaryMatching.Input.n` |
| *weighted perfect matching count* | `OAI.BinaryMatching.count` |
