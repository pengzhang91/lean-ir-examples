# Glossary · QMA-hardness of continuum Coulomb energy (result 275)

Definitions of the labels in [the ContinuumCoulombHardness readings](../ContinuumCoulombHardness.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let α and β be types in universes u_1 and u_2, respectively. Let a be an element of *self-delimiting code*(α).

### Setting B

Let d be an *integer-charge instance*.

Suppose that d is *a valid integer-charge instance*.

### Setting C

Let nuclei ∈ ℕ.

Suppose that 0 < nuclei.

Let position be a function from {0, …, nuclei − 1} and {0, …, 2} to ℚ.

Suppose that position is injective.

### Setting D

Let d be a *unit-charge instance*.

Suppose that d is *a valid unit-charge instance*.

## *encoder*

*encoder* is a field of *self-delimiting code*: the entry of *self-delimiting code* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L15) · `OAI.ContinuumCoulomb.BinaryEncoding.Codec.encode` · field of `OAI.ContinuumCoulomb.BinaryEncoding.Codec`

## *integer-charge code*

By definition, *integer-charge code* = *transported code*(*pair code*(*list code*(*pair code*(*point code*, *binary natural code*)), *pair code*(*unary natural code*, *pair code*(*rational code*, *rational code*))), *integer-charge tuple bijection*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L468) · `OAI.ContinuumCoulomb.binaryCoulombCodec`

## *QMA-hard*

Let α be a type. Let e be a function from α to *bit string*. Let Q be an element of *promise problem*(α).

By definition, Q is *QMA-hard* under the encoding e if and only if the following holds.

Let P be an element of *promise problem*(*bit string*).

Suppose that P is *in QMA*.

Then *polynomial-time many-one reduction*(*identity*, e, P, Q) is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L336) · `OAI.ContinuumCoulomb.QMAHard`

## *unit-charge code*

By definition, *unit-charge code* = *transported code*(*pair code*(*list code*(*point code*), *pair code*(*unary natural code*, *pair code*(*rational code*, *rational code*))), *unit-charge tuple bijection*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L505) · `OAI.ContinuumCoulomb.unitCoulombCodec`

## *integer-charge instance*

Let nuclei be a list of pairs in *encoded rational point* × ℕ. Let electrons ∈ ℕ. Let lower and upper be *encoded rationals*.

Together, these make the *integer-charge instance* whose *integer-charge nucleus list* is nuclei, whose *integer-charge electron count* is electrons, whose *integer-charge lower threshold* is lower and whose *integer-charge upper threshold* is upper.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L454) · `OAI.ContinuumCoulomb.BinaryCoulomb`

## *a valid integer-charge instance*

Let d be an *integer-charge instance*. Let N = *integer-charge nucleus list*(d).

By definition, d is *a valid integer-charge instance* if and only if the following holds.

All of the following hold:
- 0 < *length*(N).
- 0 < *integer-charge electron count*(d).
- (the first component of *list entry*(N, a)) is *a valid encoded point* for every a ∈ {0, …, *length*(N) − 1}.
- (a ↦ *decoded point*((the first component of *list entry*(N, a)))) is *injective*.
- 0 < (the second component of *list entry*(N, a)) for every a ∈ {0, …, *length*(N) − 1}.
- 0 < *denominator*(*integer-charge lower threshold*(d)).
- 0 < *denominator*(*integer-charge upper threshold*(d)).
- 1 ≤ *rational value*(*integer-charge upper threshold*(d)) − *rational value*(*integer-charge lower threshold*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L472) · `OAI.ContinuumCoulomb.BinaryCoulomb.Valid`

## *integer-charge lower threshold*

*integer-charge lower threshold* is a field of *integer-charge instance*: the entry of *integer-charge instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L457) · `OAI.ContinuumCoulomb.BinaryCoulomb.lower` · field of `OAI.ContinuumCoulomb.BinaryCoulomb`

## *integer-charge decoding*

Let d be an *integer-charge instance*. Let N = *integer-charge nucleus list*(d).

Suppose that d is *a valid integer-charge instance*, and call this assumption h.

By definition, *integer-charge decoding*(d) = *nuclear data constructor*(*length*(N), *integer-charge nuclei proof*(h), (a ↦ *decoded point*((the first component of *list entry*(N, a)))), *integer-charge distinct positions proof*(h), (a ↦ the second component of *list entry*(N, a)), *integer-charge positive charges proof*(h), *integer-charge electron count*(d), *integer-charge electrons proof*(h)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L482) · `OAI.ContinuumCoulomb.BinaryCoulomb.toData`

## *integer-charge upper threshold*

*integer-charge upper threshold* is a field of *integer-charge instance*: the entry of *integer-charge instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L458) · `OAI.ContinuumCoulomb.BinaryCoulomb.upper` · field of `OAI.ContinuumCoulomb.BinaryCoulomb`

## *bit string*

By definition, *bit strings* are lists of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L12) · `OAI.ContinuumCoulomb.BinaryEncoding.BitString`

## *self-delimiting code*

Let α be a type. Let encode be a function from α to *bit string*. Let read be a function from *bit string* to α × *bit string*.

Suppose that for every element x of α, read(encode(x) ++ tail) = (x, tail) for every *bit string* tail.

Together, these make the element of *self-delimiting code*(α) whose *encoder* is encode and whose *parser* is read.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L14) · `OAI.ContinuumCoulomb.BinaryEncoding.Codec`

## *parser*

*parser* is a field of *self-delimiting code*: the entry of *self-delimiting code* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L16) · `OAI.ContinuumCoulomb.BinaryEncoding.Codec.read` · field of `OAI.ContinuumCoulomb.BinaryEncoding.Codec`

## *transported code*

*Setting A.* Let e be a bijection from elements of β to elements of α.

Then *transported code*(a, e) = *self-delimiting code constructor*((x ↦ *encoder*(a, e(x))), (s ↦ ((*inverse*(e)(y), u), where *parser*(a, s) = (y, u))), *transported code round trip*(a, e)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L103) · `OAI.ContinuumCoulomb.BinaryEncoding.equiv`

## *list code*

Let α be a type. Let a be an element of *self-delimiting code*(α).

Then *list code*(a) = *self-delimiting code constructor*((xs ↦ *encoder*(*binary natural code*, *length*(xs)) ++ *concatenated images*(*encoder*(a), xs)), (s ↦ (*repeated parse*(a, n, tail), where *parser*(*binary natural code*, s) = (n, tail))), *list code round trip*(a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L97) · `OAI.ContinuumCoulomb.BinaryEncoding.list`

## *binary natural code*

*binary natural code* = *self-delimiting code constructor*((n ↦ *framed digit encoding*(the *binary digits* of n)), (s ↦ ((*value of binary digits*(digits), tail), where *digit parse*(s) = (digits, tail))), *binary natural code round trip*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L43) · `OAI.ContinuumCoulomb.BinaryEncoding.natural`

## *pair code*

*Setting A.* Let b be an element of *self-delimiting code*(β).

Then *pair code*(a, b) = *self-delimiting code constructor*(((x₁, x₂) ↦ *encoder*(a, x₁) ++ *encoder*(b, x₂)), (s ↦ ((((y, y_1), u_1), where *parser*(b, u) = (y_1, u_1)), where *parser*(a, s) = (y, u))), *pair code round trip*(a, b)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L79) · `OAI.ContinuumCoulomb.BinaryEncoding.pair`

## *unary natural code*

By definition, *unary natural code* = *self-delimiting code constructor*(*unary encoding*, *unary parse*, *unary round trip*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L63) · `OAI.ContinuumCoulomb.BinaryEncoding.unary`

## *rational value*

Let q be an *encoded rational*.

By definition, *rational value*(q) = *numerator*(q) / *denominator*(q).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L344) · `OAI.ContinuumCoulomb.BinaryRational.value`

## *in QMA*

Let P be an element of *promise problem*(*bit string*).

By definition, P is *in QMA* if and only if the following holds.

There is a *quantum verifier* V with the following properties:
- Let x ∈ *yes-instance set*(P). Then there is an element psi of *Euclidean space*(ℂ, *qubit basis*(*witness qubit count*(*circuit generator*(V, x)))) such that ‖psi‖ = 1 and 2 / 3 ≤ *acceptance probability*(*circuit generator*(V, x), *well-formedness proof*(V, x), psi).
- Let x ∈ *no-instance set*(P). Let psi be an element of *Euclidean space*(ℂ, *qubit basis*(*witness qubit count*(*circuit generator*(V, x)))). Suppose that ‖psi‖ = 1. Then *acceptance probability*(*circuit generator*(V, x), *well-formedness proof*(V, x), psi) ≤ 1 / 3.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L320) · `OAI.ContinuumCoulomb.InQMA`

## *polynomial-time many-one reduction*

Let α and β be types. Let ea be a function from α to *bit string*. Let eb be a function from β to *bit string*. Let P be an element of *promise problem*(α). Let Q be an element of *promise problem*(β). Let map be a function from α to β. Let polynomialTime be an element of *polynomial-time Turing computation*(ea, eb, map).

Suppose that map(x) ∈ *yes-instance set*(Q) for every x ∈ *yes-instance set*(P). Suppose that map(x) ∈ *no-instance set*(Q) for every x ∈ *no-instance set*(P).

Together, these make the element of *polynomial-time many-one reduction*(ea, eb, P, Q) whose *reduction map* is map and whose *polynomial-time computation of the map* is polynomialTime.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L329) · `OAI.ContinuumCoulomb.PolynomialManyOne`

## *promise problem*

Let α be a type. Let yes and no be subsets of α.

Suppose that yes and no are *disjoint*.

Together, these make the element of *promise problem*(α) whose *yes-instance set* is yes and whose *no-instance set* is no.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L293) · `OAI.ContinuumCoulomb.PromiseProblem`

## *promise problem constructor*

*promise problem constructor* is the constructor of *promise problem*: the entry of *promise problem* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L293) · `OAI.ContinuumCoulomb.PromiseProblem.mk` · constructor of `OAI.ContinuumCoulomb.PromiseProblem`

## *unit-charge instance*

Let nuclei be a list of *encoded rational points*. Let electrons ∈ ℕ. Let lower and upper be *encoded rationals*.

Together, these make the *unit-charge instance* whose *unit-charge nucleus list* is nuclei, whose *unit-charge electron count* is electrons, whose *unit-charge lower threshold* is lower and whose *unit-charge upper threshold* is upper.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L492) · `OAI.ContinuumCoulomb.UnitCoulomb`

## *a valid unit-charge instance*

Let d be a *unit-charge instance*. Let N = *unit-charge nucleus list*(d).

By definition, d is *a valid unit-charge instance* if and only if the following holds.

All of the following hold:
- 0 < *length*(N).
- 0 < *unit-charge electron count*(d).
- *list entry*(N, a) is *a valid encoded point* for every a ∈ {0, …, *length*(N) − 1}.
- (a ↦ *decoded point*(*list entry*(N, a))) is *injective*.
- 0 < *denominator*(*unit-charge lower threshold*(d)).
- 0 < *denominator*(*unit-charge upper threshold*(d)).
- 1 ≤ *rational value*(*unit-charge upper threshold*(d)) − *rational value*(*unit-charge lower threshold*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L509) · `OAI.ContinuumCoulomb.UnitCoulomb.Valid`

## *unit-charge lower threshold*

*unit-charge lower threshold* is a field of *unit-charge instance*: the entry of *unit-charge instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L495) · `OAI.ContinuumCoulomb.UnitCoulomb.lower` · field of `OAI.ContinuumCoulomb.UnitCoulomb`

## *unit-charge decoding*

Let d be a *unit-charge instance*.

Suppose that d is *a valid unit-charge instance*, and call this assumption h.

By definition, *unit-charge decoding*(d) = *unit-charge nuclear data constructor*(*length*(*unit-charge nucleus list*(d)), *unit-charge nuclei proof*(h), (a ↦ *decoded point*(*list entry*(*unit-charge nucleus list*(d), a))), *unit-charge distinct positions proof*(h), *unit-charge electron count*(d), *unit-charge electrons proof*(h)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L518) · `OAI.ContinuumCoulomb.UnitCoulomb.toData`

## *unit-charge upper threshold*

*unit-charge upper threshold* is a field of *unit-charge instance*: the entry of *unit-charge instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L496) · `OAI.ContinuumCoulomb.UnitCoulomb.upper` · field of `OAI.ContinuumCoulomb.UnitCoulomb`

## *integer-charge tuple bijection*

By definition, *integer-charge tuple bijection* = *bijection*((d ↦ (*integer-charge nucleus list*(d), *integer-charge electron count*(d), *integer-charge lower threshold*(d), *integer-charge upper threshold*(d))), ((d₁, d₂, d₃, d₄) ↦ the *integer-charge instance* whose *integer-charge nucleus list* is d₁, whose *integer-charge electron count* is d₂, whose *integer-charge lower threshold* is d₃ and whose *integer-charge upper threshold* is d₄), *integer-charge left inverse proof*, *integer-charge right inverse proof*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L461) · `OAI.ContinuumCoulomb.binaryCoulombEquiv`

## *point code*

By definition, *point code* = *transported code*(*pair code*(*rational code*, *pair code*(*rational code*, *rational code*)), *point tuple bijection*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L451) · `OAI.ContinuumCoulomb.binaryPositionCodec`

## *rational code*

By definition, *rational code* = *transported code*(*pair code*(*integer code*, *binary natural code*), *rational pair bijection*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L353) · `OAI.ContinuumCoulomb.binaryRationalCodec`

## *ground-state energy*

Let d be a *nuclear data record*.

By definition, *ground-state energy*(d) = the *infimum* of (the set of *extended reals* e such that there is an element state of *fermionic state*(*electron count*(d)) such that *squared norm*(state) = 1 and e = *as an extended real*(*Coulomb energy*(d, state))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L426) · `OAI.ContinuumCoulomb.groundEnergy`

## *unit-charge tuple bijection*

By definition, *unit-charge tuple bijection* = *bijection*((d ↦ (*unit-charge nucleus list*(d), *unit-charge electron count*(d), *unit-charge lower threshold*(d), *unit-charge upper threshold*(d))), ((d₁, d₂, d₃, d₄) ↦ the *unit-charge instance* whose *unit-charge nucleus list* is d₁, whose *unit-charge electron count* is d₂, whose *unit-charge lower threshold* is d₃ and whose *unit-charge upper threshold* is d₄), *unit-charge left inverse proof*, *unit-charge right inverse proof*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L499) · `OAI.ContinuumCoulomb.unitCoulombEquiv`

## *unit-charge ground-state energy*

Let d be a *unit-charge nuclear data record*.

By definition, *unit-charge ground-state energy*(d) = the *infimum* of (the set of *extended reals* e such that there is an element state of *fermionic state*(*unit-charge data electron count*(d)) such that *squared norm*(state) = 1 and e = *as an extended real*(*unit-charge Coulomb energy*(d, state))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L430) · `OAI.ContinuumCoulomb.unitGroundEnergy`

## *integer-charge positive charges proof*

*Setting B.*

Let a ∈ {0, …, *length*(*integer-charge nucleus list*(d)) − 1}.

Then 0 < (the second component of *list entry*(*integer-charge nucleus list*(d), a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L477) · `OAI.ContinuumCoulomb.BinaryCoulomb.Valid.charge_pos` · field of `OAI.ContinuumCoulomb.BinaryCoulomb.Valid`

## *integer-charge distinct positions proof*

*Setting B.*

Then (a ↦ *decoded point*((the first component of *list entry*(*integer-charge nucleus list*(d), a)))) is *injective*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L476) · `OAI.ContinuumCoulomb.BinaryCoulomb.Valid.distinct` · field of `OAI.ContinuumCoulomb.BinaryCoulomb.Valid`

## *integer-charge electrons proof*

*Setting B.*

Then 0 < *integer-charge electron count*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L474) · `OAI.ContinuumCoulomb.BinaryCoulomb.Valid.electrons_pos` · field of `OAI.ContinuumCoulomb.BinaryCoulomb.Valid`

## *integer-charge nuclei proof*

*Setting B.*

Then 0 < *length*(*integer-charge nucleus list*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L473) · `OAI.ContinuumCoulomb.BinaryCoulomb.Valid.nuclei_pos` · field of `OAI.ContinuumCoulomb.BinaryCoulomb.Valid`

## *integer-charge electron count*

*integer-charge electron count* is a field of *integer-charge instance*: the entry of *integer-charge instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L456) · `OAI.ContinuumCoulomb.BinaryCoulomb.electrons` · field of `OAI.ContinuumCoulomb.BinaryCoulomb`

## *integer-charge instance constructor*

*integer-charge instance constructor* is the constructor of *integer-charge instance*: the entry of *integer-charge instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L454) · `OAI.ContinuumCoulomb.BinaryCoulomb.mk` · constructor of `OAI.ContinuumCoulomb.BinaryCoulomb`

## *integer-charge nucleus list*

*integer-charge nucleus list* is a field of *integer-charge instance*: the entry of *integer-charge instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L455) · `OAI.ContinuumCoulomb.BinaryCoulomb.nuclei` · field of `OAI.ContinuumCoulomb.BinaryCoulomb`

## *self-delimiting code constructor*

*self-delimiting code constructor* is the constructor of *self-delimiting code*: the entry of *self-delimiting code* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L14) · `OAI.ContinuumCoulomb.BinaryEncoding.Codec.mk` · constructor of `OAI.ContinuumCoulomb.BinaryEncoding.Codec`

## *value of binary digits*

All of the following hold:
- *value of binary digits*([]) = 0.
- Let b be a Boolean. Let bs be a list of Booleans. Then *value of binary digits*(*list with head*(b, bs)) = *bit appended to*(b, *value of binary digits*(bs)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L34) · `OAI.ContinuumCoulomb.BinaryEncoding.decodeDigits`

## *framed digit encoding*

All of the following hold:
- *framed digit encoding*([]) = [*Boolean false*].
- Let b be a Boolean. Let bs be a list of Booleans. Then *framed digit encoding*(*list with head*(b, bs)) = *list with head*(*Boolean true*, *list with head*(b, *framed digit encoding*(bs))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L19) · `OAI.ContinuumCoulomb.BinaryEncoding.encodeDigits`

## *unary encoding*

All of the following hold:
- *unary encoding*(0) = [*Boolean false*].
- *unary encoding*(n + 1) = *list with head*(*Boolean true*, *unary encoding*(n)) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L48) · `OAI.ContinuumCoulomb.BinaryEncoding.encodeUnary`

## *integer code*

*integer code* = *self-delimiting code constructor*((x ↦ (*list with head*(*Boolean false*, *encoder*(*binary natural code*, n)) if x = *natural as integer*(n), and *list with head*(*Boolean true*, *encoder*(*binary natural code*, n)) if x = *negated successor*(n))), (l ↦ (((*natural as integer*(n), tail), where *parser*(*binary natural code*, s) = (n, tail)) if l = *list with head*(*Boolean false*, s), ((*negated successor*(n), tail), where *parser*(*binary natural code*, s) = (n, tail)) if l = *list with head*(*Boolean true*, s), and (0, []) if l = [])), *integer code round trip*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L68) · `OAI.ContinuumCoulomb.BinaryEncoding.integer`

## *repeated parse*

Let α be a type. Let a be an element of *self-delimiting code*(α). Let l be a *bit string*.

All of the following hold:
- *repeated parse*(a, 0, l) = ([], l).
- *repeated parse*(a, n + 1, l) = (((*list with head*(y, xs), u_1), where *repeated parse*(a, n, u) = (xs, u_1)), where *parser*(a, l) = (y, u)) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L86) · `OAI.ContinuumCoulomb.BinaryEncoding.readCount`

## *digit parse*

All of the following hold:
- Let b be a Boolean. Let bs be a list of Booleans. Then *digit parse*(*list with head*(*Boolean true*, *list with head*(b, bs))) = ((*list with head*(b, digits), tail), where *digit parse*(bs) = (digits, tail)).
- *digit parse*(*list with head*(*Boolean false*, bs)) = ([], bs) for every list bs of Booleans.
- Let l be a *bit string*. Suppose that for every Boolean b, for every list l_1 of Booleans, if l = *list with head*(*Boolean true*, *list with head*(b, l_1)), then *false* holds. Suppose that for every list l_1 of Booleans, if l = *list with head*(*Boolean false*, l_1), then *false* holds. Then *digit parse*(l) = ([], []).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L23) · `OAI.ContinuumCoulomb.BinaryEncoding.readDigits`

## *unary parse*

All of the following hold:
- *unary parse*(*list with head*(*Boolean true*, s)) = ((n + 1, tail), where *unary parse*(s) = (n, tail)) for every list s of Booleans.
- *unary parse*(*list with head*(*Boolean false*, s)) = (0, s) for every list s of Booleans.
- *unary parse*([]) = (0, []).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L52) · `OAI.ContinuumCoulomb.BinaryEncoding.readUnary`

## *unary round trip*

Let n ∈ ℕ. Let tail be a *bit string*.

Then *unary parse*(*unary encoding*(n) ++ tail) = (n, tail).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L57) · `OAI.ContinuumCoulomb.BinaryEncoding.readUnary_encode`

## *encoded rational point*

Let x, y and z be *encoded rationals*.

Together, these make the *encoded rational point* whose *first coordinate* is x, whose *second coordinate* is y and whose *third coordinate* is z.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L434) · `OAI.ContinuumCoulomb.BinaryPosition`

## *a valid encoded point*

Let p be an *encoded rational point*.

By definition, p is *a valid encoded point* if and only if the following holds.

0 < *denominator*(*first coordinate*(p)) and 0 < *denominator*(*second coordinate*(p)) and 0 < *denominator*(*third coordinate*(p)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L442) · `OAI.ContinuumCoulomb.BinaryPosition.Valid`

## *decoded point*

Let p be an *encoded rational point*.

By definition, *decoded point*(p) = *vector starting with*(*rational value*(*first coordinate*(p)), *vector starting with*(*rational value*(*second coordinate*(p)), *vector starting with*(*rational value*(*third coordinate*(p)), *empty vector*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L440) · `OAI.ContinuumCoulomb.BinaryPosition.value`

## *encoded rational*

Let numerator ∈ ℤ. Let denominator ∈ ℕ.

Together, these make the *encoded rational* whose *numerator* is numerator and whose *denominator* is denominator.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L339) · `OAI.ContinuumCoulomb.BinaryRational`

## *denominator*

*denominator* is a field of *encoded rational*: the entry of *encoded rational* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L341) · `OAI.ContinuumCoulomb.BinaryRational.denominator` · field of `OAI.ContinuumCoulomb.BinaryRational`

## *numerator*

*numerator* is a field of *encoded rational*: the entry of *encoded rational* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L340) · `OAI.ContinuumCoulomb.BinaryRational.numerator` · field of `OAI.ContinuumCoulomb.BinaryRational`

## *fermionic state*

Let n ∈ ℕ.

By definition, elements of *fermionic state*(n) are members of (the set of elements state of *H1 wave function*(n) such that state is *antisymmetric*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L415) · `OAI.ContinuumCoulomb.FormState`

## *nuclear data record*

*Setting C.*

Let charge be a function from {0, …, nuclei − 1} to ℕ.

Suppose that 0 < charge(a) for every a ∈ {0, …, nuclei − 1}.

Let electrons ∈ ℕ.

Suppose that 0 < electrons.

Together, these make the *nuclear data record* whose *nucleus count* is nuclei, whose *nuclear position* is position, whose *nuclear charge* is charge and whose *electron count* is electrons.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L359) · `OAI.ContinuumCoulomb.NuclearData`

## *electron count*

*electron count* is a field of *nuclear data record*: the entry of *nuclear data record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L366) · `OAI.ContinuumCoulomb.NuclearData.electrons` · field of `OAI.ContinuumCoulomb.NuclearData`

## *nuclear data constructor*

*nuclear data constructor* is the constructor of *nuclear data record*: the entry of *nuclear data record* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L359) · `OAI.ContinuumCoulomb.NuclearData.mk` · constructor of `OAI.ContinuumCoulomb.NuclearData`

## *reduction map*

*reduction map* is a field of *polynomial-time many-one reduction*: the entry of *polynomial-time many-one reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L331) · `OAI.ContinuumCoulomb.PolynomialManyOne.map` · field of `OAI.ContinuumCoulomb.PolynomialManyOne`

## *reduction constructor*

*reduction constructor* is the constructor of *polynomial-time many-one reduction*: the entry of *polynomial-time many-one reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L329) · `OAI.ContinuumCoulomb.PolynomialManyOne.mk` · constructor of `OAI.ContinuumCoulomb.PolynomialManyOne`

## *polynomial-time computation of the map*

*polynomial-time computation of the map* is a field of *polynomial-time many-one reduction*: the entry of *polynomial-time many-one reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L332) · `OAI.ContinuumCoulomb.PolynomialManyOne.polynomialTime` · field of `OAI.ContinuumCoulomb.PolynomialManyOne`

## *no-instance set*

*no-instance set* is a field of *promise problem*: the entry of *promise problem* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L295) · `OAI.ContinuumCoulomb.PromiseProblem.no` · field of `OAI.ContinuumCoulomb.PromiseProblem`

## *yes-instance set*

*yes-instance set* is a field of *promise problem*: the entry of *promise problem* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L294) · `OAI.ContinuumCoulomb.PromiseProblem.yes` · field of `OAI.ContinuumCoulomb.PromiseProblem`

## *witness qubit count*

*witness qubit count* is a field of *QMA circuit*: the entry of *QMA circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L226) · `OAI.ContinuumCoulomb.QMACircuit.witness` · field of `OAI.ContinuumCoulomb.QMACircuit`

## *quantum verifier*

Let generate be a function from *bit string* to *QMA circuit*. Let uniform be an element of *polynomial-time Turing computation*(*identity*, *encoder*(*QMA circuit code*), generate). Let size be a *polynomial* over ℕ.

Suppose that *last qubit index*(generate(x)) + *length*(*gate list*(generate(x))) ≤ (the value of size at *length*(x)) for every *bit string* x. Suppose that generate(x) is *well-formed* for every *bit string* x.

Together, these make the *quantum verifier* whose *circuit generator* is generate, whose *uniformity witness* is uniform and whose *size polynomial* is size.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L286) · `OAI.ContinuumCoulomb.QuantumVerifier`

## *circuit generator*

*circuit generator* is a field of *quantum verifier*: the entry of *quantum verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L287) · `OAI.ContinuumCoulomb.QuantumVerifier.generate` · field of `OAI.ContinuumCoulomb.QuantumVerifier`

## *well-formedness proof*

Let self be a *quantum verifier*. Let x be a *bit string*.

Then *circuit generator*(self, x) is *well-formed*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L291) · `OAI.ContinuumCoulomb.QuantumVerifier.wellFormed` · field of `OAI.ContinuumCoulomb.QuantumVerifier`

## *qubit basis*

Let n ∈ ℕ.

By definition, elements of *qubit basis*(n) are functions from {0, …, n − 1} to {0, …, 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L187) · `OAI.ContinuumCoulomb.SourceSpinBasis`

## *unit-charge distinct positions proof*

*Setting D.*

Then (a ↦ *decoded point*(*list entry*(*unit-charge nucleus list*(d), a))) is *injective*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L513) · `OAI.ContinuumCoulomb.UnitCoulomb.Valid.distinct` · field of `OAI.ContinuumCoulomb.UnitCoulomb.Valid`

## *unit-charge electrons proof*

*Setting D.*

Then 0 < *unit-charge electron count*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L511) · `OAI.ContinuumCoulomb.UnitCoulomb.Valid.electrons_pos` · field of `OAI.ContinuumCoulomb.UnitCoulomb.Valid`

## *unit-charge nuclei proof*

*Setting D.*

Then 0 < *length*(*unit-charge nucleus list*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L510) · `OAI.ContinuumCoulomb.UnitCoulomb.Valid.nuclei_pos` · field of `OAI.ContinuumCoulomb.UnitCoulomb.Valid`

## *unit-charge electron count*

*unit-charge electron count* is a field of *unit-charge instance*: the entry of *unit-charge instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L494) · `OAI.ContinuumCoulomb.UnitCoulomb.electrons` · field of `OAI.ContinuumCoulomb.UnitCoulomb`

## *unit-charge instance constructor*

*unit-charge instance constructor* is the constructor of *unit-charge instance*: the entry of *unit-charge instance* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L492) · `OAI.ContinuumCoulomb.UnitCoulomb.mk` · constructor of `OAI.ContinuumCoulomb.UnitCoulomb`

## *unit-charge nucleus list*

*unit-charge nucleus list* is a field of *unit-charge instance*: the entry of *unit-charge instance* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L493) · `OAI.ContinuumCoulomb.UnitCoulomb.nuclei` · field of `OAI.ContinuumCoulomb.UnitCoulomb`

## *unit-charge nuclear data record*

*Setting C.*

Let electrons ∈ ℕ.

Suppose that 0 < electrons.

Together, these make the *unit-charge nuclear data record* whose *unit-charge nucleus count* is nuclei, whose *unit-charge nuclear position* is position and whose *unit-charge data electron count* is electrons.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L369) · `OAI.ContinuumCoulomb.UnitNuclearData`

## *unit-charge data electron count*

*unit-charge data electron count* is a field of *unit-charge nuclear data record*: the entry of *unit-charge nuclear data record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L374) · `OAI.ContinuumCoulomb.UnitNuclearData.electrons` · field of `OAI.ContinuumCoulomb.UnitNuclearData`

## *unit-charge nuclear data constructor*

*unit-charge nuclear data constructor* is the constructor of *unit-charge nuclear data record*: the entry of *unit-charge nuclear data record* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L369) · `OAI.ContinuumCoulomb.UnitNuclearData.mk` · constructor of `OAI.ContinuumCoulomb.UnitNuclearData`

## *point tuple bijection*

By definition, *point tuple bijection* = *bijection*((p ↦ (*first coordinate*(p), *second coordinate*(p), *third coordinate*(p))), ((p₁, p₂, p₃) ↦ the *encoded rational point* whose *first coordinate* is p₁, whose *second coordinate* is p₂ and whose *third coordinate* is p₃), *point left inverse proof*, *point right inverse proof*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L445) · `OAI.ContinuumCoulomb.binaryPositionEquiv`

## *rational pair bijection*

By definition, *rational pair bijection* = *bijection*((q ↦ (*numerator*(q), *denominator*(q))), ((q₁, q₂) ↦ the *encoded rational* whose *numerator* is q₁ and whose *denominator* is q₂), *rational left inverse proof*, *rational right inverse proof*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L347) · `OAI.ContinuumCoulomb.binaryRationalEquiv`

## *Coulomb energy*

Let d be a *nuclear data record*. Let state be an element of *fermionic state*(*electron count*(d)).

By definition, *Coulomb energy*(d, state) = *energy form*(*clamped arrangement of the data*(d), (state : *H1 wave function*(*electron count*(d)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L420) · `OAI.ContinuumCoulomb.coulombForm`

## *squared norm*

Let n ∈ ℕ. Let state be an element of *fermionic state*(n).

By definition, *squared norm*(state) = *L2 mass*((state : *H1 wave function*(n))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L417) · `OAI.ContinuumCoulomb.normSq`

## *acceptance probability*

Let c be a *QMA circuit*.

Suppose that c is *well-formed*.

Let psi be an element of *Euclidean space*(ℂ, *qubit basis*(*witness qubit count*(c))).

By definition, *acceptance probability*(c, psi) = (the sum of ((*squared modulus*)(*matrix-vector product*(*circuit unitary*(c), *initial state*(c, psi), s)) if s(*last index*(*last qubit index*(c))) = 1, and 0 otherwise) over all elements s of *qubit basis*(*last qubit index*(c) + 1)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L280) · `OAI.ContinuumCoulomb.qmaAcceptance`

## *unit-charge Coulomb energy*

Let d be a *unit-charge nuclear data record*. Let state be an element of *fermionic state*(*unit-charge data electron count*(d)).

By definition, *unit-charge Coulomb energy*(d, state) = *Coulomb energy*(*nuclear data with unit charges*(d), state).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L423) · `OAI.ContinuumCoulomb.unitCoulombForm`

## *encoded rational point constructor*

*encoded rational point constructor* is the constructor of *encoded rational point*: the entry of *encoded rational point* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L434) · `OAI.ContinuumCoulomb.BinaryPosition.mk` · constructor of `OAI.ContinuumCoulomb.BinaryPosition`

## *first coordinate*

*first coordinate* is a field of *encoded rational point*: the entry of *encoded rational point* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L435) · `OAI.ContinuumCoulomb.BinaryPosition.x` · field of `OAI.ContinuumCoulomb.BinaryPosition`

## *second coordinate*

*second coordinate* is a field of *encoded rational point*: the entry of *encoded rational point* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L436) · `OAI.ContinuumCoulomb.BinaryPosition.y` · field of `OAI.ContinuumCoulomb.BinaryPosition`

## *third coordinate*

*third coordinate* is a field of *encoded rational point*: the entry of *encoded rational point* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L437) · `OAI.ContinuumCoulomb.BinaryPosition.z` · field of `OAI.ContinuumCoulomb.BinaryPosition`

## *encoded rational constructor*

*encoded rational constructor* is the constructor of *encoded rational*: the entry of *encoded rational* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L339) · `OAI.ContinuumCoulomb.BinaryRational.mk` · constructor of `OAI.ContinuumCoulomb.BinaryRational`

## *nuclear charge*

*nuclear charge* is a field of *nuclear data record*: the entry of *nuclear data record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L364) · `OAI.ContinuumCoulomb.NuclearData.charge` · field of `OAI.ContinuumCoulomb.NuclearData`

## *nucleus count*

*nucleus count* is a field of *nuclear data record*: the entry of *nuclear data record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L360) · `OAI.ContinuumCoulomb.NuclearData.nuclei` · field of `OAI.ContinuumCoulomb.NuclearData`

## *nuclear position*

*nuclear position* is a field of *nuclear data record*: the entry of *nuclear data record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L362) · `OAI.ContinuumCoulomb.NuclearData.position` · field of `OAI.ContinuumCoulomb.NuclearData`

## *clamped arrangement of the data*

Let d be a *nuclear data record*.

By definition, *clamped arrangement of the data*(d) = *clamped nuclear arrangement constructor*(*positive nucleus count proof*(d), (a ↦ *real point*(*nuclear position*(d, a))), *distinct real positions proof*(d), (a ∈ {0, …, *nucleus count*(d) − 1} ↦ *nuclear charge*(d, a)), *charges at least one proof*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L406) · `OAI.ContinuumCoulomb.NuclearData.toNuclei`

## *QMA circuit*

Let work and witness be natural numbers. Let gates be a list of *QMA gates*.

Together, these make the *QMA circuit* whose *last qubit index* is work, whose *witness qubit count* is witness and whose *gate list* is gates.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L224) · `OAI.ContinuumCoulomb.QMACircuit`

## *well-formed*

Let c be a *QMA circuit*.

By definition, c is *well-formed* if and only if the following holds.

All of the following hold:
- *witness qubit count*(c) ≤ *last qubit index*(c).
- g is a *valid gate* on *last qubit index*(c) + 1 qubits for every g ∈ *gate list*(c).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L244) · `OAI.ContinuumCoulomb.QMACircuit.WellFormed`

## *gate list*

*gate list* is a field of *QMA circuit*: the entry of *QMA circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L227) · `OAI.ContinuumCoulomb.QMACircuit.gates` · field of `OAI.ContinuumCoulomb.QMACircuit`

## *last qubit index*

*last qubit index* is a field of *QMA circuit*: the entry of *QMA circuit* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L225) · `OAI.ContinuumCoulomb.QMACircuit.work` · field of `OAI.ContinuumCoulomb.QMACircuit`

## *QMA gate*

All of the following hold:
- *Hadamard gate*(qubit) is a *QMA gate* for every qubit ∈ ℕ.
- *T gate*(qubit) is a *QMA gate* for every qubit ∈ ℕ.
- For all natural numbers control and target, *CNOT gate*(control, target) is a *QMA gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L203) · `OAI.ContinuumCoulomb.QMAGate`

## *quantum verifier constructor*

*quantum verifier constructor* is the constructor of *quantum verifier*: the entry of *quantum verifier* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L286) · `OAI.ContinuumCoulomb.QuantumVerifier.mk` · constructor of `OAI.ContinuumCoulomb.QuantumVerifier`

## *size polynomial*

*size polynomial* is a field of *quantum verifier*: the entry of *quantum verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L289) · `OAI.ContinuumCoulomb.QuantumVerifier.size` · field of `OAI.ContinuumCoulomb.QuantumVerifier`

## *uniformity witness*

*uniformity witness* is a field of *quantum verifier*: the entry of *quantum verifier* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L288) · `OAI.ContinuumCoulomb.QuantumVerifier.uniform` · field of `OAI.ContinuumCoulomb.QuantumVerifier`

## *unit-charge nucleus count*

*unit-charge nucleus count* is a field of *unit-charge nuclear data record*: the entry of *unit-charge nuclear data record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L370) · `OAI.ContinuumCoulomb.UnitNuclearData.nuclei` · field of `OAI.ContinuumCoulomb.UnitNuclearData`

## *unit-charge nuclear position*

*unit-charge nuclear position* is a field of *unit-charge nuclear data record*: the entry of *unit-charge nuclear data record* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L372) · `OAI.ContinuumCoulomb.UnitNuclearData.position` · field of `OAI.ContinuumCoulomb.UnitNuclearData`

## *nuclear data with unit charges*

Let d be a *unit-charge nuclear data record*.

By definition, *nuclear data with unit charges*(d) = *nuclear data constructor*(*unit-charge nucleus count*(d), *unit-charge data nuclei proof*(d), *unit-charge nuclear position*(d), *unit-charge data distinct positions proof*(d), (the constant function 1), *unit-charge data electron count*(d), *unit-charge data electrons proof*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L377) · `OAI.ContinuumCoulomb.UnitNuclearData.toNuclearData`

## *QMA circuit code*

By definition, *QMA circuit code* = *transported code*(*pair code*(*binary natural code*, *pair code*(*binary natural code*, *list code*(*QMA gate code*))), *QMA circuit tuple bijection*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L236) · `OAI.ContinuumCoulomb.qmaCircuitCodec`

## *circuit unitary*

Let c be a *QMA circuit*.

By definition, *circuit unitary*(c) = *left fold*((M ↦ (g ↦ *gate unitary*(*last qubit index*(c), g) · M)), 1, *gate list*(c)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L269) · `OAI.ContinuumCoulomb.qmaCircuitMatrix`

## *initial state*

Let c be a *QMA circuit*.

Suppose that c is *well-formed*, and call this assumption hc.

Let psi be an element of *Euclidean space*(ℂ, *qubit basis*(*witness qubit count*(c))). Let s be an element of *qubit basis*(*last qubit index*(c) + 1).

By definition, *initial state*(c, hc, psi, s) = (*coordinates of*(psi, (i ↦ s(*bounded index*(i, *initial state index proof*(c, hc, i))))) if (for every i ∈ {0, …, *last qubit index*(c)}, if *witness qubit count*(c) ≤ i, then s(i) = 0), and 0 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L273) · `OAI.ContinuumCoulomb.qmaInitialState`

## *antisymmetric*

Let n ∈ ℕ. Let ψ be an element of *H1 wave function*(n).

By definition, ψ is *antisymmetric* if and only if the following holds.

Let p be an element of *permutation group*({0, …, n − 1}). Let s be an element of *spin assignment*(n).

Then for almost every element x of *electron configuration*(n) under *Lebesgue measure*, *wave function value*(ψ, s ∘ p, *permuted configuration*(p, x)) = *underlying ring element*((*sign*)(p)) · *wave function value*(ψ, s, x).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L158) · `OAI.Coulomb.Antisymmetric`

## *H1 wave function*

Let n ∈ ℕ. Let value be a function from *spin assignment*(n) and *electron configuration*(n) to ℂ. Let gradient be a function from *spin assignment*(n), {0, …, n − 1} × {0, …, 2} and *electron configuration*(n) to ℂ.

Suppose that value(s) is *Lp-integrable* with exponent 2 for *Lebesgue measure* for every element s of *spin assignment*(n). Suppose that for every element s of *spin assignment*(n), gradient(s, a) is *Lp-integrable* with exponent 2 for *Lebesgue measure* for every pair a in {0, …, n − 1} × {0, …, 2}. Suppose that for every element s of *spin assignment*(n), for every pair a in {0, …, n − 1} × {0, …, 2}, for every function φ from *electron configuration*(n) to ℝ, if φ is *continuously differentiable* of order *smoothness degree*(⊤) over (the type ℝ), then if φ *has compact support*, then (∫ element x of *electron configuration*(n), value(s, x) · *derivative*(ℝ, φ, x)(*single-entry vector*(a, 1)) ∂*Lebesgue measure*) = −(∫ element x of *electron configuration*(n), gradient(s, a, x) · φ(x) ∂*Lebesgue measure*).

Together, these make the element of *H1 wave function*(n) whose *wave function value* is value and whose *weak gradient* is gradient.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L148) · `OAI.Coulomb.H1Vector`

## *energy form*

Let M and n be natural numbers. Let S be an element of *clamped nuclear arrangement*(M). Let ψ be an element of *H1 wave function*(n).

By definition, *energy form*(S, ψ) = *kinetic energy*(ψ) − *nuclear attraction energy*(S, ψ) + *electron repulsion energy*(ψ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L177) · `OAI.Coulomb.form`

## *L2 mass*

Let n ∈ ℕ. Let ψ be an element of *H1 wave function*(n).

By definition, *L2 mass*(ψ) = (the sum of (∫ element x of *electron configuration*(n), ‖*wave function value*(ψ, s, x)‖<sup>2</sup> ∂*Lebesgue measure*) over all elements s of *spin assignment*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L163) · `OAI.Coulomb.mass`

## *positive nucleus count proof*

Let self be a *nuclear data record*.

Then 0 < *nucleus count*(self).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L361) · `OAI.ContinuumCoulomb.NuclearData.nuclei_pos` · field of `OAI.ContinuumCoulomb.NuclearData`

## *QMA circuit constructor*

*QMA circuit constructor* is the constructor of *QMA circuit*: the entry of *QMA circuit* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L224) · `OAI.ContinuumCoulomb.QMACircuit.mk` · constructor of `OAI.ContinuumCoulomb.QMACircuit`

## *valid gate*

Let n and a be natural numbers.

All of the following hold:
- *Hadamard gate*(a) is a *valid gate* on n qubits if and only if a < n.
- *T gate*(a) is a *valid gate* on n qubits if and only if a < n.
- Let a_1 ∈ ℕ. The following are equivalent:
  - *CNOT gate*(a, a_1) is a *valid gate* on n qubits.
  - a, a_1 < n and a ≠ a_1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L239) · `OAI.ContinuumCoulomb.QMAGate.WellFormed`

## *CNOT gate*

Let control and target be natural numbers.

Then *CNOT gate*(control, target) is a *QMA gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L206) · `OAI.ContinuumCoulomb.QMAGate.controlledNot` · constructor of `OAI.ContinuumCoulomb.QMAGate`

## *Hadamard gate*

Let qubit ∈ ℕ.

Then *Hadamard gate*(qubit) is a *QMA gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L204) · `OAI.ContinuumCoulomb.QMAGate.hadamard` · constructor of `OAI.ContinuumCoulomb.QMAGate`

## *T gate*

Let qubit ∈ ℕ.

Then *T gate*(qubit) is a *QMA gate*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L205) · `OAI.ContinuumCoulomb.QMAGate.phaseT` · constructor of `OAI.ContinuumCoulomb.QMAGate`

## *unit-charge data distinct positions proof*

Let self be a *unit-charge nuclear data record*.

Then *unit-charge nuclear position*(self) is *injective*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L373) · `OAI.ContinuumCoulomb.UnitNuclearData.distinct` · field of `OAI.ContinuumCoulomb.UnitNuclearData`

## *unit-charge data electrons proof*

Let self be a *unit-charge nuclear data record*.

Then 0 < *unit-charge data electron count*(self).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L375) · `OAI.ContinuumCoulomb.UnitNuclearData.electrons_pos` · field of `OAI.ContinuumCoulomb.UnitNuclearData`

## *unit-charge data nuclei proof*

Let self be a *unit-charge nuclear data record*.

Then 0 < *unit-charge nucleus count*(self).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L371) · `OAI.ContinuumCoulomb.UnitNuclearData.nuclei_pos` · field of `OAI.ContinuumCoulomb.UnitNuclearData`

## *QMA circuit tuple bijection*

By definition, *QMA circuit tuple bijection* = *bijection*((c ↦ (*last qubit index*(c), *witness qubit count*(c), *gate list*(c))), ((c₁, c₂, c₃) ↦ the *QMA circuit* whose *last qubit index* is c₁, whose *witness qubit count* is c₂ and whose *gate list* is c₃), *QMA circuit left inverse proof*, *QMA circuit right inverse proof*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L230) · `OAI.ContinuumCoulomb.qmaCircuitEquiv`

## *QMA gate code*

By definition, *QMA gate code* = *transported code*(*tagged union code*(*tagged union code*(*binary natural code*, *binary natural code*), *pair code*(*binary natural code*, *binary natural code*)), *QMA gate bijection*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L221) · `OAI.ContinuumCoulomb.qmaGateCodec`

## *gate unitary*

Let work and a be natural numbers. Let K = *qubit index modulo*(work, a).

All of the following hold:
- *gate unitary*(work, *Hadamard gate*(a)) = *qubitwise tensor product*(work + 1, (k ↦ (*Hadamard matrix* if k = K, and 1 otherwise))).
- *gate unitary*(work, *T gate*(a)) = *qubitwise tensor product*(work + 1, (k ↦ (*T matrix* if k = K, and 1 otherwise))).
- *gate unitary*(work, *CNOT gate*(a, a_1)) = (s ↦ (t ↦ (1 if s = *CNOT on basis strings*(work, K, *qubit index modulo*(work, a_1), t), and 0 otherwise))) for every a_1 ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L260) · `OAI.ContinuumCoulomb.qmaGateMatrix`

## *real point*

Let r be a function from {0, …, 2} to ℚ.

By definition, *real point*(r) = *Lp vector*(2, (a ↦ *real value*(r(a)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L394) · `OAI.ContinuumCoulomb.realPosition`

## *electron configuration*

Let n ∈ ℕ.

By definition, elements of *electron configuration*(n) are elements of *Euclidean space*(ℝ, the type ({0, …, n − 1} × {0, …, 2})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L126) · `OAI.Coulomb.Configuration`

## *weak gradient*

*weak gradient* is a field of *H1 wave function*: the entry of *H1 wave function* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L150) · `OAI.Coulomb.H1Vector.gradient` · field of `OAI.Coulomb.H1Vector`

## *H1 wave function constructor*

*H1 wave function constructor* is the constructor of *H1 wave function*: the entry of *H1 wave function* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L148) · `OAI.Coulomb.H1Vector.mk` · constructor of `OAI.Coulomb.H1Vector`

## *wave function value*

*wave function value* is a field of *H1 wave function*: the entry of *H1 wave function* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L149) · `OAI.Coulomb.H1Vector.value` · field of `OAI.Coulomb.H1Vector`

## *clamped nuclear arrangement*

Let M ∈ ℕ.

Suppose that 0 < M.

Let position be a function from {0, …, M − 1} to *point in space*.

Suppose that position is injective.

Let charge be a function from {0, …, M − 1} to ℝ.

Suppose that 1 ≤ charge(j) for every j ∈ {0, …, M − 1}.

Together, these make the element of *clamped nuclear arrangement*(M) whose *clamped position* is position and whose *clamped charge* is charge.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L129) · `OAI.Coulomb.Nuclei`

## *clamped nuclear arrangement constructor*

*clamped nuclear arrangement constructor* is the constructor of *clamped nuclear arrangement*: the entry of *clamped nuclear arrangement* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L129) · `OAI.Coulomb.Nuclei.mk` · constructor of `OAI.Coulomb.Nuclei`

## *spin assignment*

Let n ∈ ℕ.

By definition, elements of *spin assignment*(n) are functions from {0, …, n − 1} to {0, …, 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L127) · `OAI.Coulomb.Spins`

## *kinetic energy*

Let n ∈ ℕ. Let ψ be an element of *H1 wave function*(n).

By definition, *kinetic energy*(ψ) = (1 / 2) · (the sum of (the sum of (∫ element x of *electron configuration*(n), ‖*weak gradient*(ψ, s, a, x)‖<sup>2</sup> ∂*Lebesgue measure*) over all pairs a in {0, …, n − 1} × {0, …, 2}) over all elements s of *spin assignment*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L166) · `OAI.Coulomb.kinetic`

## *nuclear attraction energy*

Let M and n be natural numbers. Let S be an element of *clamped nuclear arrangement*(M). Let ψ be an element of *H1 wave function*(n).

By definition, *nuclear attraction energy*(S, ψ) = (the sum of (∫ element x of *electron configuration*(n), (the sum of *nuclear potential*(S, *electron position*(x, i)) over all i ∈ {0, …, n − 1}) · ‖*wave function value*(ψ, s, x)‖<sup>2</sup> ∂*Lebesgue measure*) over all elements s of *spin assignment*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L169) · `OAI.Coulomb.nuclearEnergy`

## *electron repulsion energy*

Let n ∈ ℕ. Let ψ be an element of *H1 wave function*(n).

By definition, *electron repulsion energy*(ψ) = (the sum of (∫ element x of *electron configuration*(n), (the sum of (the sum of (*Coulomb kernel*(*electron position*(x, i) − *electron position*(x, j)) if i < j, and 0 otherwise) over all j ∈ {0, …, n − 1}) over all i ∈ {0, …, n − 1}) · ‖*wave function value*(ψ, s, x)‖<sup>2</sup> ∂*Lebesgue measure*) over all elements s of *spin assignment*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L172) · `OAI.Coulomb.pairEnergy`

## *permuted configuration*

Let n ∈ ℕ. Let p be an element of *permutation group*({0, …, n − 1}). Let x be an element of *electron configuration*(n).

By definition, *permuted configuration*(p, x) = *Lp vector*(2, ((ib₁, ib₂) ↦ *coordinates of*(x, (p(ib₁), ib₂)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L144) · `OAI.Coulomb.permute`

## *tagged union code*

*Setting A.* Let b be an element of *self-delimiting code*(β).

Then *tagged union code*(a, b) = *self-delimiting code constructor*((s ↦ (*list with head*(*Boolean false*, *encoder*(a, x)) if s = *left injection*(x), and *list with head*(*Boolean true*, *encoder*(b, y)) if s = *right injection*(y))), (l ↦ (((*left injection*(y), u), where *parser*(a, s) = (y, u)) if l = *list with head*(*Boolean false*, s), ((*right injection*(y), u), where *parser*(b, s) = (y, u)) if l = *list with head*(*Boolean true*, s), and ((*left injection*(y), u), where *parser*(a, []) = (y, u)) if l = [])), *tagged union code round trip*(a, b)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L108) · `OAI.ContinuumCoulomb.BinaryEncoding.sum`

## *CNOT on basis strings*

Let work ∈ ℕ. Let control and target be elements of {0, …, work}. Let s be an element of *qubit basis*(work + 1). Let i ∈ {0, …, work}.

By definition, *CNOT on basis strings*(work, control, target, s, i) = (*transposition*(0, 1)(s(i)) if i = target and s(control) = 1, and s(i) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L256) · `OAI.ContinuumCoulomb.qmaControlledNot`

## *Hadamard matrix*

By definition, *Hadamard matrix* = *one over root two* • (*matrix with entries*)(*vector starting with*(*vector starting with*(1, *vector starting with*(1, *empty vector*)), *vector starting with*(*vector starting with*(1, *vector starting with*(−1, *empty vector*)), *empty vector*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L247) · `OAI.ContinuumCoulomb.qmaHadamard`

## *T matrix*

By definition, *T matrix* = (*matrix with entries*)(*vector starting with*(*vector starting with*(1, *vector starting with*(0, *empty vector*)), *vector starting with*(*vector starting with*(0, *vector starting with*(*one over root two* · (1 + *imaginary unit*), *empty vector*)), *empty vector*))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L250) · `OAI.ContinuumCoulomb.qmaPhaseT`

## *qubit index modulo*

Let work and index be natural numbers.

By definition, *qubit index modulo*(work, index) = *bounded index*(index mod (work + 1), *qubit index modulo proof*(work, index)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L253) · `OAI.ContinuumCoulomb.qmaQubit`

## *qubitwise tensor product*

Let n ∈ ℕ. Let M be a function from {0, …, n − 1} to *matrix*({0, …, 1}, {0, …, 1}, ℂ). Let s and t be elements of *qubit basis*(n).

By definition, *qubitwise tensor product*(n, M, s, t) = (the product of M(i, s(i), t(i)) over all i ∈ {0, …, n − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L189) · `OAI.ContinuumCoulomb.sourceTensor`

## *clamped charge*

*clamped charge* is a field of *clamped nuclear arrangement*: the entry of *clamped nuclear arrangement* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L133) · `OAI.Coulomb.Nuclei.charge` · field of `OAI.Coulomb.Nuclei`

## *clamped position*

*clamped position* is a field of *clamped nuclear arrangement*: the entry of *clamped nuclear arrangement* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L131) · `OAI.Coulomb.Nuclei.position` · field of `OAI.Coulomb.Nuclei`

## *point in space*

By definition, *points in space* are vectors in ℝ<sup>3</sup>.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L125) · `OAI.Coulomb.Space`

## *nuclear potential*

Let M ∈ ℕ. Let S be an element of *clamped nuclear arrangement*(M). Let x be a *point in space*.

By definition, *nuclear potential*(S, x) = (the sum of (*clamped charge*(S, j) · *Coulomb kernel*(x − *clamped position*(S, j))) over all j ∈ {0, …, M − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L141) · `OAI.Coulomb.attraction`

## *Coulomb kernel*

Let x be a *point in space*.

By definition, *Coulomb kernel*(x) = ‖x‖⁻¹.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L139) · `OAI.Coulomb.coulombKernel`

## *electron position*

Let n ∈ ℕ. Let x be an element of *electron configuration*(n). Let i ∈ {0, …, n − 1}.

By definition, *electron position*(x, i) = *Lp vector*(2, (b ↦ *coordinates of*(x, (i, b)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L136) · `OAI.Coulomb.position`

## *one over root two*

By definition, *one over root two* = √(1 / 2).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/ContinuumCoulombHardness.lean#L199) · `OAI.ContinuumCoulomb.bellScale`

## Labels without a checked definition

- *QMA gate bijection* `OAI.ContinuumCoulomb.qmaGateEquiv`: no checked reading yet (Lean: elaboration error: Application type mismatch: The argument)
- *integer-charge promise problem* `OAI.ContinuumCoulomb.binaryCoulombPromise`: no reading yet (NotInline: No inline construction for ['exists', 'h', True, ['const', 'OAI.ContinuumCoulomb.BinaryCoulomb.Valid', [['var', 'd', []])
- *unit-charge promise problem* `OAI.ContinuumCoulomb.unitCoulombPromise`: no reading yet (NotInline: No inline construction for ['exists', 'h', True, ['const', 'OAI.ContinuumCoulomb.UnitCoulomb.Valid', [['var', 'd', []]]])

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *CNOT gate* | `OAI.ContinuumCoulomb.QMAGate.controlledNot` |
| *CNOT on basis strings* | `OAI.ContinuumCoulomb.qmaControlledNot` |
| *Coulomb energy* | `OAI.ContinuumCoulomb.coulombForm` |
| *Coulomb kernel* | `OAI.Coulomb.coulombKernel` |
| *Euclidean space* | `EuclideanSpace` |
| *H1 wave function* | `OAI.Coulomb.H1Vector` |
| *H1 wave function constructor* | `OAI.Coulomb.H1Vector.mk` |
| *Hadamard gate* | `OAI.ContinuumCoulomb.QMAGate.hadamard` |
| *Hadamard matrix* | `OAI.ContinuumCoulomb.qmaHadamard` |
| *L2 mass* | `OAI.Coulomb.mass` |
| *Lebesgue measure* | `MeasureTheory.MeasureSpace.volume` |
| *Lp vector* | `WithLp.toLp` |
| *Lp-integrable* | `MeasureTheory.MemLp` |
| *QMA circuit* | `OAI.ContinuumCoulomb.QMACircuit` |
| *QMA circuit code* | `OAI.ContinuumCoulomb.qmaCircuitCodec` |
| *QMA circuit constructor* | `OAI.ContinuumCoulomb.QMACircuit.mk` |
| *QMA circuit left inverse proof* | `OAI.ContinuumCoulomb.qmaCircuitEquiv._proof_1` |
| *QMA circuit right inverse proof* | `OAI.ContinuumCoulomb.qmaCircuitEquiv._proof_2` |
| *QMA circuit tuple bijection* | `OAI.ContinuumCoulomb.qmaCircuitEquiv` |
| *QMA gate* | `OAI.ContinuumCoulomb.QMAGate` |
| *QMA gate bijection* | `OAI.ContinuumCoulomb.qmaGateEquiv` |
| *QMA gate code* | `OAI.ContinuumCoulomb.qmaGateCodec` |
| *QMA-hard* | `OAI.ContinuumCoulomb.QMAHard` |
| *T gate* | `OAI.ContinuumCoulomb.QMAGate.phaseT` |
| *T matrix* | `OAI.ContinuumCoulomb.qmaPhaseT` |
| *a valid encoded point* | `OAI.ContinuumCoulomb.BinaryPosition.Valid` |
| *a valid integer-charge instance* | `OAI.ContinuumCoulomb.BinaryCoulomb.Valid` |
| *a valid unit-charge instance* | `OAI.ContinuumCoulomb.UnitCoulomb.Valid` |
| *acceptance probability* | `OAI.ContinuumCoulomb.qmaAcceptance` |
| *antisymmetric* | `OAI.Coulomb.Antisymmetric` |
| *as an extended real* | `Real.toEReal` |
| *bijection* | `Equiv.mk` |
| *binary digits* | `Nat.bits` |
| *binary natural code* | `OAI.ContinuumCoulomb.BinaryEncoding.natural` |
| *binary natural code round trip* | `OAI.ContinuumCoulomb.BinaryEncoding.natural._proof_1` |
| *bit appended to* | `Nat.bit` |
| *bit string* | `OAI.ContinuumCoulomb.BinaryEncoding.BitString` |
| *bounded index* | `Fin.mk` |
| *charges at least one proof* | `OAI.ContinuumCoulomb.NuclearData.toNuclei._proof_2` |
| *circuit generator* | `OAI.ContinuumCoulomb.QuantumVerifier.generate` |
| *circuit unitary* | `OAI.ContinuumCoulomb.qmaCircuitMatrix` |
| *clamped arrangement of the data* | `OAI.ContinuumCoulomb.NuclearData.toNuclei` |
| *clamped charge* | `OAI.Coulomb.Nuclei.charge` |
| *clamped nuclear arrangement* | `OAI.Coulomb.Nuclei` |
| *clamped nuclear arrangement constructor* | `OAI.Coulomb.Nuclei.mk` |
| *clamped position* | `OAI.Coulomb.Nuclei.position` |
| *concatenated images* | `List.flatMap` |
| *continuously differentiable* | `ContDiff` |
| *coordinates of* | `WithLp.ofLp` |
| *decoded point* | `OAI.ContinuumCoulomb.BinaryPosition.value` |
| *denominator* | `OAI.ContinuumCoulomb.BinaryRational.denominator` |
| *derivative* | `fderiv` |
| *digit parse* | `OAI.ContinuumCoulomb.BinaryEncoding.readDigits` |
| *disjoint* | `Disjoint` |
| *distinct real positions proof* | `OAI.ContinuumCoulomb.NuclearData.toNuclei._proof_1` |
| *electron configuration* | `OAI.Coulomb.Configuration` |
| *electron count* | `OAI.ContinuumCoulomb.NuclearData.electrons` |
| *electron position* | `OAI.Coulomb.position` |
| *electron repulsion energy* | `OAI.Coulomb.pairEnergy` |
| *empty vector* | `Matrix.vecEmpty` |
| *encoded rational* | `OAI.ContinuumCoulomb.BinaryRational` |
| *encoded rational constructor* | `OAI.ContinuumCoulomb.BinaryRational.mk` |
| *encoded rational point* | `OAI.ContinuumCoulomb.BinaryPosition` |
| *encoded rational point constructor* | `OAI.ContinuumCoulomb.BinaryPosition.mk` |
| *encoder* | `OAI.ContinuumCoulomb.BinaryEncoding.Codec.encode` |
| *energy form* | `OAI.Coulomb.form` |
| *extended real* | `EReal` |
| *false* | `False` |
| *fermionic state* | `OAI.ContinuumCoulomb.FormState` |
| *first coordinate* | `OAI.ContinuumCoulomb.BinaryPosition.x` |
| *framed digit encoding* | `OAI.ContinuumCoulomb.BinaryEncoding.encodeDigits` |
| *gate list* | `OAI.ContinuumCoulomb.QMACircuit.gates` |
| *gate unitary* | `OAI.ContinuumCoulomb.qmaGateMatrix` |
| *ground-state energy* | `OAI.ContinuumCoulomb.groundEnergy` |
| *has compact support* | `HasCompactSupport` |
| *identity* | `id` |
| *imaginary unit* | `Complex.I` |
| *in QMA* | `OAI.ContinuumCoulomb.InQMA` |
| *infimum* | `InfSet.sInf` |
| *initial state* | `OAI.ContinuumCoulomb.qmaInitialState` |
| *initial state index proof* | `OAI.ContinuumCoulomb.qmaInitialState._proof_1` |
| *injective* | `Function.Injective` |
| *integer code* | `OAI.ContinuumCoulomb.BinaryEncoding.integer` |
| *integer code round trip* | `OAI.ContinuumCoulomb.BinaryEncoding.integer._proof_1` |
| *integer-charge code* | `OAI.ContinuumCoulomb.binaryCoulombCodec` |
| *integer-charge decoding* | `OAI.ContinuumCoulomb.BinaryCoulomb.toData` |
| *integer-charge distinct positions proof* | `OAI.ContinuumCoulomb.BinaryCoulomb.Valid.distinct` |
| *integer-charge electron count* | `OAI.ContinuumCoulomb.BinaryCoulomb.electrons` |
| *integer-charge electrons proof* | `OAI.ContinuumCoulomb.BinaryCoulomb.Valid.electrons_pos` |
| *integer-charge instance* | `OAI.ContinuumCoulomb.BinaryCoulomb` |
| *integer-charge instance constructor* | `OAI.ContinuumCoulomb.BinaryCoulomb.mk` |
| *integer-charge left inverse proof* | `OAI.ContinuumCoulomb.binaryCoulombEquiv._proof_1` |
| *integer-charge lower threshold* | `OAI.ContinuumCoulomb.BinaryCoulomb.lower` |
| *integer-charge nuclei proof* | `OAI.ContinuumCoulomb.BinaryCoulomb.Valid.nuclei_pos` |
| *integer-charge nucleus list* | `OAI.ContinuumCoulomb.BinaryCoulomb.nuclei` |
| *integer-charge positive charges proof* | `OAI.ContinuumCoulomb.BinaryCoulomb.Valid.charge_pos` |
| *integer-charge right inverse proof* | `OAI.ContinuumCoulomb.binaryCoulombEquiv._proof_2` |
| *integer-charge tuple bijection* | `OAI.ContinuumCoulomb.binaryCoulombEquiv` |
| *integer-charge upper threshold* | `OAI.ContinuumCoulomb.BinaryCoulomb.upper` |
| *inverse* | `Equiv.symm` |
| *kinetic energy* | `OAI.Coulomb.kinetic` |
| *last index* | `Fin.last` |
| *last qubit index* | `OAI.ContinuumCoulomb.QMACircuit.work` |
| *left fold* | `List.foldl` |
| *left injection* | `Sum.inl` |
| *length* | `List.length` |
| *list code* | `OAI.ContinuumCoulomb.BinaryEncoding.list` |
| *list code round trip* | `OAI.ContinuumCoulomb.BinaryEncoding.list._proof_1` |
| *list entry* | `List.get` |
| *list with head* | `List.cons` |
| *matrix* | `Matrix` |
| *matrix with entries* | `Matrix.of` |
| *matrix-vector product* | `Matrix.mulVec` |
| *natural as integer* | `Int.ofNat` |
| *negated successor* | `Int.negSucc` |
| *no-instance set* | `OAI.ContinuumCoulomb.PromiseProblem.no` |
| *nonempty* | `Nonempty` |
| *nuclear attraction energy* | `OAI.Coulomb.nuclearEnergy` |
| *nuclear charge* | `OAI.ContinuumCoulomb.NuclearData.charge` |
| *nuclear data constructor* | `OAI.ContinuumCoulomb.NuclearData.mk` |
| *nuclear data record* | `OAI.ContinuumCoulomb.NuclearData` |
| *nuclear data with unit charges* | `OAI.ContinuumCoulomb.UnitNuclearData.toNuclearData` |
| *nuclear position* | `OAI.ContinuumCoulomb.NuclearData.position` |
| *nuclear potential* | `OAI.Coulomb.attraction` |
| *nucleus count* | `OAI.ContinuumCoulomb.NuclearData.nuclei` |
| *numerator* | `OAI.ContinuumCoulomb.BinaryRational.numerator` |
| *one over root two* | `OAI.ContinuumCoulomb.bellScale` |
| *pair code* | `OAI.ContinuumCoulomb.BinaryEncoding.pair` |
| *pair code round trip* | `OAI.ContinuumCoulomb.BinaryEncoding.pair._proof_1` |
| *parser* | `OAI.ContinuumCoulomb.BinaryEncoding.Codec.read` |
| *permutation group* | `Equiv.Perm` |
| *permuted configuration* | `OAI.Coulomb.permute` |
| *point code* | `OAI.ContinuumCoulomb.binaryPositionCodec` |
| *point in space* | `OAI.Coulomb.Space` |
| *point left inverse proof* | `OAI.ContinuumCoulomb.binaryPositionEquiv._proof_1` |
| *point right inverse proof* | `OAI.ContinuumCoulomb.binaryPositionEquiv._proof_2` |
| *point tuple bijection* | `OAI.ContinuumCoulomb.binaryPositionEquiv` |
| *polynomial* | `Polynomial` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *polynomial-time computation of the map* | `OAI.ContinuumCoulomb.PolynomialManyOne.polynomialTime` |
| *polynomial-time many-one reduction* | `OAI.ContinuumCoulomb.PolynomialManyOne` |
| *positive nucleus count proof* | `OAI.ContinuumCoulomb.NuclearData.nuclei_pos` |
| *promise problem* | `OAI.ContinuumCoulomb.PromiseProblem` |
| *promise problem constructor* | `OAI.ContinuumCoulomb.PromiseProblem.mk` |
| *quantum verifier* | `OAI.ContinuumCoulomb.QuantumVerifier` |
| *quantum verifier constructor* | `OAI.ContinuumCoulomb.QuantumVerifier.mk` |
| *qubit basis* | `OAI.ContinuumCoulomb.SourceSpinBasis` |
| *qubit index modulo* | `OAI.ContinuumCoulomb.qmaQubit` |
| *qubit index modulo proof* | `OAI.ContinuumCoulomb.qmaQubit._proof_1` |
| *qubitwise tensor product* | `OAI.ContinuumCoulomb.sourceTensor` |
| *rational code* | `OAI.ContinuumCoulomb.binaryRationalCodec` |
| *rational left inverse proof* | `OAI.ContinuumCoulomb.binaryRationalEquiv._proof_1` |
| *rational pair bijection* | `OAI.ContinuumCoulomb.binaryRationalEquiv` |
| *rational right inverse proof* | `OAI.ContinuumCoulomb.binaryRationalEquiv._proof_2` |
| *rational value* | `OAI.ContinuumCoulomb.BinaryRational.value` |
| *real point* | `OAI.ContinuumCoulomb.realPosition` |
| *real value* | `Rat.cast` |
| *reduction constructor* | `OAI.ContinuumCoulomb.PolynomialManyOne.mk` |
| *reduction map* | `OAI.ContinuumCoulomb.PolynomialManyOne.map` |
| *repeated parse* | `OAI.ContinuumCoulomb.BinaryEncoding.readCount` |
| *right injection* | `Sum.inr` |
| *second coordinate* | `OAI.ContinuumCoulomb.BinaryPosition.y` |
| *self-delimiting code* | `OAI.ContinuumCoulomb.BinaryEncoding.Codec` |
| *self-delimiting code constructor* | `OAI.ContinuumCoulomb.BinaryEncoding.Codec.mk` |
| *sign* | `Equiv.Perm.sign` |
| *single-entry vector* | `EuclideanSpace.single` |
| *size polynomial* | `OAI.ContinuumCoulomb.QuantumVerifier.size` |
| *smoothness degree* | `WithTop.some` |
| *spin assignment* | `OAI.Coulomb.Spins` |
| *squared modulus* | `Complex.normSq` |
| *squared norm* | `OAI.ContinuumCoulomb.normSq` |
| *tagged union code* | `OAI.ContinuumCoulomb.BinaryEncoding.sum` |
| *tagged union code round trip* | `OAI.ContinuumCoulomb.BinaryEncoding.sum._proof_1` |
| *third coordinate* | `OAI.ContinuumCoulomb.BinaryPosition.z` |
| *transported code* | `OAI.ContinuumCoulomb.BinaryEncoding.equiv` |
| *transported code round trip* | `OAI.ContinuumCoulomb.BinaryEncoding.equiv._proof_1` |
| *transposition* | `Equiv.swap` |
| *unary encoding* | `OAI.ContinuumCoulomb.BinaryEncoding.encodeUnary` |
| *unary natural code* | `OAI.ContinuumCoulomb.BinaryEncoding.unary` |
| *unary parse* | `OAI.ContinuumCoulomb.BinaryEncoding.readUnary` |
| *unary round trip* | `OAI.ContinuumCoulomb.BinaryEncoding.readUnary_encode` |
| *underlying ring element* | `Units.val` |
| *uniformity witness* | `OAI.ContinuumCoulomb.QuantumVerifier.uniform` |
| *unit-charge Coulomb energy* | `OAI.ContinuumCoulomb.unitCoulombForm` |
| *unit-charge code* | `OAI.ContinuumCoulomb.unitCoulombCodec` |
| *unit-charge data distinct positions proof* | `OAI.ContinuumCoulomb.UnitNuclearData.distinct` |
| *unit-charge data electron count* | `OAI.ContinuumCoulomb.UnitNuclearData.electrons` |
| *unit-charge data electrons proof* | `OAI.ContinuumCoulomb.UnitNuclearData.electrons_pos` |
| *unit-charge data nuclei proof* | `OAI.ContinuumCoulomb.UnitNuclearData.nuclei_pos` |
| *unit-charge decoding* | `OAI.ContinuumCoulomb.UnitCoulomb.toData` |
| *unit-charge distinct positions proof* | `OAI.ContinuumCoulomb.UnitCoulomb.Valid.distinct` |
| *unit-charge electron count* | `OAI.ContinuumCoulomb.UnitCoulomb.electrons` |
| *unit-charge electrons proof* | `OAI.ContinuumCoulomb.UnitCoulomb.Valid.electrons_pos` |
| *unit-charge ground-state energy* | `OAI.ContinuumCoulomb.unitGroundEnergy` |
| *unit-charge instance* | `OAI.ContinuumCoulomb.UnitCoulomb` |
| *unit-charge instance constructor* | `OAI.ContinuumCoulomb.UnitCoulomb.mk` |
| *unit-charge left inverse proof* | `OAI.ContinuumCoulomb.unitCoulombEquiv._proof_1` |
| *unit-charge lower threshold* | `OAI.ContinuumCoulomb.UnitCoulomb.lower` |
| *unit-charge nuclear data constructor* | `OAI.ContinuumCoulomb.UnitNuclearData.mk` |
| *unit-charge nuclear data record* | `OAI.ContinuumCoulomb.UnitNuclearData` |
| *unit-charge nuclear position* | `OAI.ContinuumCoulomb.UnitNuclearData.position` |
| *unit-charge nuclei proof* | `OAI.ContinuumCoulomb.UnitCoulomb.Valid.nuclei_pos` |
| *unit-charge nucleus count* | `OAI.ContinuumCoulomb.UnitNuclearData.nuclei` |
| *unit-charge nucleus list* | `OAI.ContinuumCoulomb.UnitCoulomb.nuclei` |
| *unit-charge right inverse proof* | `OAI.ContinuumCoulomb.unitCoulombEquiv._proof_2` |
| *unit-charge tuple bijection* | `OAI.ContinuumCoulomb.unitCoulombEquiv` |
| *unit-charge upper threshold* | `OAI.ContinuumCoulomb.UnitCoulomb.upper` |
| *valid gate* | `OAI.ContinuumCoulomb.QMAGate.WellFormed` |
| *value of binary digits* | `OAI.ContinuumCoulomb.BinaryEncoding.decodeDigits` |
| *vector starting with* | `Matrix.vecCons` |
| *wave function value* | `OAI.Coulomb.H1Vector.value` |
| *weak gradient* | `OAI.Coulomb.H1Vector.gradient` |
| *well-formed* | `OAI.ContinuumCoulomb.QMACircuit.WellFormed` |
| *well-formedness proof* | `OAI.ContinuumCoulomb.QuantumVerifier.wellFormed` |
| *witness qubit count* | `OAI.ContinuumCoulomb.QMACircuit.witness` |
| *yes-instance set* | `OAI.ContinuumCoulomb.PromiseProblem.yes` |
