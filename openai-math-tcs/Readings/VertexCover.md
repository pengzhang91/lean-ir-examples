# The Unique Games Conjecture and optimal approximation thresholds (result 102)

Declarations: ComparatorChallenges/VertexCover.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `explicit_cover_gap`

For every m ≥ 4, *gap reduction*(m) is *nonempty*.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L145) · `OAI.VertexCover.explicit_cover_gap`

## `every_fixed_factor_below_two`

Let α ∈ ℝ with 1 ≤ α.

Suppose that α < 2.

Let algorithm be an element of *approximation algorithm*(α).

Then *decision procedure for 3 SAT* is *nonempty*.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L148) · `OAI.VertexCover.every_fixed_factor_below_two`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *approximation algorithm* | `OAI.VertexCover.Approximation` |
| *decision procedure for 3 SAT* | `OAI.VertexCover.ThreeSATDecision` |
| *gap reduction* | `OAI.VertexCover.GapReduction` |
| *nonempty* | `Nonempty` |
