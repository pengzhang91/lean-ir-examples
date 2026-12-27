# Euclidean tensor geometry and its applications to complexity and combinatorics (result 379)

Declarations: ComparatorChallenges/Sunflower.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `erdosRadoSunflower`

Let r ≥ 3.

There is Cᵣ ∈ ℕ with the following properties:
- 1 ≤ Cᵣ.
- Let k ∈ ℕ. Let α be a type. Let F be a finite set of finite sets of elements of α. Suppose that #A = k for every A ∈ F. Suppose that Cᵣ<sup>k</sup> < #F. Then there is a finite set G of finite sets of elements of α with the following properties:
  - G ≤ F.
  - #G = r.
  - There is a finite set K of elements of α, depending only on r, Cᵣ, k, α, F and G, with the following property. Let A ∈ G. Let B ∈ G. Suppose that A ≠ B. Then A ∩ B = K.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Sunflower.lean#L13) · `OAI.Combinatorics.Sunflower.erdosRadoSunflower`
