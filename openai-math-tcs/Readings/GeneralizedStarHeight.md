# Generalized star height at most three (result 134)

Declarations: ComparatorChallenges/GeneralizedStarHeight.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main`

Let Alphabet be a type that is *finite*. Let L be an element of *language*(Alphabet).

Suppose that L *is regular*.

Then L *has generalized star height at most* 3.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/GeneralizedStarHeight.lean#L42) · `OAI.GeneralizedStarHeight.main`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X *has generalized star height at most* Y” stands for *has generalized star height at most*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *finite* | `Finite` |
| *has generalized star height at most* | `OAI.GeneralizedStarHeight.HasHeightAtMost` |
| *is regular* | `Language.IsRegular` |
| *language* | `Language` |
