# Approximate counting and entropy of perfect matchings (result 113)

Declarations: ComparatorChallenges/MatchingEntropy.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `entropy_main`

Let V and E be types in universes u_1 and u_2, respectively. Assume that V and E are *finite*. Assume that equality on V is decidable. Assume that equality on E is decidable. Let G be an element of *loopless multigraph*(V, E). Let m ∈ ℕ.

Suppose that 0 < m. Suppose that (the number of elements of V) = 2 · m. Suppose that *set of perfect matchings*(G) is *nonempty*.

Let x ∈ *perfect matching polytope*(G). Let F = *marginal entropy*(x).

Then F − *supremum entropy of matching laws*(G, x) ≤ 8 · m · (1 − *exp*(−F / m)).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MatchingEntropy.lean#L58) · `OAI.MatchingEntropy.entropy_main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *exp* | `Real.exp` |
| *finite* | `Fintype` |
| *loopless multigraph* | `OAI.MatchingEntropy.LooplessGraph` |
| *marginal entropy* | `OAI.MatchingEntropy.marginalEntropy` |
| *nonempty* | `Nonempty` |
| *perfect matching polytope* | `OAI.MatchingEntropy.LooplessGraph.polytope` |
| *set of perfect matchings* | `OAI.MatchingEntropy.LooplessGraph.Matching` |
| *supremum entropy of matching laws* | `OAI.MatchingEntropy.maxMatchingEntropy` |
