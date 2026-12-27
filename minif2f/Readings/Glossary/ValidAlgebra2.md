# Glossary · Valid set: MATH dataset, algebra (2 of 2), 35 problems

Definitions of the labels in [the ValidAlgebra2 readings](../ValidAlgebra2.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *real nth root*

Let n ∈ ℕ. Let r ∈ ℝ.

By definition, *real nth root*(n, r) = (r<sup>(n : ℝ)⁻¹</sup> if n is *even*, and *numeric value*((*sign*)(r))<sup>n</sup> · |r|<sup>(n : ℝ)⁻¹</sup> otherwise).

[Lean definition](../../MiniF2F/Support.lean#L12) · `Real.nthRoot`

## Labels

| Label | Lean constant |
|---|---|
| *even* | `Even` |
| *numeric value* | `SignType.cast` |
| *real nth root* | `Real.nthRoot` |
| *sign* | `SignType.sign` |
