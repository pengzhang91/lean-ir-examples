# A factor-two approximation for shortest common superstring (result 128)

Declarations: ComparatorChallenges/Superstring.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main`

There is a function f from *string list* to *string* with the following properties:
- f is *polynomial-time computable*.
- Let S be a *string list*. Then f(S) is a *common superstring* of S and *length*(f(S)) ≤ 2 · *shortest superstring length*(S).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L36) · `OAI.Superstring.main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is a *common superstring* of X” stands for *common superstring*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *common superstring* | `OAI.Superstring.IsCommonSuperstring` |
| *length* | `List.length` |
| *polynomial-time computable* | `OAI.Superstring.HasPolynomialImplementation` |
| *shortest superstring length* | `OAI.Superstring.opt` |
| *string* | `OAI.Superstring.Word` |
| *string list* | `OAI.Superstring.Instance` |
