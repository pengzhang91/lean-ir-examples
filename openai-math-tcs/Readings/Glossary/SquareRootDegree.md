# Glossary · Boolean functions violate the square-root degree bound by arbitrary factors (result 192)

Definitions of the labels in [the SquareRootDegree readings](../SquareRootDegree.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let ι be a finite type. Let f be a function from *sign cube*(ι) to ℝ.

## *absolute coefficient ratios*

By definition, *absolute coefficient ratios* = {r ∈ ℝ : there is n ∈ ℕ such that 0 < n and there is a function f from *sign cube*({0, …, n − 1}) to ℝ such that f is *Boolean* and 0 < *multilinear degree*(f) and r = *absolute linear Fourier sum*(f) / √*multilinear degree*(f)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L50) · `OAI.SquareRootDegree.AbsoluteRatios`

## *arbitrary-factor signed violation of the square-root degree bound*

By definition, *arbitrary-factor signed violation of the square-root degree bound* holds if and only if the following holds.

Let C ∈ ℝ.

Suppose that 0 < C.

Then there is n ∈ ℕ with the following properties:
- 0 < n.
- There is a function f from *sign cube*({0, …, n − 1}) to ℝ such that f is *Boolean* and f is *nonconstant* and C · √*multilinear degree*(f) < *linear Fourier sum*(f).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L46) · `OAI.SquareRootDegree.SignedViolations`

## *sign cube*

Let ι be a type.

By definition, elements of *sign cube*(ι) are functions from ι to Bool.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L16) · `OAI.SquareRootDegree.Cube`

## *Boolean*

Let α be a type. Let f be a function from α to ℝ.

By definition, f is *Boolean* if and only if the following holds.

Let x be an element of α.

Then f(x) = −1 or f(x) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L34) · `OAI.SquareRootDegree.IsBoolean`

## *nonconstant*

Let α be a type. Let f be a function from α to ℝ.

By definition, f is *nonconstant* if and only if the following holds.

There are elements x and y of α with the following property. f(x) ≠ f(y).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L37) · `OAI.SquareRootDegree.Nonconstant`

## *absolute linear Fourier sum*

*Setting A.*

By definition, *absolute linear Fourier sum*(f) = (the sum of |*Fourier coefficient*(f, {i})| over all elements i of ι).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L43) · `OAI.SquareRootDegree.absoluteSingletonSum`

## *multilinear degree*

*Setting A.*

By definition, *multilinear degree*(f) = (the maximum of #x over all x ∈ {s ∈ *full set* : *Fourier coefficient*(f, s) ≠ 0}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L30) · `OAI.SquareRootDegree.fourierDegree`

## *linear Fourier sum*

*Setting A.*

By definition, *linear Fourier sum*(f) = (the sum of *Fourier coefficient*(f, {i}) over all elements i of ι).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L40) · `OAI.SquareRootDegree.singletonSum`

## *Fourier coefficient*

*Setting A.* Let s be a finite set of elements of ι.

By definition, *Fourier coefficient*(f, s) = *average*((x ↦ f(x) · *character*(s, x))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L26) · `OAI.SquareRootDegree.fourierCoeff`

## *average*

Let α be a finite type. Let f be a function from α to ℝ.

By definition, *average*(f) = ((the number of elements of α : ℝ)⁻¹) · (the sum of f(x) over all elements x of α).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L20) · `OAI.SquareRootDegree.average`

## *character*

Let ι be a type. Let s be a finite set of elements of ι. Let x be an element of *sign cube*(ι).

By definition, *character*(s, x) = (the product of *sign*(x(i)) over all i ∈ s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L23) · `OAI.SquareRootDegree.character`

## *sign*

Let b be a Boolean.

By definition, *sign*(b) = (−1 if b = *true*, and 1 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SquareRootDegree.lean#L18) · `OAI.SquareRootDegree.sign`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean* | `OAI.SquareRootDegree.IsBoolean` |
| *Fourier coefficient* | `OAI.SquareRootDegree.fourierCoeff` |
| *absolute coefficient ratios* | `OAI.SquareRootDegree.AbsoluteRatios` |
| *absolute linear Fourier sum* | `OAI.SquareRootDegree.absoluteSingletonSum` |
| *arbitrary-factor signed violation of the square-root degree bound* | `OAI.SquareRootDegree.SignedViolations` |
| *average* | `OAI.SquareRootDegree.average` |
| *character* | `OAI.SquareRootDegree.character` |
| *full set* | `Finset.univ` |
| *linear Fourier sum* | `OAI.SquareRootDegree.singletonSum` |
| *multilinear degree* | `OAI.SquareRootDegree.fourierDegree` |
| *nonconstant* | `OAI.SquareRootDegree.Nonconstant` |
| *sign* | `OAI.SquareRootDegree.sign` |
| *sign cube* | `OAI.SquareRootDegree.Cube` |
| *true* | `Bool.true` |
