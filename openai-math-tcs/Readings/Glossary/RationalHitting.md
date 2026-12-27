# Glossary · Uniform black-box noncommutative identity testing across characteristics (result 116)

Definitions of the labels in [the RationalHitting readings](../RationalHitting.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n ∈ ℕ. Let f be an element of *rational formula*(n).

## *polynomial-time hitting lists*

By definition, *polynomial-time hitting lists* holds if and only if the following holds.

There are m ∈ ℕ, an element G of *hitting list machine*(m), C ∈ ℕ and k ∈ ℕ with the following properties:
- 0 < C.
- 0 < k.
- Let n and s be natural numbers. Suppose that 1 ≤ n. Suppose that 1 ≤ s. Then there is an element H of *list of matrix tuples*(n) such that *common dimension*(H) ≤ C · (n + s + 1)<sup>k</sup> and *length*(*output encoding*(H)) ≤ C · (n + s + 1)<sup>k</sup> and G *halts with output* H for size s within C · (n + s + 1)<sup>k</sup> steps and H is a *hitting list* for formulas of size at most s.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L99) · `OAI.RationalHitting.MainStatement`

## *hitting list*

Let n and s be natural numbers. Let H be an element of *list of matrix tuples*(n).

By definition, H is a *hitting list* for formulas of size at most s if and only if the following holds.

Let f be an element of *rational formula*(n) with *size*(f) ≤ s.

Suppose that f is *admissible*. Suppose that f is *nonzero*.

Then there is an element X of *matrix tuple*(n, *common dimension*(H)) with the following properties:
- X ∈ *tuples*(H).
- There is an element v of *rational matrix*(*common dimension*(H)) such that f *evaluates over matrices* at X to v and v is *invertible*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L95) · `OAI.RationalHitting.Hits`

## *hitting list machine*

Let m ∈ ℕ.

By definition, elements of *hitting list machine*(m) are elements of *single-tape machine*(*tape symbol*, {0, …, m}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L76) · `OAI.RationalHitting.Machine`

## *list of matrix tuples*

Let n and dimension be natural numbers.

Suppose that 0 < dimension.

Let tuples be a list of elements of *matrix tuple*(n, dimension).

Together, these make the element of *list of matrix tuples*(n) whose *common dimension* is dimension and whose *tuples* are tuples.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L48) · `OAI.RationalHitting.Output`

## *common dimension*

*common dimension* is a field of *list of matrix tuples*: the entry of *list of matrix tuples* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L50) · `OAI.RationalHitting.Output.dimension` · field of `OAI.RationalHitting.Output`

## *halts with output*

Let m and n be natural numbers. Let G be an element of *hitting list machine*(m). Let s and bound be natural numbers. Let H be an element of *list of matrix tuples*(n).

By definition, G *halts with output* H for size s within bound steps if and only if the following holds.

There is t ∈ ℕ with the following properties:
- t ≤ bound.
- There is an element a of *machine configuration*(m) such that *run*(G, t, *initial tape configuration*(*unary input*(n, s))) = *some*(a) and *step*(G, a) = *none* and *head and right part*(*tape*(a)) = *blank-padded list*((the list of *bit symbol*(x) for the entries x of *output encoding*(H))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L89) · `OAI.RationalHitting.OutputsWithin`

## *output encoding*

Let n ∈ ℕ. Let H be an element of *list of matrix tuples*(n).

By definition, *output encoding*(H) = (*number encoding*(*common dimension*(H)) ++ *number encoding*(*length*(*tuples*(H)))) ++ *concatenated images*(*tuple encoding*, *tuples*(H)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L70) · `OAI.RationalHitting.encodeOutput`

## *admissible*

*Setting A.*

By definition, f is *admissible* if and only if the following holds.

There is d ∈ ℕ with the following properties:
- 0 < d.
- There are an element X of *matrix tuple*(n, d) and an element v of *rational matrix*(d) with the following property. f *evaluates over matrices* at X to v.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L42) · `OAI.RationalHitting.Admissible`

## *tape symbol*

By definition, *tape symbols* are elements of {0, …, 3}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L73) · `OAI.RationalHitting.Alphabet`

## *machine configuration*

Let m ∈ ℕ.

By definition, elements of *machine configuration*(m) are elements of *single-tape configuration*(*tape symbol*, {0, …, m}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L77) · `OAI.RationalHitting.Config`

## *evaluates over matrices*

Let n and d be natural numbers. Let f be an element of *rational formula*(n). Let X be an element of *matrix tuple*(n, d). Let v be an element of *rational matrix*(d).

By definition, f *evaluates over matrices* at X to v if and only if f *evaluates to* v at X with constants mapped by *canonical map*(ℚ, *rational matrix*(d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L39) · `OAI.RationalHitting.Evaluates`

## *rational formula*

Let n ∈ ℕ. Let F = *rational formula*(n).

All of the following hold:
- *variable*(f) is an element of F for every f ∈ {0, …, n − 1}.
- *constant*(n, r) is an element of F for every r ∈ ℚ.
- For all elements f and f_1 of F, *sum gate*(f, f_1) is an element of F.
- For all elements f and f_1 of F, *product gate*(f, f_1) is an element of F.
- *inverse gate*(f) is an element of F for every element f of F.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L9) · `OAI.RationalHitting.Formula`

## *size*

Let n ∈ ℕ.

All of the following hold:
- *size*(*variable*(a)) = 1 for every a ∈ {0, …, n − 1}.
- *size*(*constant*(n, a)) = 1 for every a ∈ ℚ.
- For all elements f and g of *rational formula*(n), *size*(*sum gate*(f, g)) = *size*(f) + *size*(g) + 1.
- For all elements f and g of *rational formula*(n), *size*(*product gate*(f, g)) = *size*(f) + *size*(g) + 1.
- *size*(*inverse gate*(f)) = *size*(f) + 1 for every element f of *rational formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L19) · `OAI.RationalHitting.Formula.size`

## *rational matrix*

Let d ∈ ℕ.

By definition, elements of *rational matrix*(d) are elements of *matrix*({0, …, d − 1}, {0, …, d − 1}, ℚ).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L36) · `OAI.RationalHitting.Mat`

## *nonzero*

*Setting A.*

By definition, f is *nonzero* if and only if the following holds.

There is d ∈ ℕ with the following properties:
- 0 < d.
- There are an element X of *matrix tuple*(n, d) and an element v of *rational matrix*(d) with the following property. f *evaluates over matrices* at X to v and v ≠ 0.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L45) · `OAI.RationalHitting.Nonzero`

## *mk*

*mk* is the constructor of *list of matrix tuples*: the entry of *list of matrix tuples* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L49) · `OAI.RationalHitting.Output.mk` · constructor of `OAI.RationalHitting.Output`

## *tuples*

*tuples* is a field of *list of matrix tuples*: the entry of *list of matrix tuples* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L52) · `OAI.RationalHitting.Output.tuples` · field of `OAI.RationalHitting.Output`

## *matrix tuple*

Let n and d be natural numbers.

By definition, elements of *matrix tuple*(n, d) are functions from {0, …, n − 1} to *rational matrix*(d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L37) · `OAI.RationalHitting.Tuple`

## *number encoding*

Let a ∈ ℕ. Let ds be the list of *differs from*(b, 0) for the entries b of *digits*(2, a).

Then *number encoding*(a) = (*constant list*(*length*(ds), *true*) ++ [*false*]) ++ ds.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L54) · `OAI.RationalHitting.encodeNat`

## *tuple encoding*

Let n and d be natural numbers. Let X be an element of *matrix tuple*(n, d).

By definition, *tuple encoding*(X) = *concatenated images*((i ↦ *concatenated images*((j ↦ *concatenated images*((k ↦ *rational encoding*(X(i, j, k))), *index list*(d))), *index list*(d))), *index list*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L65) · `OAI.RationalHitting.encodeTuple`

## *run*

Let m ∈ ℕ. Let G be an element of *hitting list machine*(m). Let x be an element of *machine configuration*(m).

All of the following hold:
- *run*(G, 0, x) = *some*(x).
- *run*(G, t + 1, x) = *optional application*(*step*(G, x), *run*(G, t)) for every t ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L84) · `OAI.RationalHitting.run`

## *evaluates to*

Let n ∈ ℕ. Let R be a type that is a *ring*. Let c be an element of *ring homomorphism*(ℚ, R). Let X be a function from {0, …, n − 1} to R.

All of the following hold:
- *variable*(i) *evaluates to* X(i) at X with constants mapped by c for every i ∈ {0, …, n − 1}.
- *constant*(n, a) *evaluates to* c(a) at X with constants mapped by c for every a ∈ ℚ.
- Let f and g be elements of *rational formula*(n). Let a and b be elements of R. Suppose that f *evaluates to* a at X with constants mapped by c. Suppose that g *evaluates to* b at X with constants mapped by c. Then *sum gate*(f, g) *evaluates to* a + b at X with constants mapped by c.
- Let f and g be elements of *rational formula*(n). Let a and b be elements of R. Suppose that f *evaluates to* a at X with constants mapped by c. Suppose that g *evaluates to* b at X with constants mapped by c. Then *product gate*(f, g) *evaluates to* a · b at X with constants mapped by c.
- Let f be an element of *rational formula*(n). Let a and b be elements of R. Suppose that f *evaluates to* a at X with constants mapped by c. Suppose that a · b = 1. Suppose that b · a = 1. Then *inverse gate*(f) *evaluates to* b at X with constants mapped by c.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L24) · `OAI.RationalHitting.Formula.Eval`

## *sum gate*

Let n ∈ ℕ. Let f and f_1 be elements of *rational formula*(n).

Then *sum gate*(f, f_1) is an element of *rational formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L12) · `OAI.RationalHitting.Formula.add` · constructor of `OAI.RationalHitting.Formula`

## *constant*

Let n ∈ ℕ. Let r ∈ ℚ.

Then *constant*(n, r) is an element of *rational formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L11) · `OAI.RationalHitting.Formula.const` · constructor of `OAI.RationalHitting.Formula`

## *inverse gate*

*Setting A.*

Then *inverse gate*(f) is an element of *rational formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L14) · `OAI.RationalHitting.Formula.inv` · constructor of `OAI.RationalHitting.Formula`

## *product gate*

Let n ∈ ℕ. Let f and f_1 be elements of *rational formula*(n).

Then *product gate*(f, f_1) is an element of *rational formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L13) · `OAI.RationalHitting.Formula.mul` · constructor of `OAI.RationalHitting.Formula`

## *variable*

Let n ∈ ℕ. Let f ∈ {0, …, n − 1}.

Then *variable*(f) is an element of *rational formula*(n).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L10) · `OAI.RationalHitting.Formula.var` · constructor of `OAI.RationalHitting.Formula`

## *rational encoding*

Let a ∈ ℚ.

By definition, *rational encoding*(a) = ([(*true* if the *numerator* of a < 0, and *false* otherwise)] ++ *number encoding*(*absolute value*(the *numerator* of a))) ++ *number encoding*(the *denominator* of a).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/RationalHitting.lean#L60) · `OAI.RationalHitting.encodeRat`

## Labels without a checked definition

- *bit symbol* `OAI.RationalHitting.tapeBit`: no reading yet (ValueError: the numeral 1 of a type that wraps around may be another number, which a reading does not write yet)
- *unary input* `OAI.RationalHitting.unaryInput`: no reading yet (ValueError: the numeral 2 of a type that wraps around may be another number, which a reading does not write yet)

## Labels

| Label | Lean constant |
|---|---|
| *absolute value* | `Int.natAbs` |
| *admissible* | `OAI.RationalHitting.Admissible` |
| *bit symbol* | `OAI.RationalHitting.tapeBit` |
| *blank-padded list* | `Turing.ListBlank.mk` |
| *canonical map* | `Algebra.algebraMap` |
| *common dimension* | `OAI.RationalHitting.Output.dimension` |
| *concatenated images* | `List.flatMap` |
| *constant* | `OAI.RationalHitting.Formula.const` |
| *constant list* | `List.replicate` |
| *denominator* | `Rat.den` |
| *differs from* | `bne` |
| *digits* | `Nat.digits` |
| *evaluates over matrices* | `OAI.RationalHitting.Evaluates` |
| *evaluates to* | `OAI.RationalHitting.Formula.Eval` |
| *false* | `Bool.false` |
| *halts with output* | `OAI.RationalHitting.OutputsWithin` |
| *head and right part* | `Turing.Tape.right₀` |
| *hitting list* | `OAI.RationalHitting.Hits` |
| *hitting list machine* | `OAI.RationalHitting.Machine` |
| *index list* | `List.finRange` |
| *initial tape configuration* | `Turing.TM0.init` |
| *inverse gate* | `OAI.RationalHitting.Formula.inv` |
| *invertible* | `IsUnit` |
| *length* | `List.length` |
| *list of matrix tuples* | `OAI.RationalHitting.Output` |
| *machine configuration* | `OAI.RationalHitting.Config` |
| *matrix* | `Matrix` |
| *matrix tuple* | `OAI.RationalHitting.Tuple` |
| *mk* | `OAI.RationalHitting.Output.mk` |
| *none* | `Option.none` |
| *nonzero* | `OAI.RationalHitting.Nonzero` |
| *number encoding* | `OAI.RationalHitting.encodeNat` |
| *numerator* | `Rat.num` |
| *optional application* | `Option.bind` |
| *output encoding* | `OAI.RationalHitting.encodeOutput` |
| *polynomial-time hitting lists* | `OAI.RationalHitting.MainStatement` |
| *product gate* | `OAI.RationalHitting.Formula.mul` |
| *rational encoding* | `OAI.RationalHitting.encodeRat` |
| *rational formula* | `OAI.RationalHitting.Formula` |
| *rational matrix* | `OAI.RationalHitting.Mat` |
| *ring* | `Ring` |
| *ring homomorphism* | `RingHom` |
| *run* | `OAI.RationalHitting.run` |
| *single-tape configuration* | `Turing.TM0.Cfg` |
| *single-tape machine* | `Turing.TM0.Machine` |
| *size* | `OAI.RationalHitting.Formula.size` |
| *some* | `Option.some` |
| *step* | `Turing.TM0.step` |
| *sum gate* | `OAI.RationalHitting.Formula.add` |
| *tape* | `Turing.TM0.Cfg.Tape` |
| *tape symbol* | `OAI.RationalHitting.Alphabet` |
| *true* | `Bool.true` |
| *tuple encoding* | `OAI.RationalHitting.encodeTuple` |
| *tuples* | `OAI.RationalHitting.Output.tuples` |
| *unary input* | `OAI.RationalHitting.unaryInput` |
| *variable* | `OAI.RationalHitting.Formula.var` |
