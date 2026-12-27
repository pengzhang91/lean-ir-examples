# Glossary · The sharp exponential scale of edit-distance distortion (result 099)

Definitions of the labels in [the EditDistance readings](../EditDistance.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *binary witness*

Let c ∈ ℝ. Let d ∈ ℕ.

By definition, length cap d has a *binary witness* with constant c if and only if the following holds.

There is n ∈ ℕ with the following properties:
- n ≤ d.
- There is a set S of lists of Booleans with the following properties:
  - S is *finite*.
  - S is *nonempty*.
  - w has length n for every w ∈ S.
  - *exponential scale*(c, d) ≤ the *least ℓ₁ distortion* of (x ∈ S ↦ (y ∈ S ↦ (*edit distance*((x : (List Bool)), (y : (List Bool))) : ℝ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L49) · `OAI.EditDistortion.BinaryWitness`

## *edit distortion*

Let Alpha be a type. Let d ∈ ℕ.

By definition, *edit distortion*(Alpha, d) = the *least ℓ₁ distortion* of (x ∈ *bounded-length word*(Alpha, d) ↦ (y ∈ *bounded-length word*(Alpha, d) ↦ (*edit distance*((x : (List Alpha)), (y : (List Alpha))) : ℝ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L39) · `OAI.EditDistortion.E`

## *exponential scale*

Let c ∈ ℝ. Let d ∈ ℕ.

By definition, *exponential scale*(c, d) = *exp*(c · √(*natural logarithm*(d) · *natural logarithm*(*natural logarithm*(d)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L42) · `OAI.EditDistortion.exponentScale`

## *supremum over alphabets*

Let d ∈ ℕ.

By definition, *supremum over alphabets*(d) = *supremum*({r ∈ ℝ : there is n ∈ ℕ such that 2 ≤ n and r = *edit distortion*({0, …, n − 1}, d)}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L45) · `OAI.EditDistortion.alphabetSup`

## *bounded-length word*

Let Alpha be a type. Let d ∈ ℕ.

By definition, elements of *bounded-length word*(Alpha, d) are members of (the set of words x over Alpha such that *length*(x) ≤ d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L37) · `OAI.EditDistortion.Words`

## *edit distance*

Let Alpha be a type. Let x and y be words over Alpha.

By definition, *edit distance*(x, y) = the *infimum* of {n ∈ ℕ : y is obtained from x by an *edit script* of length n with substitution flag *true*}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L22) · `OAI.EditDistortion.edit`

## *least ℓ₁ distortion*

Let X be a type. Let ρ be a function from X and X to ℝ.

By definition, the *least ℓ₁ distortion* of ρ = the *infimum* of *range*(*distortion*(ρ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L33) · `OAI.EditDistortion.leastDistortion`

## *edit script*

Let substitutions be a Boolean. Let Alpha be a type.

All of the following hold:
- x is obtained from x by an *edit script* of length 0 with substitution flag substitutions for every word x over Alpha.
- Let n ∈ ℕ. Let x, y and z be words over Alpha. Suppose that y is obtained from x by a *single edit* with substitution flag substitutions. Suppose that z is obtained from y by an *edit script* of length n with substitution flag substitutions. Then z is obtained from x by an *edit script* of length n + 1 with substitution flag substitutions.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L16) · `OAI.EditDistortion.Script`

## *distortion*

Let X be a type. Let ρ be a function from X and X to ℝ. Let f be an embedding of X into *ℓ₁*.

By definition, *distortion*(ρ, f) = *supremum*({r ∈ ℝ : there are elements x and y of X such that x ≠ y and r = ‖f(x) − f(y)‖ / ρ(x, y)}) · *supremum*({r ∈ ℝ : there are elements x and y of X such that x ≠ y and r = ρ(x, y) / ‖f(x) − f(y)‖}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L28) · `OAI.EditDistortion.distortion`

## *ℓ₁*

By definition, *ℓ₁* = *ℓp space*((the constant function (the type ℝ)), 1).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L26) · `OAI.EditDistortion.L1`

## *single edit*

Let substitutions be a Boolean. Let Alpha be a type.

All of the following hold:
- `insert`: Let p and q be words over Alpha. Let a be an element of Alpha. Then p ++ *list with head*(a, q) is obtained from p ++ q by a *single edit* with substitution flag substitutions.
- `delete`: Let p and q be words over Alpha. Let a be an element of Alpha. Then p ++ q is obtained from p ++ *list with head*(a, q) by a *single edit* with substitution flag substitutions.
- `substitute`: Suppose that substitutions = *true*. Let p and q be words over Alpha. Let a and b be elements of Alpha. Then p ++ *list with head*(b, q) is obtained from p ++ *list with head*(a, q) by a *single edit* with substitution flag substitutions.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/EditDistance.lean#L9) · `OAI.EditDistortion.Step`

## Labels

| Label | Lean constant |
|---|---|
| *binary witness* | `OAI.EditDistortion.BinaryWitness` |
| *bounded-length word* | `OAI.EditDistortion.Words` |
| *distortion* | `OAI.EditDistortion.distortion` |
| *edit distance* | `OAI.EditDistortion.edit` |
| *edit distortion* | `OAI.EditDistortion.E` |
| *edit script* | `OAI.EditDistortion.Script` |
| *exp* | `Real.exp` |
| *exponential scale* | `OAI.EditDistortion.exponentScale` |
| *finite* | `Set.Finite` |
| *infimum* | `InfSet.sInf` |
| *least ℓ₁ distortion* | `OAI.EditDistortion.leastDistortion` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *natural logarithm* | `Real.log` |
| *nonempty* | `Set.Nonempty` |
| *range* | `Set.range` |
| *single edit* | `OAI.EditDistortion.Step` |
| *supremum* | `SupSet.sSup` |
| *supremum over alphabets* | `OAI.EditDistortion.alphabetSup` |
| *true* | `Bool.true` |
| *ℓp space* | `lp` |
| *ℓ₁* | `OAI.EditDistortion.L1` |
