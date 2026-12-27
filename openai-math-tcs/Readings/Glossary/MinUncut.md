# Glossary · The Unique Games Conjecture and optimal approximation thresholds (result 102)

Definitions of the labels in [the MinUncut readings](../MinUncut.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *reduction*

Let reduce be a sequence of functions from *formula* to *graph with threshold*. Let M be an element of *Turing computation*(*input encoding*, *graph encoding*, ((p₁, p₂) ↦ reduce(p₁, p₂))).

Suppose that *stack alphabet*(the *underlying machine* of (the *machine data* of M), k) is *finite* for every element k of *stack index*(the *underlying machine* of (the *machine data* of M)).

Let time be a sequence of *polynomials* over ℕ. Let runtime be a function assigning to each K ∈ ℕ a function assigning to each *formula* φ an element of *output within time*(the *underlying machine* of (the *machine data* of M), (the list of *inverse*(*input alphabet bijection*(the *machine data* of M))(x) for the entries x of *input encoding*((K, φ))), *some*((the list of *inverse*(*output alphabet bijection*(the *machine data* of M))(y) for the entries y of *graph encoding*(reduce(K, φ)))), the value of time(K) at *length*(*formula encoding*(φ))). Let size be a sequence of *polynomials* over ℕ.

Suppose that for every K ∈ ℕ, (the *vertex count* of reduce(K, φ)) + *length*(*graph encoding*(reduce(K, φ))) ≤ (the value of size(K) at *length*(*formula encoding*(φ))) for every *formula* φ. Suppose that for every K ≥ 2, for every *formula* φ, if φ is *satisfiable*, then the *minimum uncut* of reduce(K, φ) ≤ *threshold*(reduce(K, φ)). Suppose that for every K ≥ 2, for every *formula* φ, if φ is not *satisfiable*, then K · *threshold*(reduce(K, φ)) < the *minimum uncut* of reduce(K, φ).

Together, these make the *reduction* whose *reduction map* is reduce, whose *machine* is M, whose *time bound* is time, whose *runtime certificate* is runtime and whose *size bound* is size.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L102) · `OAI.MinUncut.Reduction`

## *graph with threshold*

Let vertices ∈ ℕ. Let adjacent be a function from {0, …, vertices − 1} and {0, …, vertices − 1} to Bool.

Suppose that for all elements of {0, …, vertices − 1} u and v, adjacent(u, v) = adjacent(v, u). Suppose that adjacent(u, u) = *false* for every u ∈ {0, …, vertices − 1}.

Let threshold ∈ ℕ.

Suppose that 1 ≤ threshold.

Together, these make the *graph with threshold* whose *vertex count* is vertices, whose *adjacency entry* is adjacent and whose *threshold* is threshold.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L65) · `OAI.MinUncut.Output`

## *graph encoding*

Let G be a *graph with threshold*. Let N = *index list*(the *vertex count* of G).

By definition, *graph encoding*(G) = (*number code*(the *vertex count* of G) ++ *concatenated images*((u ↦ the list of *adjacency entry*(G, u, v) for the entries v of N), N)) ++ *number code*(*threshold*(G)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L87) · `OAI.MinUncut.Output.bits`

## *minimum uncut*

Let G be a *graph with threshold*.

By definition, the *minimum uncut* of G = *minimum*(*image*(*number of uncut edges*(G), *full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L81) · `OAI.MinUncut.Output.opt`

## *threshold*

*threshold* is a field of *graph with threshold*: the entry of *graph with threshold* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L70) · `OAI.MinUncut.Output.threshold` · field of `OAI.MinUncut.Output`

## *vertex count*

*vertex count* is a field of *graph with threshold*: the entry of *graph with threshold* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L66) · `OAI.MinUncut.Output.vertices` · field of `OAI.MinUncut.Output`

## *machine*

*machine* is a field of *reduction*: the entry of *reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L104) · `OAI.MinUncut.Reduction.machine` · field of `OAI.MinUncut.Reduction`

## *reduction mk*

*reduction mk* is the constructor of *reduction*: the entry of *reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L102) · `OAI.MinUncut.Reduction.mk` · constructor of `OAI.MinUncut.Reduction`

## *reduction map*

*reduction map* is a field of *reduction*: the entry of *reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L103) · `OAI.MinUncut.Reduction.reduce` · field of `OAI.MinUncut.Reduction`

## *runtime certificate*

*runtime certificate* is a field of *reduction*: the entry of *reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L107) · `OAI.MinUncut.Reduction.runtime` · field of `OAI.MinUncut.Reduction`

## *size bound*

*size bound* is a field of *reduction*: the entry of *reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L112) · `OAI.MinUncut.Reduction.size` · field of `OAI.MinUncut.Reduction`

## *time bound*

*time bound* is a field of *reduction*: the entry of *reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L106) · `OAI.MinUncut.Reduction.time` · field of `OAI.MinUncut.Reduction`

## *input encoding*

Let w be a pair in ℕ × *formula*.

By definition, *input encoding*(w) = *number code*((the first component of w)) ++ *formula encoding*((the second component of w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L95) · `OAI.MinUncut.inputBits`

## *formula encoding*

Let φ be a *formula*.

By definition, *formula encoding*(φ) = *clause list encoding*(*clauses*(φ)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L56) · `OAI.MinUncutGames.BinaryEncoding.formulaBits`

## *formula*

Let clauses be a list of *clauses*.

Together, these make the *formula* whose *clauses* are clauses.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L29) · `OAI.MinUncutGames.BinaryFormula.Formula`

## *satisfiable*

Let F be a *formula*.

By definition, F is *satisfiable* if and only if the following holds.

There is a sequence assignment of Booleans, depending only on F, with the following property.

Let clause ∈ *clauses*(F).

Then *clause value*(clause, assignment) = *true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L32) · `OAI.MinUncutGames.BinaryFormula.Formula.Satisfiable`

## *adjacency entry*

*adjacency entry* is a field of *graph with threshold*: the entry of *graph with threshold* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L67) · `OAI.MinUncut.Output.adjacent` · field of `OAI.MinUncut.Output`

## *output mk*

*output mk* is the constructor of *graph with threshold*: the entry of *graph with threshold* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L65) · `OAI.MinUncut.Output.mk` · constructor of `OAI.MinUncut.Output`

## *number of uncut edges*

Let G be a *graph with threshold*. Let cut be a function from {0, …, (the *vertex count* of G) − 1} to Bool.

By definition, *number of uncut edges*(G, cut) = (the number of pairs uv in {0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1} such that (the first component of uv) < (the second component of uv) and *adjacency entry*(G, (the first component of uv), (the second component of uv)) = *true* and cut((the first component of uv)) = cut((the second component of uv))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L75) · `OAI.MinUncut.Output.uncut`

## *clause list encoding*

All of the following hold:
- *clause list encoding*([]) = [*false*].
- Let clause be a *clause*. Let clauses be a list of *clauses*. Then *clause list encoding*(*list with head*(clause, clauses)) = *list with head*(*true*, *clause encoding*(clause) ++ *clause list encoding*(clauses)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L52) · `OAI.MinUncutGames.BinaryEncoding.clausesBits`

## *number code*

Let name ∈ ℕ.

By definition, *number code*(name) = *framed code*(the *binary digits* of name).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L44) · `OAI.MinUncutGames.BinaryEncoding.nameBits`

## *clause*

By definition, *clauses* are elements of *fixed-length list*(*literal*, 3).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L24) · `OAI.MinUncutGames.BinaryFormula.Clause`

## *clause value*

Let clause be a *clause*. Let assignment be a sequence of Booleans.

By definition, *clause value*(clause, assignment) = *literal value*(*entry*(clause, 0), assignment) ∨ *literal value*(*entry*(clause, 1), assignment) ∨ *literal value*(*entry*(clause, 2), assignment).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L26) · `OAI.MinUncutGames.BinaryFormula.Clause.eval`

## *clauses*

*clauses* is a field of *formula*: the entry of *formula* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L30) · `OAI.MinUncutGames.BinaryFormula.Formula.clauses` · field of `OAI.MinUncutGames.BinaryFormula.Formula`

## *formula mk*

*formula mk* is the constructor of *formula*: the entry of *formula* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L29) · `OAI.MinUncutGames.BinaryFormula.Formula.mk` · constructor of `OAI.MinUncutGames.BinaryFormula.Formula`

## *clause encoding*

Let clause be a *clause*.

By definition, *clause encoding*(clause) = (*literal encoding*(*entry*(clause, 0)) ++ *literal encoding*(*entry*(clause, 1))) ++ *literal encoding*(*entry*(clause, 2)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L49) · `OAI.MinUncutGames.BinaryEncoding.clauseBits`

## *framed code*

All of the following hold:
- *framed code*([]) = [*false*].
- Let b be a Boolean. Let bits be a list of Booleans. Then *framed code*(*list with head*(b, bits)) = *list with head*(*true*, *list with head*(b, *framed code*(bits))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L40) · `OAI.MinUncutGames.BinaryEncoding.frame`

## *literal*

Let name ∈ ℕ. Let positive be a Boolean.

Together, these make the *literal* whose *variable index* is name and whose *positivity flag* is positive.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L16) · `OAI.MinUncutGames.BinaryFormula.Literal`

## *literal value*

Let ℓ be a *literal*. Let assignment be a sequence of Booleans.

By definition, *literal value*(ℓ, assignment) = (assignment(*variable index*(ℓ)) if *positivity flag*(ℓ) = *true*, and ¬assignment(*variable index*(ℓ)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L21) · `OAI.MinUncutGames.BinaryFormula.Literal.eval`

## *literal encoding*

Let ℓ be a *literal*.

By definition, *literal encoding*(ℓ) = *list with head*(*positivity flag*(ℓ), *number code*(*variable index*(ℓ))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L46) · `OAI.MinUncutGames.BinaryEncoding.literalBits`

## *literal mk*

*literal mk* is the constructor of *literal*: the entry of *literal* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L16) · `OAI.MinUncutGames.BinaryFormula.Literal.mk` · constructor of `OAI.MinUncutGames.BinaryFormula.Literal`

## *variable index*

*variable index* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L17) · `OAI.MinUncutGames.BinaryFormula.Literal.name` · field of `OAI.MinUncutGames.BinaryFormula.Literal`

## *positivity flag*

*positivity flag* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/MinUncut.lean#L18) · `OAI.MinUncutGames.BinaryFormula.Literal.positive` · field of `OAI.MinUncutGames.BinaryFormula.Literal`

## Labels

| Label | Lean constant |
|---|---|
| *Turing computation* | `Turing.TM2Computable` |
| *adjacency entry* | `OAI.MinUncut.Output.adjacent` |
| *binary digits* | `Nat.bits` |
| *clause* | `OAI.MinUncutGames.BinaryFormula.Clause` |
| *clause encoding* | `OAI.MinUncutGames.BinaryEncoding.clauseBits` |
| *clause list encoding* | `OAI.MinUncutGames.BinaryEncoding.clausesBits` |
| *clause value* | `OAI.MinUncutGames.BinaryFormula.Clause.eval` |
| *clauses* | `OAI.MinUncutGames.BinaryFormula.Formula.clauses` |
| *concatenated images* | `List.flatMap` |
| *entry* | `GetElem.getElem` |
| *false* | `Bool.false` |
| *finite* | `Finite` |
| *fixed-length list* | `Vector` |
| *formula* | `OAI.MinUncutGames.BinaryFormula.Formula` |
| *formula encoding* | `OAI.MinUncutGames.BinaryEncoding.formulaBits` |
| *formula mk* | `OAI.MinUncutGames.BinaryFormula.Formula.mk` |
| *framed code* | `OAI.MinUncutGames.BinaryEncoding.frame` |
| *full set* | `Finset.univ` |
| *graph encoding* | `OAI.MinUncut.Output.bits` |
| *graph with threshold* | `OAI.MinUncut.Output` |
| *image* | `Finset.image` |
| *index list* | `List.finRange` |
| *input alphabet bijection* | `Turing.TM2ComputableAux.inputAlphabet` |
| *input encoding* | `OAI.MinUncut.inputBits` |
| *inverse* | `Equiv.symm` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *literal* | `OAI.MinUncutGames.BinaryFormula.Literal` |
| *literal encoding* | `OAI.MinUncutGames.BinaryEncoding.literalBits` |
| *literal mk* | `OAI.MinUncutGames.BinaryFormula.Literal.mk` |
| *literal value* | `OAI.MinUncutGames.BinaryFormula.Literal.eval` |
| *machine* | `OAI.MinUncut.Reduction.machine` |
| *machine data* | `Turing.TM2Computable.toTM2ComputableAux` |
| *minimum* | `Finset.min'` |
| *minimum uncut* | `OAI.MinUncut.Output.opt` |
| *number code* | `OAI.MinUncutGames.BinaryEncoding.nameBits` |
| *number of uncut edges* | `OAI.MinUncut.Output.uncut` |
| *output alphabet bijection* | `Turing.TM2ComputableAux.outputAlphabet` |
| *output mk* | `OAI.MinUncut.Output.mk` |
| *output within time* | `Turing.TM2OutputsInTime` |
| *polynomial* | `Polynomial` |
| *positivity flag* | `OAI.MinUncutGames.BinaryFormula.Literal.positive` |
| *reduction* | `OAI.MinUncut.Reduction` |
| *reduction map* | `OAI.MinUncut.Reduction.reduce` |
| *reduction mk* | `OAI.MinUncut.Reduction.mk` |
| *runtime certificate* | `OAI.MinUncut.Reduction.runtime` |
| *satisfiable* | `OAI.MinUncutGames.BinaryFormula.Formula.Satisfiable` |
| *size bound* | `OAI.MinUncut.Reduction.size` |
| *some* | `Option.some` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *threshold* | `OAI.MinUncut.Output.threshold` |
| *time bound* | `OAI.MinUncut.Reduction.time` |
| *true* | `Bool.true` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *variable index* | `OAI.MinUncutGames.BinaryFormula.Literal.name` |
| *vertex count* | `OAI.MinUncut.Output.vertices` |
