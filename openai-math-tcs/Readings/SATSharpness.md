# Limiting random SAT thresholds, sharp variance and computability (result 235)

Declarations: ComparatorChallenges/SATSharpness.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `sharpness`

Let k ≥ 3.

All of the following hold:
- Let γ, D and A be real numbers. Suppose that γ < (↑k : ℝ) / (↑(k − 1)₊ : ℝ). Suppose that 0 < D. Suppose that 0 < A. Let N ∈ ℕ. There is u ∈ ℕ with the following properties:
  - N ≤ u.
  - k ≤ u.
  - There is a finite set S of elements of *assignment*(u) such that S is *nonempty* and A · (↑u : ℝ)<sup>−(↑(k − 1)₊ : ℝ)</sup> ≤ *kill probability*(u, (k − 1)₊, S, 1) and D · *kill probability*(u, (k − 1)₊, S, 1)<sup>−γ</sup> < *lifetime*(u, k, S).
- There are a sequence u of natural numbers and a function S assigning to each g ∈ ℕ a finite set of elements of *assignment*(u(g)) with the following properties:
  - For every g ≥ 2, k ≤ u(g) and S(g) is *nonempty*.
  - (g ↦ *kill probability*(u(g), (k − 1)₊, S(g), 1) − *kill probability*(u(g), k, S(g), g)) is *asymptotically equivalent* to (g ∈ ℕ ↦ ((2<sup>k</sup>)⁻¹) · (↑g : ℝ)<sup>−(↑(k − 1)₊ : ℝ)</sup>) along *filter at infinity*.
- There is no sequence e of real numbers such that e is *little-o of* (g ∈ ℕ ↦ (↑g : ℝ)<sup>−(↑(k − 1)₊ : ℝ)</sup>) along the *filter at infinity* and for every u ≥ k, for every finite set S of elements of *assignment*(u), if S is *nonempty*, then for every g ≥ 2, *kill probability*(u, (k − 1)₊, S, 1) − e(g) ≤ *kill probability*(u, k, S, g).

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SATSharpness.lean#L58) · `OAI.RandomKSAT.sharpness`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is *asymptotically equivalent* to Z along X” stands for *asymptotically equivalent*(X, Y, Z). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *assignment* | `OAI.RandomKSAT.Assignment` |
| *asymptotically equivalent* | `Asymptotics.IsEquivalent` |
| *filter at infinity* | `Filter.atTop` |
| *kill probability* | `OAI.RandomKSAT.blockKill` |
| *lifetime* | `OAI.RandomKSAT.lifetime` |
| *little-o of* | `Asymptotics.IsLittleO` |
| *nonempty* | `Finset.Nonempty` |
