# Exponential state costs for two-way automata (result 129)

Declarations: ComparatorChallenges/OneWayLiveness.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main_theorem`

Let h ≥ 2.

All of the following hold:
- There is an element N of *nondeterministic recognizer*(*alphabet*(h), h + 3) with the following properties:
  - N is *one-way*.
  - N *nondeterministically recognizes* *one-way liveness*(h) with nonempty-run flag b for every Boolean b.
- Let b be a Boolean. Let s ∈ ℕ. Let D be an element of *deterministic recognizer*(*alphabet*(h), s). Suppose that D *deterministically recognizes* *one-way liveness*(h) with nonempty-run flag b. Then 2<sup>⌊(h − 2)₊ / 31⌋</sup> ≤ 4 · (s + (2 if b = *true*, and 1 otherwise))<sup>2</sup>.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneWayLiveness.lean#L95) · `OAI.OneWayLiveness.main_theorem`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X *deterministically recognizes* Z with nonempty-run flag Y” stands for *deterministically recognizes*(X, Y, Z). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *alphabet* | `OAI.OneWayLiveness.Alphabet` |
| *deterministic recognizer* | `OAI.OneWayLiveness.DMachine` |
| *deterministically recognizes* | `OAI.OneWayLiveness.DMachine.Recognizes` |
| *nondeterministic recognizer* | `OAI.OneWayLiveness.NMachine` |
| *nondeterministically recognizes* | `OAI.OneWayLiveness.NMachine.Recognizes` |
| *one-way* | `OAI.OneWayLiveness.NMachine.NoLeft` |
| *one-way liveness* | `OAI.OneWayLiveness.OWL` |
| *true* | `Bool.true` |
