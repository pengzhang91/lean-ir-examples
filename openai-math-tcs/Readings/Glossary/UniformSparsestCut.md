# Glossary · Uniform sparsest cut: hardness and semidefinite gaps (result 117)

Definitions of the labels in [the UniformSparsestCut readings](../UniformSparsestCut.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n ∈ ℕ. Let C be an element of *capacity matrix*(n).

## *capacity matrix*

Let n ∈ ℕ. Let cap be a function from {0, …, n − 1} and {0, …, n − 1} to ℝ.

Suppose that for all elements of {0, …, n − 1} i and j, 0 ≤ cap(i, j). Suppose that for all elements of {0, …, n − 1} i and j, cap(i, j) = cap(j, i). Suppose that cap(i, i) = 0 for every i ∈ {0, …, n − 1}.

Together, these make the element of *capacity matrix*(n) whose *capacity* is cap.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L11) · `OAI.UniformSparsestCut.Capacity`

## *Goemans-Linial value*

*Setting A.*

By definition, *Goemans-Linial value*(C) = the *infimum* of {r ∈ ℝ : there is a function d from {0, …, n − 1} and {0, …, n − 1} to ℝ such that d is *feasible for the relaxation* and r = *sum over pairs*((i ↦ (j ↦ *capacity*(C, i, j) · d(i, j))))}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L34) · `OAI.UniformSparsestCut.glValue`

## *integral optimum*

*Setting A.*

By definition, *integral optimum*(C) = the *infimum* of {r ∈ ℝ : there is a finite set B of elements of {0, …, n − 1} such that B is *nonempty* and B ≠ *full set* and r = *sparsity*(C, B)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L24) · `OAI.UniformSparsestCut.OPT`

## *capacity*

*capacity* is a field of *capacity matrix*: the entry of *capacity matrix* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L12) · `OAI.UniformSparsestCut.Capacity.cap` · field of `OAI.UniformSparsestCut.Capacity`

## *mk*

*mk* is the constructor of *capacity matrix*: the entry of *capacity matrix* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L11) · `OAI.UniformSparsestCut.Capacity.mk` · constructor of `OAI.UniformSparsestCut.Capacity`

## *feasible for the relaxation*

Let n ∈ ℕ. Let d be a function from {0, …, n − 1} and {0, …, n − 1} to ℝ.

By definition, d is *feasible for the relaxation* if and only if the following holds.

d is *a negative-type metric* and *sum over pairs*(d) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L31) · `OAI.UniformSparsestCut.Feasible`

## *sparsity*

*Setting A.* Let B be a finite set of elements of {0, …, n − 1}.

By definition, *sparsity*(C, B) = (the sum of (the sum of *capacity*(C, i, j) over all j ∈ (the complement of B)) over all i ∈ B) / (#B · (n − #B)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L20) · `OAI.UniformSparsestCut.cutRatio`

## *sum over pairs*

Let n ∈ ℕ. Let f be a function from {0, …, n − 1} and {0, …, n − 1} to ℝ.

By definition, *sum over pairs*(f) = (the sum of (the sum of (f(i, j) if i < j, and 0 otherwise) over all j ∈ {0, …, n − 1}) over all i ∈ {0, …, n − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L17) · `OAI.UniformSparsestCut.pairSum`

## *a negative-type metric*

Let n ∈ ℕ. Let d be a function from {0, …, n − 1} and {0, …, n − 1} to ℝ.

By definition, d is *a negative-type metric* if and only if the following holds.

All of the following hold:
- There is a function x from {0, …, n − 1} to ℝ<sup>n</sup>, depending only on n and d, with the following property. Let i and j be elements of {0, …, n − 1}. Then d(i, j) = ‖x(i) − x(j)‖<sup>2</sup>.
- For all elements of {0, …, n − 1} i, j and k, d(i, k) ≤ d(i, j) + d(j, k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniformSparsestCut.lean#L27) · `OAI.UniformSparsestCut.NegativeType`

## Labels

| Label | Lean constant |
|---|---|
| *Goemans-Linial value* | `OAI.UniformSparsestCut.glValue` |
| *a negative-type metric* | `OAI.UniformSparsestCut.NegativeType` |
| *capacity* | `OAI.UniformSparsestCut.Capacity.cap` |
| *capacity matrix* | `OAI.UniformSparsestCut.Capacity` |
| *feasible for the relaxation* | `OAI.UniformSparsestCut.Feasible` |
| *full set* | `Finset.univ` |
| *infimum* | `InfSet.sInf` |
| *integral optimum* | `OAI.UniformSparsestCut.OPT` |
| *mk* | `OAI.UniformSparsestCut.Capacity.mk` |
| *nonempty* | `Finset.Nonempty` |
| *sparsity* | `OAI.UniformSparsestCut.cutRatio` |
| *sum over pairs* | `OAI.UniformSparsestCut.pairSum` |
