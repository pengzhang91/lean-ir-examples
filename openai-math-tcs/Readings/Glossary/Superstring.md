# Glossary · A factor-two approximation for shortest common superstring (result 128)

Definitions of the labels in [the Superstring readings](../Superstring.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *common superstring*

Let S be a *string list*. Let T be a *string*.

By definition, T is a *common superstring* of S if and only if the following holds.

Let s ∈ S.

Then s is a *contiguous substring* of T.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L20) · `OAI.Superstring.IsCommonSuperstring`

## *polynomial-time computable*

Let f be a function from *string list* to *string*.

By definition, f is *polynomial-time computable* if and only if the following holds.

There is an element M of *polynomial-time Turing computation*(*instance encoding*, *string encoding*, f), depending only on f, with the following property.

Let k be an element of *stack index*(the *underlying machine* of (the *computation data* of M)).

Then *stack alphabet*(the *underlying machine* of (the *computation data* of M), k) is *finite*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L28) · `OAI.Superstring.HasPolynomialImplementation`

## *shortest superstring length*

Let S be a *string list*.

By definition, *shortest superstring length*(S) = the *infimum* of {n ∈ ℕ : there is a *string* T such that T is a *common superstring* of S and T has length n}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L24) · `OAI.Superstring.opt`

## *string*

By definition, *strings* are lists of *symbols*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L8) · `OAI.Superstring.Word`

## *string list*

By definition, *string lists* are lists of *strings*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L9) · `OAI.Superstring.Instance`

## *symbol*

By definition, *symbols* are lists of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L7) · `OAI.Superstring.Symbol`

## *instance encoding*

By definition, *instance encoding* = *list encoding*(*string encoding*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L18) · `OAI.Superstring.encodeInstance`

## *string encoding*

By definition, *string encoding* = *list encoding*(*symbol encoding*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L17) · `OAI.Superstring.encodeWord`

## *list encoding*

Let α be a type. Let enc be a function from α to lists of Booleans.

All of the following hold:
- *list encoding*(enc, []) = [*true*].
- Let a be an element of α. Let as be a word over α. Then *list encoding*(enc, *list with head*(a, as)) = *list with head*(*false*, enc(a) ++ *list encoding*(enc, as)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L11) · `OAI.Superstring.encodeList`

## *symbol encoding*

By definition, *symbol encoding* = *list encoding*((b ↦ [b])).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/Superstring.lean#L16) · `OAI.Superstring.encodeSymbol`

## Labels

| Label | Lean constant |
|---|---|
| *common superstring* | `OAI.Superstring.IsCommonSuperstring` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *contiguous substring* | `List.IsInfix` |
| *false* | `Bool.false` |
| *finite* | `Finite` |
| *infimum* | `InfSet.sInf` |
| *instance encoding* | `OAI.Superstring.encodeInstance` |
| *list encoding* | `OAI.Superstring.encodeList` |
| *list with head* | `List.cons` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *polynomial-time computable* | `OAI.Superstring.HasPolynomialImplementation` |
| *shortest superstring length* | `OAI.Superstring.opt` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *string* | `OAI.Superstring.Word` |
| *string encoding* | `OAI.Superstring.encodeWord` |
| *string list* | `OAI.Superstring.Instance` |
| *symbol* | `OAI.Superstring.Symbol` |
| *symbol encoding* | `OAI.Superstring.encodeSymbol` |
| *true* | `Bool.true` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
