# Exponential state costs for two-way automata (result 129)

Declarations: ComparatorChallenges/TwoWayDeterminization.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `explicit_family_main`

Let n ≥ 4.

There is an element A of *two-way nondeterministic automaton*(*relation*({0, …, (n − 2)₊ − 1}, {0, …, (n − 2)₊ − 1}), {0, …, n − 1}) with the following property.

Let L = *language*(A).

All of the following hold:
- L = *relational language*({0, …, (n − 2)₊ − 1}).
- Let Q be a type in universe u_1. Assume that Q is *finite*. Let B be an element of *two-way nondeterministic automaton*(*relation*({0, …, (n − 2)₊ − 1}, {0, …, (n − 2)₊ − 1}), Q). Suppose that *language*(B) = (the complement of L). Then in ℝ, (1 / 2) · 2<sup>⌊(n − 4)₊ / 127⌋</sup> − 1 ≤ (the number of elements of Q).
- Suppose that 131 ≤ n. Let Q be a type in universe u_2. Assume that Q is *finite*. Let D be an element of *two-way nondeterministic automaton*(*relation*({0, …, (n − 2)₊ − 1}, {0, …, (n − 2)₊ − 1}), Q). Suppose that D is *deterministic*. Suppose that *language*(D) = L. Then in ℝ, (1 / 2) · 2<sup>⌊(n − 4)₊ / 127⌋</sup> ≤ (the number of elements of Q).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayDeterminization.lean#L58) · `OAI.TwoWayComplementation.explicit_family_main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *deterministic* | `OAI.TwoWayComplementation.TwoNFA.Deterministic` |
| *finite* | `Fintype` |
| *language* | `OAI.TwoWayComplementation.TwoNFA.language` |
| *relation* | `SetRel` |
| *relational language* | `OAI.TwoWayComplementation.sourceLanguage` |
| *two-way nondeterministic automaton* | `OAI.TwoWayComplementation.TwoNFA` |
