# Glossary · The sharp exponential scale of edit-distance distortion (result 099)

Definitions of the labels in [the BinaryEditLower readings](../BinaryEditLower.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *edit-distance ℓ₁ distortion*

Let n ∈ ℕ. Let W be a finite set of elements of *fixed-length word*(the type Bool, n).

By definition, the *edit-distance ℓ₁ distortion* of W = *least ℓ₁ distortion*(the type W, (x ∈ W ↦ (y ∈ W ↦ (*edit distance*(((x : *fixed-length word*(the type Bool, n)) : (List Bool)), ((y : *fixed-length word*(the type Bool, n)) : (List Bool))) : ℝ)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L38) · `OAI.TreeEdit.BinaryLower.binarySetDistortion`

## *exponential scale*

Let c ∈ ℝ. Let d ∈ ℕ.

By definition, *exponential scale*(c, d) = *exp*(c · √(*natural logarithm*(d) · *natural logarithm*(*natural logarithm*(d)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L42) · `OAI.TreeEdit.BinaryLower.growth`

## *fixed-length word*

Let α be a type. Let n ∈ ℕ.

By definition, elements of *fixed-length word*(α, n) are members of (the set of words x over α such that x has length n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L25) · `OAI.TreeEdit.Word`

## *least ℓ₁ distortion*

Let X be a type. Let ρ be a function from X and X to ℝ.

By definition, *least ℓ₁ distortion*(X, ρ) = the *infimum* of {D ∈ ℝ : there is a function f from X to *ℓ₁* such that f is injective and D = *distortion*(ρ, f)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L34) · `OAI.TreeEdit.BinaryLower.c1`

## *edit distance*

Let α be a type. Let x and y be words over α.

By definition, *edit distance*(x, y) = the *infimum* of {n ∈ ℕ : y is obtained from x by an *edit script* of length n}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L21) · `OAI.TreeEdit.ed`

## *distortion*

Let X be a type. Let ρ be a function from X and X to ℝ. Let f be a function from X to *ℓ₁*.

By definition, *distortion*(ρ, f) = *supremum*({r ∈ ℝ : there are elements x and y of X such that x ≠ y and r = ‖f(x) − f(y)‖ / ρ(x, y)}) · *supremum*({r ∈ ℝ : there are elements x and y of X such that x ≠ y and r = ρ(x, y) / ‖f(x) − f(y)‖}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L29) · `OAI.TreeEdit.BinaryLower.distortion`

## *edit script*

Let α be a type.

All of the following hold:
- x is obtained from x by an *edit script* of length 0 for every word x over α.
- Let x, y and z be words over α. Let n ∈ ℕ. Suppose that y is obtained from x by a *single edit*. Suppose that z is obtained from y by an *edit script* of length n. Then z is obtained from x by an *edit script* of length n + 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L15) · `OAI.TreeEdit.EditScript`

## *ℓ₁*

By definition, *ℓ₁* = *ℓp space*((the constant function (the type ℝ)), 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L24) · `OAI.TreeEdit.RealL1`

## *single edit*

Let α be a type. Let p and q be words over α. Let a be an element of α.

All of the following hold:
- `insert`: p ++ *list with head*(a, q) is obtained from p ++ q by a *single edit*.
- `delete`: p ++ q is obtained from p ++ *list with head*(a, q) by a *single edit*.
- `substitute`: p ++ *list with head*(b, q) is obtained from p ++ *list with head*(a, q) by a *single edit* for every element b of α.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/BinaryEditLower.lean#L9) · `OAI.TreeEdit.EditStep`

## Labels

| Label | Lean constant |
|---|---|
| *distortion* | `OAI.TreeEdit.BinaryLower.distortion` |
| *edit distance* | `OAI.TreeEdit.ed` |
| *edit script* | `OAI.TreeEdit.EditScript` |
| *edit-distance ℓ₁ distortion* | `OAI.TreeEdit.BinaryLower.binarySetDistortion` |
| *exp* | `Real.exp` |
| *exponential scale* | `OAI.TreeEdit.BinaryLower.growth` |
| *fixed-length word* | `OAI.TreeEdit.Word` |
| *infimum* | `InfSet.sInf` |
| *least ℓ₁ distortion* | `OAI.TreeEdit.BinaryLower.c1` |
| *list with head* | `List.cons` |
| *natural logarithm* | `Real.log` |
| *single edit* | `OAI.TreeEdit.EditStep` |
| *supremum* | `SupSet.sSup` |
| *ℓp space* | `lp` |
| *ℓ₁* | `OAI.TreeEdit.RealL1` |
