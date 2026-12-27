# Bin packing and unbounded configuration-LP gaps (result 118)

Declarations: ComparatorChallenges/BinPackingGap.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `main_results`

All of the following hold:
- Let c ∈ ℕ. There are a *bin packing instance* I and B ∈ ℕ with the following properties:
  - *number of items*(I) = 5 · B.
  - Let i ∈ {0, …, *number of items*(I) − 1}. Then 1 / 6 < *item size*(I, i) and *item size*(I, i) < 1.
  - B + c < *optimum number of bins*(I).
  - *individual-copy configuration LP value*(I) = B.
  - *size-type configuration LP value*(I) = B.
- c is *an NP-hard packing gap* for every c ∈ ℕ.
- The following are equivalent:
  - There is c ∈ ℕ such that *absolute additive approximation algorithm*(c) is *nonempty*.
  - *P equals NP* holds.
- Suppose that *P equals NP* holds. Then there is an element algorithm of *absolute additive approximation algorithm*(0) with the following properties:
  - Let items be a *list of size fractions*. Suppose that items is *well-formed*. Then there is a *candidate packing* packing such that *run*(algorithm, *instance encoding*(items)) = *some*(packing) and packing is a *feasible packing* of items and *number of bins*(packing) = *optimum number of bins*(*instance of*(items)).
  - *run*(algorithm, *instance encoding*([])) = *some*((the *candidate packing* whose *number of bins* is 0 and whose *bin list* is [])).
  - Let w be a list of Booleans. Suppose that *instance decoder*(w) = *none*. Then *run*(algorithm, w) = *none*.
  - Let items be a *list of size fractions*. Suppose that items is not *well-formed*. Then *run*(algorithm, *instance encoding*(items)) = *none*.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinPackingGap.lean#L356) · `OAI.BinPackingGap.main_results`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is a *feasible packing* of X” stands for *feasible packing*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *P equals NP* | `OAI.BinPackingGap.PEqualsNP` |
| *absolute additive approximation algorithm* | `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm` |
| *an NP-hard packing gap* | `OAI.BinPackingGap.PackingGapNPHard` |
| *bin list* | `OAI.BinPackingGap.RawPacking.assignments` |
| *bin packing instance* | `OAI.BinPackingGap.Instance` |
| *candidate packing* | `OAI.BinPackingGap.RawPacking` |
| *feasible packing* | `OAI.BinPackingGap.RawPacking.Feasible` |
| *individual-copy configuration LP value* | `OAI.BinPackingGap.individualLP` |
| *instance decoder* | `OAI.BinPackingGap.BinaryEncoding.decodeRawInstance` |
| *instance encoding* | `OAI.BinPackingGap.BinaryEncoding.rawInstanceBits` |
| *instance of* | `OAI.BinPackingGap.RawInstance.toInstance` |
| *item size* | `OAI.BinPackingGap.Instance.size` |
| *list of size fractions* | `OAI.BinPackingGap.RawInstance` |
| *none* | `Option.none` |
| *nonempty* | `Nonempty` |
| *number of bins* | `OAI.BinPackingGap.RawPacking.bins` |
| *number of items* | `OAI.BinPackingGap.Instance.n` |
| *optimum number of bins* | `OAI.BinPackingGap.opt` |
| *run* | `OAI.BinPackingGap.AbsoluteAdditiveAlgorithm.run` |
| *size-type configuration LP value* | `OAI.BinPackingGap.typeLP` |
| *some* | `Option.some` |
| *well-formed* | `OAI.BinPackingGap.RawInstance.Valid` |
