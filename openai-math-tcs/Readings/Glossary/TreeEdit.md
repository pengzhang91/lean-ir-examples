# Glossary · The sharp exponential scale of edit-distance distortion (result 099)

Definitions of the labels in [the TreeEdit readings](../TreeEdit.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *least edit-distance ℓ₁ distortion*

Let W be a finite set of lists of Booleans.

By definition, the *least edit-distance ℓ₁ distortion* of W = the *infimum* of {D ∈ ℝ : there is a function f from W to *ℓ₁* such that f is injective and *distortion*(W, f) = D}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TreeEdit.lean#L35) · `OAI.TreeEdit.c1`

## *ℓ₁*

By definition, *ℓ₁* = *ℓp space*((the constant function (the type ℝ)), 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TreeEdit.lean#L25) · `OAI.TreeEdit.RealL1`

## *distortion*

Let W be a finite set of lists of Booleans. Let f be a function from W to *ℓ₁*.

By definition, *distortion*(W, f) = *supremum*({r ∈ ℝ : there are a member x of W and a member y of W such that x ≠ y and r = *distance*(f(x), f(y)) / (*edit distance*((x : (List Bool)), (y : (List Bool))) : ℝ)}) · *supremum*({r ∈ ℝ : there are a member x of W and a member y of W such that x ≠ y and r = (*edit distance*((x : (List Bool)), (y : (List Bool))) : ℝ) / *distance*(f(x), f(y))}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TreeEdit.lean#L28) · `OAI.TreeEdit.distortion`

## *edit distance*

Let α be a type. Let x and y be words over α.

By definition, *edit distance*(x, y) = the *infimum* of {n ∈ ℕ : y is obtained from x by an *edit script* of length n}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TreeEdit.lean#L21) · `OAI.TreeEdit.ed`

## *edit script*

Let α be a type.

All of the following hold:
- x is obtained from x by an *edit script* of length 0 for every word x over α.
- Let x, y and z be words over α. Let n ∈ ℕ. Suppose that y is obtained from x by a *single edit*. Suppose that z is obtained from y by an *edit script* of length n. Then z is obtained from x by an *edit script* of length n + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TreeEdit.lean#L15) · `OAI.TreeEdit.EditScript`

## *single edit*

Let α be a type. Let p and q be words over α. Let a be an element of α.

All of the following hold:
- `insert`: p ++ *list with head*(a, q) is obtained from p ++ q by a *single edit*.
- `delete`: p ++ q is obtained from p ++ *list with head*(a, q) by a *single edit*.
- `substitute`: p ++ *list with head*(b, q) is obtained from p ++ *list with head*(a, q) by a *single edit* for every element b of α.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TreeEdit.lean#L9) · `OAI.TreeEdit.EditStep`

## Labels

| Label | Lean constant |
|---|---|
| *distance* | `Dist.dist` |
| *distortion* | `OAI.TreeEdit.distortion` |
| *edit distance* | `OAI.TreeEdit.ed` |
| *edit script* | `OAI.TreeEdit.EditScript` |
| *infimum* | `InfSet.sInf` |
| *least edit-distance ℓ₁ distortion* | `OAI.TreeEdit.c1` |
| *list with head* | `List.cons` |
| *single edit* | `OAI.TreeEdit.EditStep` |
| *supremum* | `SupSet.sSup` |
| *ℓp space* | `lp` |
| *ℓ₁* | `OAI.TreeEdit.RealL1` |
