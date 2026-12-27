# Rapid mixing of graph switches for every degree sequence (result 131)

Declarations: ComparatorChallenges/SwitchChain.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `switch_chain_main`

Let n ∈ ℕ. Let d be a function from {0, …, n − 1} to ℕ. Let A = *full set*(*realization*(n, d)).

Suppose that 4 ≤ n. Suppose that d(v) ≤ (n − 1)₊ for every v ∈ {0, …, n − 1}. Suppose that d is *graphical* on n vertices.

All of the following hold:
- There is t ∈ ℕ such that *total variation distance to uniform*(n, d, t, G) ≤ 1 / 4 for every element G of *realization*(n, d); call this fact h_3. Then *mixing time*(n, d) ≤ 2 · n<sup>8</sup>.
- Suppose that #A = 1. All of the following hold:
  - *total variation distance to uniform*(n, d, 0, G) ≤ 1 / 4 for every element G of *realization*(n, d).
  - Suppose that there is t ∈ ℕ such that *total variation distance to uniform*(n, d, t, G) ≤ 1 / 4 for every element G of *realization*(n, d). Then *mixing time*(n, d) = 0.
- Suppose that 1 < #A. Then the switch chain of d on n vertices has *spectral gap at least* 1 / (24 · n<sup>2</sup> · (n choose 4)).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L155) · `OAI.Problem315.switch_chain_main`

## `switch_chain_tv_bound`

Let n ∈ ℕ. Let d be a function from {0, …, n − 1} to ℕ. Let A = *full set*(*realization*(n, d)).

Suppose that 4 ≤ n. Suppose that d(v) ≤ (n − 1)₊ for every v ∈ {0, …, n − 1}. Suppose that d is *graphical* on n vertices. Suppose that 1 < #A.

Let t ∈ ℕ. Let G be an element of *realization*(n, d).

Then *total variation distance to uniform*(n, d, t, G) ≤ (√#A / 2) · *exp*(−t / (24 · n<sup>2</sup> · (n choose 4))).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L159) · `OAI.Problem315.switch_chain_tv_bound`

## `switch_connectivity`

Let n ∈ ℕ. Let d be a function from {0, …, n − 1} to ℕ.

Suppose that 4 ≤ n. Suppose that d(v) ≤ (n − 1)₊ for every v ∈ {0, …, n − 1}. Suppose that d is *graphical* on n vertices.

Let G and H be elements of *realization*(n, d).

Then G is related to H by the *reflexive transitive closure* of *switch step*(n, d).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L163) · `OAI.Problem315.switch_connectivity`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is *graphical* on X vertices” stands for *graphical*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *exp* | `Real.exp` |
| *full set* | `Finset.univ` |
| *graphical* | `OAI.Problem315.Graphical` |
| *mixing time* | `OAI.Problem315.mixingTime` |
| *realization* | `OAI.Problem315.GraphState` |
| *reflexive transitive closure* | `Relation.ReflTransGen` |
| *spectral gap at least* | `OAI.Problem315.hasSpectralGapAtLeast` |
| *switch step* | `OAI.Problem315.SwitchStep` |
| *total variation distance to uniform* | `OAI.Problem315.tvDistanceFrom` |
