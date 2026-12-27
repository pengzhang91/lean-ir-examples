# Glossary · A cubic permanent–determinant lower bound (result 108)

Definitions of the labels in [the PermanentCubic readings](../PermanentCubic.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let σ be a finite type. Let n ∈ ℕ. Let p be an element of *complex polynomial ring*(σ).

## *border determinantal representation*

*Setting A.*

By definition, p has a *border determinantal representation* of size n if and only if the following holds.

All of the following hold:
- 0 < n.
- There are a sequence A₀ of elements of *matrix*({0, …, n − 1}, {0, …, n − 1}, ℂ) and a sequence A of functions from σ to *matrix*({0, …, n − 1}, {0, …, n − 1}, ℂ), depending only on σ, n and p, with the following property. Let d be an element of *finitely supported function*(σ, ℕ). Then *coefficient*(*determinant of affine matrix*(n, A₀(j), A(j)))(d) → *coefficient*(p)(d) as j → ∞ in ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PermanentCubic.lean#L22) · `OAI.PermanentBorder.HasBorderDeterminant`

## *exact determinantal representation*

*Setting A.*

By definition, p has an *exact determinantal representation* of size n if and only if the following holds.

All of the following hold:
- 0 < n.
- There are an element A₀ of *matrix*({0, …, n − 1}, {0, …, n − 1}, ℂ) and a function A from σ to *matrix*({0, …, n − 1}, {0, …, n − 1}, ℂ) with the following property. *determinant of affine matrix*(n, A₀, A) = p.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PermanentCubic.lean#L29) · `OAI.PermanentBorder.HasExactDeterminant`

## *permanent polynomial*

Let m ∈ ℕ.

By definition, *permanent polynomial*(m) = (the sum of (the product of *polynomial variable*((i, τ(i))) over all i ∈ {0, …, m − 1}) over all elements τ of *permutation group*({0, …, m − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PermanentCubic.lean#L13) · `OAI.PermanentBorder.permanentPolynomial`

## *complex polynomial ring*

Let σ be a type.

By definition, elements of *complex polynomial ring*(σ) are elements of *multivariate polynomial ring*(σ, ℂ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PermanentCubic.lean#L11) · `OAI.PermanentBorder.Poly`

## *determinant of affine matrix*

Let σ be a finite type. Let n ∈ ℕ. Let A₀ be an element of *matrix*({0, …, n − 1}, {0, …, n − 1}, ℂ). Let A be a function from σ to *matrix*({0, …, n − 1}, {0, …, n − 1}, ℂ).

By definition, *determinant of affine matrix*(n, A₀, A) = *determinant*((i ↦ (j ↦ (*constant polynomial*)(A₀(i, j)) + (the sum of ((*constant polynomial*)(A(v, i, j)) · *polynomial variable*(v)) over all elements v of σ)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PermanentCubic.lean#L16) · `OAI.PermanentBorder.affineMatrixPolynomial`

## Labels

| Label | Lean constant |
|---|---|
| *border determinantal representation* | `OAI.PermanentBorder.HasBorderDeterminant` |
| *coefficient* | `AddMonoidAlgebra.coeff` |
| *complex polynomial ring* | `OAI.PermanentBorder.Poly` |
| *constant polynomial* | `MvPolynomial.C` |
| *determinant* | `Matrix.det` |
| *determinant of affine matrix* | `OAI.PermanentBorder.affineMatrixPolynomial` |
| *exact determinantal representation* | `OAI.PermanentBorder.HasExactDeterminant` |
| *finitely supported function* | `Finsupp` |
| *matrix* | `Matrix` |
| *multivariate polynomial ring* | `MvPolynomial` |
| *permanent polynomial* | `OAI.PermanentBorder.permanentPolynomial` |
| *permutation group* | `Equiv.Perm` |
| *polynomial variable* | `MvPolynomial.X` |
