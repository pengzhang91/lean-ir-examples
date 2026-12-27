# Glossary · Bounded-degree coboundary expanders (result 177)

Definitions of the labels in [the CoboundaryExpanders readings](../CoboundaryExpanders.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let X be a *simplicial complex*. Let i ∈ ℕ.

### Setting B

Let X be a *simplicial complex*. Let s and i be natural numbers.

## *existence of bounded-degree coboundary expanders*

By definition, *existence of bounded-degree coboundary expanders* holds if and only if the following holds.

Let d ≥ 3.

There are D ∈ ℕ and ε ∈ ℝ with the following properties:
- 0 < ε.
- There is a sequence X of *simplicial complexes* with the following properties:
  - Let m ∈ ℕ. Then X(m) is *pure* of dimension d and X(m) is *connected*.
  - #*faces of dimension*(X(m), 0) → ∞ as m → ∞ in ℕ.
  - Let m ∈ ℕ. Let v ∈ {0, …, *vertex count*(X(m)) − 1}. Then *top-dimensional degree*(X(m), d, v) ≤ D.
  - Let m and i be natural numbers. Suppose that i < d. Let f be an element of *cochain*(X(m), i). Then ε · *weighted distance*(X(m), d, i, f, *coboundaries*(X(m), i)) ≤ *weighted norm*(X(m), d, i + 1, *coboundary map*(X(m), i, f)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L79) · `OAI.CoboundaryExpanders.MainStatement`

## *simplicial complex*

Let vertexCount ∈ ℕ. Let faces be a finite set of finite sets of elements of {0, …, vertexCount − 1}.

Suppose that *empty set* ∈ faces. Suppose that for all finite sets σ and τ of elements of {0, …, vertexCount − 1}, if σ ∈ faces, then if τ ≤ σ, then τ ∈ faces. Suppose that {v} ∈ faces for every v ∈ {0, …, vertexCount − 1}.

Together, these make the *simplicial complex* whose *vertex count* is vertexCount and whose *faces* are faces.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L18) · `OAI.CoboundaryExpanders.Complex`

## *cochain*

*Setting A.*

By definition, elements of *cochain*(X, i) are functions from *face of dimension*(X, i) to *integers modulo*(2).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L48) · `OAI.CoboundaryExpanders.Complex.Cochain`

## *connected*

Let X be a *simplicial complex*.

By definition, X is *connected* if and only if the following holds.

All of the following hold:
- (the type {0, …, *vertex count*(X) − 1}) is *Nonempty*.
- For all elements of {0, …, *vertex count*(X) − 1} v and w, v is related to w by the *reflexive transitive closure* of (a ↦ the property b ↦ a ≠ b and {a, b} ∈ *faces*(X)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L42) · `OAI.CoboundaryExpanders.Complex.Connected`

## *pure*

Let X be a *simplicial complex*. Let s ∈ ℕ.

By definition, X is *pure* of dimension s if and only if the following holds.

All of the following hold:
- *faces of dimension*(X, s) is *nonempty*.
- Let σ ∈ *faces*(X). Then there is τ ∈ *faces of dimension*(X, s) such that σ ≤ τ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L37) · `OAI.CoboundaryExpanders.Complex.Pure`

## *coboundaries*

Let X be a *simplicial complex*.

All of the following hold:
- *coboundaries*(X, 0) = (the set of elements f of *cochain*(X, 0) such that there is an element c of *integers modulo*(2) such that f = (the constant function c)).
- *coboundaries*(X, i + 1) = *range*(*coboundary map*(X, i)) for every i ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L63) · `OAI.CoboundaryExpanders.Complex.coboundaries`

## *coboundary map*

*Setting A.* Let f be an element of *cochain*(X, i). Let τ be an element of *face of dimension*(X, i + 1).

By definition, *coboundary map*(X, i, f, τ) = (the sum of (f(σ) if *underlying element*(σ) ≤ *underlying element*(τ), and 0 otherwise) over all elements σ of *face of dimension*(X, i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L59) · `OAI.CoboundaryExpanders.Complex.coboundary`

## *weighted distance*

*Setting B.* Let f be an element of *cochain*(X, i). Let A be a set of elements of *cochain*(X, i).

By definition, *weighted distance*(X, s, i, f, A) = the *infimum* of (the image of A under (a ↦ *weighted norm*(X, s, i, f − a))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L68) · `OAI.CoboundaryExpanders.Complex.distance`

## *faces of dimension*

*Setting A.*

By definition, *faces of dimension*(X, i) = {σ ∈ *faces*(X) : #σ = i + 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L28) · `OAI.CoboundaryExpanders.Complex.facesOf`

## *weighted norm*

*Setting B.* Let f be an element of *cochain*(X, i).

By definition, *weighted norm*(X, s, i, f) = (the sum of (*face weight*(X, s, i, σ) if f(σ) ≠ 0, and 0 otherwise) over all elements σ of *face of dimension*(X, i)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L55) · `OAI.CoboundaryExpanders.Complex.norm`

## *top-dimensional degree*

Let X be a *simplicial complex*. Let s ∈ ℕ. Let v ∈ {0, …, *vertex count*(X) − 1}.

By definition, *top-dimensional degree*(X, s, v) = #{τ ∈ *faces of dimension*(X, s) : v ∈ τ}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L73) · `OAI.CoboundaryExpanders.Complex.topDegree`

## *vertex count*

*vertex count* is a field of *simplicial complex*: the entry of *simplicial complex* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L20) · `OAI.CoboundaryExpanders.Complex.vertexCount` · field of `OAI.CoboundaryExpanders.Complex`

## *face of dimension*

*Setting A.*

By definition, elements of *face of dimension*(X, i) are members of *faces of dimension*(X, i).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L32) · `OAI.CoboundaryExpanders.Complex.Face`

## *faces*

*faces* is a field of *simplicial complex*: the entry of *simplicial complex* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L21) · `OAI.CoboundaryExpanders.Complex.faces` · field of `OAI.CoboundaryExpanders.Complex`

## *simplicial complex with*

*simplicial complex with* is the constructor of *simplicial complex*: the entry of *simplicial complex* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L19) · `OAI.CoboundaryExpanders.Complex.mk` · constructor of `OAI.CoboundaryExpanders.Complex`

## *face weight*

*Setting B.* Let σ be an element of *face of dimension*(X, i).

By definition, in ℝ, *face weight*(X, s, i, σ) = #{τ ∈ *faces of dimension*(X, s) : *underlying element*(σ) ≤ τ} / ((s + 1 choose i + 1) · #*faces of dimension*(X, s)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/CoboundaryExpanders.lean#L50) · `OAI.CoboundaryExpanders.Complex.weight`

## Labels

| Label | Lean constant |
|---|---|
| *Nonempty* | `Nonempty` |
| *coboundaries* | `OAI.CoboundaryExpanders.Complex.coboundaries` |
| *coboundary map* | `OAI.CoboundaryExpanders.Complex.coboundary` |
| *cochain* | `OAI.CoboundaryExpanders.Complex.Cochain` |
| *connected* | `OAI.CoboundaryExpanders.Complex.Connected` |
| *empty set* | `EmptyCollection.emptyCollection` |
| *existence of bounded-degree coboundary expanders* | `OAI.CoboundaryExpanders.MainStatement` |
| *face of dimension* | `OAI.CoboundaryExpanders.Complex.Face` |
| *face weight* | `OAI.CoboundaryExpanders.Complex.weight` |
| *faces* | `OAI.CoboundaryExpanders.Complex.faces` |
| *faces of dimension* | `OAI.CoboundaryExpanders.Complex.facesOf` |
| *infimum* | `InfSet.sInf` |
| *integers modulo* | `ZMod` |
| *nonempty* | `Finset.Nonempty` |
| *pure* | `OAI.CoboundaryExpanders.Complex.Pure` |
| *range* | `Set.range` |
| *reflexive transitive closure* | `Relation.ReflTransGen` |
| *simplicial complex* | `OAI.CoboundaryExpanders.Complex` |
| *simplicial complex with* | `OAI.CoboundaryExpanders.Complex.mk` |
| *top-dimensional degree* | `OAI.CoboundaryExpanders.Complex.topDegree` |
| *underlying element* | `Subtype.val` |
| *vertex count* | `OAI.CoboundaryExpanders.Complex.vertexCount` |
| *weighted distance* | `OAI.CoboundaryExpanders.Complex.distance` |
| *weighted norm* | `OAI.CoboundaryExpanders.Complex.norm` |
