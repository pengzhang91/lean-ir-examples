# Glossary · Euclidean tensor geometry and its applications to complexity and combinatorics (result 379)

Definitions of the labels in [the VPVNP readings](../VPVNP.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let F be a type in universe u_1. Assume that F is a *field*. Let σ be a sequence of types in universe 0. Assume that σ(n) is *finite* for every n ∈ ℕ. Let p be an element of *polynomial sequence*(F, σ).

## *in VNP*

*Setting A.*

By definition, p is *in VNP* if and only if the following holds.

All of the following hold:
- p is *a p-family*.
- There are a sequence W of types in universe 0, a function inst_2 assigning to each n ∈ ℕ an element of *finite*(W(n)) and an element g of *polynomial sequence*(F, (n ↦ the type (σ(n) ⊕ W(n)))) with the following properties:
  - (n ↦ the number of elements of W(n)) is *polynomially bounded*.
  - g is *in VP*.
  - p(n) = (the sum of *evaluation homomorphism*(*constant polynomial*, *combined function*(*polynomial variable*, (i ↦ (*constant polynomial*)((1 if y(i) = *true*, and 0 otherwise)))))(g(n)) over all functions y from W(n) to Bool) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VPVNP.lean#L38) · `OAI.Computability.VPVNP.Valiant.Project.IsVNP`

## *in VP*

*Setting A.*

By definition, p is *in VP* if and only if the following holds.

All of the following hold:
- p is *a p-family*.
- There is a sequence s of natural numbers with the following properties:
  - s is *polynomially bounded*.
  - p(n) is *circuit-computable* with s(n) gates for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VPVNP.lean#L34) · `OAI.Computability.VPVNP.Valiant.Project.IsVP`

## *polynomial sequence*

Let F be a type in universe u_1. Assume that F is a *field*. Let σ be a sequence of types in universe 0.

By definition, elements of *polynomial sequence*(F, σ) are functions assigning to each n ∈ ℕ an element of *multivariate polynomial ring*(σ(n), F).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VPVNP.lean#L24) · `OAI.Computability.VPVNP.Valiant.Project.Family`

## *circuit-computable*

Let F and σ be types in universes u_1 and u_2, respectively. Assume that F is a *field*. Let s ∈ ℕ. Let p be an element of *multivariate polynomial ring*(σ, F).

By definition, p is *circuit-computable* with s gates if and only if the following holds.

There is a function v from {0, …, s − 1} to *multivariate polynomial ring*(σ, F) with the following property.

Let available = (k ↦ the property x ↦ (there is an element j of σ such that *polynomial variable*(j) = x) or (there is an element a of F such that (*constant polynomial*)(a) = x) or there is j ∈ {0, …, s − 1} such that (j : ℕ) < k and v(j) = x).

All of the following hold:
- available(s, p).
- Let i ∈ {0, …, s − 1}. There are elements a and b of *multivariate polynomial ring*(σ, F) with the following properties:
  - available((i : ℕ), a).
  - available((i : ℕ), b).
  - At least one of the following holds:
    - v(i) = a + b.
    - v(i) = a − b or v(i) = a · b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VPVNP.lean#L11) · `OAI.Computability.VPVNP.Valiant.Project.Computes`

## *a p-family*

*Setting A.*

By definition, p is *a p-family* if and only if the following holds.

(n ↦ the number of elements of σ(n)) is *polynomially bounded* and (n ↦ *total degree*(p(n))) is *polynomially bounded*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VPVNP.lean#L29) · `OAI.Computability.VPVNP.Valiant.Project.PFamily`

## *polynomially bounded*

Let f be a sequence of natural numbers.

By definition, f is *polynomially bounded* if and only if the following holds.

There are A, d, N ∈ ℕ, depending only on f, with the following property.

Let n ∈ ℕ.

Suppose that n ≥ N.

Then f(n) ≤ A · n<sup>d</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VPVNP.lean#L21) · `OAI.Computability.VPVNP.Valiant.Project.PolynomiallyBounded`

## Labels

| Label | Lean constant |
|---|---|
| *a p-family* | `OAI.Computability.VPVNP.Valiant.Project.PFamily` |
| *circuit-computable* | `OAI.Computability.VPVNP.Valiant.Project.Computes` |
| *combined function* | `Sum.elim` |
| *constant polynomial* | `MvPolynomial.C` |
| *evaluation homomorphism* | `MvPolynomial.eval₂Hom` |
| *field* | `Field` |
| *finite* | `Fintype` |
| *in VNP* | `OAI.Computability.VPVNP.Valiant.Project.IsVNP` |
| *in VP* | `OAI.Computability.VPVNP.Valiant.Project.IsVP` |
| *multivariate polynomial ring* | `MvPolynomial` |
| *polynomial sequence* | `OAI.Computability.VPVNP.Valiant.Project.Family` |
| *polynomial variable* | `MvPolynomial.X` |
| *polynomially bounded* | `OAI.Computability.VPVNP.Valiant.Project.PolynomiallyBounded` |
| *total degree* | `MvPolynomial.totalDegree` |
| *true* | `Bool.true` |
