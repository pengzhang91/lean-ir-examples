# Approximate counting and entropy of perfect matchings (result 113)

Declarations: ComparatorChallenges/MatchingEntropyBounds.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `pointwise_entropy`

Let V and E be types in universes uV and uE, respectively. Assume that V and E are *finite*. Assume that equality on V is decidable. Assume that equality on E is decidable. Let G be an element of *loopless multigraph*(V, E). Let m ∈ ℕ.

Suppose that 0 < m. Suppose that (the number of elements of V) = 2 · m. Suppose that *set of perfect matchings*(G) is *nonempty*.

Let x ∈ *perfect matching polytope*(G). Let H = *supremum entropy of matching laws*(G, x).

Then *entropy*(x) − (2 − 2 / m) · *complement entropy*(x) ≤ H and H ≤ *entropy*(x).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropyBounds.lean#L73) · `OAI.MatchingEntropyBounds.Refined.pointwise_entropy`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *complement entropy* | `OAI.MatchingEntropyBounds.Refined.complementEntropy` |
| *entropy* | `OAI.MatchingEntropyBounds.entropy` |
| *finite* | `Fintype` |
| *loopless multigraph* | `OAI.MatchingEntropyBounds.LooplessGraph` |
| *nonempty* | `Nonempty` |
| *perfect matching polytope* | `OAI.MatchingEntropyBounds.LooplessGraph.polytope` |
| *set of perfect matchings* | `OAI.MatchingEntropyBounds.LooplessGraph.Matching` |
| *supremum entropy of matching laws* | `OAI.MatchingEntropyBounds.maxMatchingEntropy` |
