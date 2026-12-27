# Exponential state costs for two-way automata (result 129)

Declarations: ComparatorChallenges/TwoWayComplementation.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `complementation_lower_bound_finite`

Let n ≥ 4.

There is an element A of *two-way nondeterministic automaton*(*relation*({0, …, (n − 2)₊ − 1}, {0, …, (n − 2)₊ − 1}), {0, …, n − 1}), depending only on n, with the following property.

Let Q be a finite type. Let B be an element of *two-way nondeterministic automaton*(*relation*({0, …, (n − 2)₊ − 1}, {0, …, (n − 2)₊ − 1}), Q).

Suppose that *language*(B) = (the complement of *language*(A)).

Then in ℝ, (1 / 2) · 2<sup>⌊(n − 4)₊ / 127⌋</sup> − 1 ≤ (the number of elements of Q).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TwoWayComplementation.lean#L36) · `OAI.TwoWayComplementation.complementation_lower_bound_finite`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *language* | `OAI.TwoWayComplementation.TwoNFA.language` |
| *relation* | `SetRel` |
| *two-way nondeterministic automaton* | `OAI.TwoWayComplementation.TwoNFA` |
