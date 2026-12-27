# Glossary · The Unique Games Conjecture and optimal approximation thresholds (result 102)

Definitions of the labels in [the OptimalMaxCut readings](../OptimalMaxCut.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *gap reduction*

Let α ∈ ℝ. Let yesBound and noBound be rational numbers.

Suppose that 0 < yesBound. Suppose that 0 ≤ noBound. Suppose that *real value*(noBound) < α · *real value*(yesBound).

Let construct be a function from lists of Booleans to *scaled graph*. Let computation be an element of *polynomial-time Turing computation*(*identity*, *scaled graph encoding*, construct).

Suppose that *stack alphabet*(the *underlying machine* of (the *computation data* of computation), k) is *finite* for every element k of *stack index*(the *underlying machine* of (the *computation data* of computation)). Suppose that for every list w of Booleans, if w is *in binary 3 SAT*, then in ℝ, *real value*(yesBound) ≤ (the *maximum cut size* of (the *underlying graph* of construct(w))) / *scale*(construct(w)). Suppose that for every list w of Booleans, if w is not *in binary 3 SAT*, then in ℝ, (the *maximum cut size* of (the *underlying graph* of construct(w))) / *scale*(construct(w)) ≤ *real value*(noBound).

Together, these make the element of *gap reduction*(α) whose *completeness bound* is yesBound, whose *soundness bound* is noBound, whose *reduction map* is construct and whose *reduction computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L131) · `OAI.OptimalMaxCut.GapReduction`

## *Goemans-Williamson constant*

By definition, *Goemans-Williamson constant* = the *infimum* of (the image of the interval [−1, 1) under (ρ ↦ 2 · *arccos*(ρ) / (*π* · (1 − ρ)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L90) · `OAI.OptimalMaxCut.alphaGW`

## *reduction computation*

*reduction computation* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L140) · `OAI.OptimalMaxCut.GapReduction.computation` · field of `OAI.OptimalMaxCut.GapReduction`

## *reduction map*

*reduction map* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L139) · `OAI.OptimalMaxCut.GapReduction.construct` · field of `OAI.OptimalMaxCut.GapReduction`

## *gap reduction mk*

*gap reduction mk* is the constructor of *gap reduction*: the entry of *gap reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L133) · `OAI.OptimalMaxCut.GapReduction.mk` · constructor of `OAI.OptimalMaxCut.GapReduction`

## *soundness bound*

*soundness bound* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L135) · `OAI.OptimalMaxCut.GapReduction.noBound` · field of `OAI.OptimalMaxCut.GapReduction`

## *completeness bound*

*completeness bound* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L134) · `OAI.OptimalMaxCut.GapReduction.yesBound` · field of `OAI.OptimalMaxCut.GapReduction`

## *maximum cut size*

Let G be an *unweighted graph*.

By definition, the *maximum cut size* of G = (the maximum of *identity*(x) over all x ∈ *image*(*cut size*(G), *full set*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L112) · `OAI.OptimalMaxCut.Graph.maxCut`

## *scaled graph*

Let graph be an *unweighted graph*. Let scale ∈ ℕ.

Suppose that 0 < scale.

Together, these make the *scaled graph* whose *underlying graph* is graph and whose *scale* is scale.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L116) · `OAI.OptimalMaxCut.ScaledGraph`

## *scaled graph encoding*

Let G be a *scaled graph*. Let V be the *vertex count* of (the *underlying graph* of G). Let K = *index list*(V).

By definition, *scaled graph encoding*(G) = (*number code*(V) ++ *number code*(*scale*(G))) ++ *concatenated images*((u ↦ the list of *adjacency entry*(the *underlying graph* of G, u, v) for the entries v of K), K).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L123) · `OAI.OptimalMaxCut.ScaledGraph.bits`

## *underlying graph*

*underlying graph* is a field of *scaled graph*: the entry of *scaled graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L119) · `OAI.OptimalMaxCut.ScaledGraph.graph` · field of `OAI.OptimalMaxCut.ScaledGraph`

## *scale*

*scale* is a field of *scaled graph*: the entry of *scaled graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L120) · `OAI.OptimalMaxCut.ScaledGraph.scale` · field of `OAI.OptimalMaxCut.ScaledGraph`

## *in binary 3 SAT*

Let w be a list of Booleans.

By definition, w is *in binary 3 SAT* if and only if the following holds.

There is a *formula* φ such that *decoded formula*(w) = *some*(φ) and φ is *satisfiable*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L95) · `OAI.OptimalMaxCut.binary3SAT`

## *decoded formula*

Let w be a list of Booleans.

Then *decoded formula*(w) = *bind*(*parsed clause list*(*length*(w) + 1, w), (p ↦ ((*some*((the *formula* whose *clauses* are clauses)) if rest = [], and *none* otherwise), where p = (clauses, rest)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L80) · `OAI.MaxCutGames.BinaryEncoding.decodeFormula`

## *number code*

Let name ∈ ℕ.

By definition, *number code*(name) = *framed code*(the *binary digits* of name).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L50) · `OAI.MaxCutGames.BinaryEncoding.nameBits`

## *formula*

Let clauses be a list of *clauses*.

Together, these make the *formula* whose *clauses* are clauses.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L20) · `OAI.MaxCutGames.BinaryFormula.Formula`

## *satisfiable*

Let F be a *formula*.

By definition, F is *satisfiable* if and only if the following holds.

There is a sequence assignment of Booleans, depending only on F, with the following property.

Let clause ∈ *clauses*(F).

Then *clause value*(clause, assignment) = *Boolean true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L25) · `OAI.MaxCutGames.BinaryFormula.Formula.Satisfiable`

## *unweighted graph*

Let vertices ∈ ℕ. Let adj be a function from {0, …, vertices − 1} and {0, …, vertices − 1} to Bool.

Suppose that for all elements of {0, …, vertices − 1} u and v, adj(u, v) = adj(v, u). Suppose that adj(u, u) = *Boolean false* for every u ∈ {0, …, vertices − 1}.

Together, these make the *unweighted graph* whose *vertex count* is vertices and whose *adjacency entry* is adj.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L100) · `OAI.OptimalMaxCut.Graph`

## *adjacency entry*

*adjacency entry* is a field of *unweighted graph*: the entry of *unweighted graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L103) · `OAI.OptimalMaxCut.Graph.adj` · field of `OAI.OptimalMaxCut.Graph`

## *cut size*

Let G be an *unweighted graph*. Let cut be a function from {0, …, (the *vertex count* of G) − 1} to Bool.

By definition, *cut size*(G, cut) = (the sum of (the sum of (1 if u < v and *adjacency entry*(G, u, v) = *Boolean true* and cut(u) ≠ cut(v), and 0 otherwise) over all v ∈ {0, …, (the *vertex count* of G) − 1}) over all u ∈ {0, …, (the *vertex count* of G) − 1}).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L107) · `OAI.OptimalMaxCut.Graph.cutSize`

## *vertex count*

*vertex count* is a field of *unweighted graph*: the entry of *unweighted graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L102) · `OAI.OptimalMaxCut.Graph.vertices` · field of `OAI.OptimalMaxCut.Graph`

## *scaled graph mk*

*scaled graph mk* is the constructor of *scaled graph*: the entry of *scaled graph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L118) · `OAI.OptimalMaxCut.ScaledGraph.mk` · constructor of `OAI.OptimalMaxCut.ScaledGraph`

## *framed code*

All of the following hold:
- *framed code*([]) = [*Boolean false*].
- Let b be a Boolean. Let bits be a list of Booleans. Then *framed code*(*list with head*(b, bits)) = *list with head*(*Boolean true*, *list with head*(b, *framed code*(bits))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L38) · `OAI.MaxCutGames.BinaryEncoding.frame`

## *parsed clause list*

All of the following hold:
- *parsed clause list*(0, l) = *none* for every list l of Booleans.
- Let n ∈ ℕ. Let rest be a list of Booleans. Then *parsed clause list*(n + 1, *list with head*(*Boolean false*, rest)) = *some*(([], rest)).
- Let fuel ∈ ℕ. Let w be a list of Booleans. Then *parsed clause list*(fuel + 1, *list with head*(*Boolean true*, w)) = *bind*(*parsed clause*(w), (p ↦ (*bind*(*parsed clause list*(fuel, w_1), (p_1 ↦ (*returned value*((*list with head*(clause, clauses), rest)), where p_1 = (clauses, rest)))), where p = (clause, w_1)))).
- *parsed clause list*(n + 1, []) = *none* for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L70) · `OAI.MaxCutGames.BinaryEncoding.parseClauses`

## *clause*

By definition, *clauses* are elements of *fixed-length list*(*literal*, 3).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L15) · `OAI.MaxCutGames.BinaryFormula.Clause`

## *clause value*

Let clause be a *clause*. Let assignment be a sequence of Booleans.

By definition, *clause value*(clause, assignment) = *literal value*(*entry*(clause, 0), assignment) ∨ *literal value*(*entry*(clause, 1), assignment) ∨ *literal value*(*entry*(clause, 2), assignment).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L17) · `OAI.MaxCutGames.BinaryFormula.Clause.eval`

## *clauses*

*clauses* is a field of *formula*: the entry of *formula* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L23) · `OAI.MaxCutGames.BinaryFormula.Formula.clauses` · field of `OAI.MaxCutGames.BinaryFormula.Formula`

## *formula mk*

*formula mk* is the constructor of *formula*: the entry of *formula* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L22) · `OAI.MaxCutGames.BinaryFormula.Formula.mk` · constructor of `OAI.MaxCutGames.BinaryFormula.Formula`

## *graph mk*

*graph mk* is the constructor of *unweighted graph*: the entry of *unweighted graph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L101) · `OAI.OptimalMaxCut.Graph.mk` · constructor of `OAI.OptimalMaxCut.Graph`

## *parsed clause*

Let w be a list of Booleans.

Then *parsed clause*(w) = *bind*(*parsed literal*(w), (p ↦ (*bind*(*parsed literal*(rest), (p_1 ↦ (*bind*(*parsed literal*(rest_1), (p_2 ↦ (*returned value*((*fixed-length list from array*(*array*([c, c_1, c_2])), rest_2)), where p_2 = (c_2, rest_2)))), where p_1 = (c_1, rest_1)))), where p = (c, rest)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L64) · `OAI.MaxCutGames.BinaryEncoding.parseClause`

## *literal*

Let name ∈ ℕ. Let positive be a Boolean.

Together, these make the *literal* whose *variable index* is name and whose *positivity flag* is positive.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L7) · `OAI.MaxCutGames.BinaryFormula.Literal`

## *literal value*

Let ℓ be a *literal*. Let assignment be a sequence of Booleans.

By definition, *literal value*(ℓ, assignment) = (assignment(*variable index*(ℓ)) if *positivity flag*(ℓ) = *Boolean true*, and ¬assignment(*variable index*(ℓ)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L12) · `OAI.MaxCutGames.BinaryFormula.Literal.eval`

## *parsed literal*

All of the following hold:
- Let sign be a Boolean. Let w be a list of Booleans. Then *parsed literal*(*list with head*(sign, w)) = *bind*(*parsed number*(w), (p ↦ (*returned value*(((the *literal* whose *variable index* is name and whose *positivity flag* is sign), rest)), where p = (name, rest)))).
- *parsed literal*([]) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L58) · `OAI.MaxCutGames.BinaryEncoding.parseLiteral`

## *literal mk*

*literal mk* is the constructor of *literal*: the entry of *literal* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L7) · `OAI.MaxCutGames.BinaryFormula.Literal.mk` · constructor of `OAI.MaxCutGames.BinaryFormula.Literal`

## *variable index*

*variable index* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L8) · `OAI.MaxCutGames.BinaryFormula.Literal.name` · field of `OAI.MaxCutGames.BinaryFormula.Literal`

## *positivity flag*

*positivity flag* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L9) · `OAI.MaxCutGames.BinaryFormula.Literal.positive` · field of `OAI.MaxCutGames.BinaryFormula.Literal`

## *parsed number*

Let w be a list of Booleans.

Then *parsed number*(w) = *bind*(*parsed framed code*(w), (p ↦ ((*some*((*binary value*(bits), trailing)) if bits = the *binary digits* of *binary value*(bits), and *none* otherwise), where p = (bits, trailing)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L52) · `OAI.MaxCutGames.BinaryEncoding.parseName`

## *binary value*

All of the following hold:
- *binary value*([]) = 0.
- Let b be a Boolean. Let bits be a list of Booleans. Then *binary value*(*list with head*(b, bits)) = *bit appended to*(b, *binary value*(bits)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L34) · `OAI.MaxCutGames.BinaryEncoding.bitsValue`

## *parsed framed code*

All of the following hold:
- *parsed framed code*(*list with head*(*Boolean false*, rest)) = *some*(([], rest)) for every list rest of Booleans.
- Let b be a Boolean. Let rest be a list of Booleans. Then *parsed framed code*(*list with head*(*Boolean true*, *list with head*(b, rest))) = *bind*(*parsed framed code*(rest), (p ↦ (*returned value*((*list with head*(b, bits), trailing)), where p = (bits, trailing)))).
- Let l be a list of Booleans. Suppose that for every list l_1 of Booleans, if l = *list with head*(*Boolean false*, l_1), then *false* holds. Suppose that for every Boolean b, for every list l_1 of Booleans, if l = *list with head*(*Boolean true*, *list with head*(b, l_1)), then *false* holds. Then *parsed framed code*(l) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OptimalMaxCut.lean#L43) · `OAI.MaxCutGames.BinaryEncoding.parseFrame`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *Goemans-Williamson constant* | `OAI.OptimalMaxCut.alphaGW` |
| *adjacency entry* | `OAI.OptimalMaxCut.Graph.adj` |
| *arccos* | `Real.arccos` |
| *array* | `List.toArray` |
| *binary digits* | `Nat.bits` |
| *binary value* | `OAI.MaxCutGames.BinaryEncoding.bitsValue` |
| *bind* | `Bind.bind` |
| *bit appended to* | `Nat.bit` |
| *clause* | `OAI.MaxCutGames.BinaryFormula.Clause` |
| *clause value* | `OAI.MaxCutGames.BinaryFormula.Clause.eval` |
| *clauses* | `OAI.MaxCutGames.BinaryFormula.Formula.clauses` |
| *completeness bound* | `OAI.OptimalMaxCut.GapReduction.yesBound` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *cut size* | `OAI.OptimalMaxCut.Graph.cutSize` |
| *decoded formula* | `OAI.MaxCutGames.BinaryEncoding.decodeFormula` |
| *entry* | `GetElem.getElem` |
| *false* | `False` |
| *finite* | `Finite` |
| *fixed-length list* | `Vector` |
| *fixed-length list from array* | `Vector.mk` |
| *formula* | `OAI.MaxCutGames.BinaryFormula.Formula` |
| *formula mk* | `OAI.MaxCutGames.BinaryFormula.Formula.mk` |
| *framed code* | `OAI.MaxCutGames.BinaryEncoding.frame` |
| *full set* | `Finset.univ` |
| *gap reduction* | `OAI.OptimalMaxCut.GapReduction` |
| *gap reduction mk* | `OAI.OptimalMaxCut.GapReduction.mk` |
| *graph mk* | `OAI.OptimalMaxCut.Graph.mk` |
| *identity* | `id` |
| *image* | `Finset.image` |
| *in binary 3 SAT* | `OAI.OptimalMaxCut.binary3SAT` |
| *index list* | `List.finRange` |
| *infimum* | `InfSet.sInf` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *literal* | `OAI.MaxCutGames.BinaryFormula.Literal` |
| *literal mk* | `OAI.MaxCutGames.BinaryFormula.Literal.mk` |
| *literal value* | `OAI.MaxCutGames.BinaryFormula.Literal.eval` |
| *maximum cut size* | `OAI.OptimalMaxCut.Graph.maxCut` |
| *none* | `Option.none` |
| *number code* | `OAI.MaxCutGames.BinaryEncoding.nameBits` |
| *parsed clause* | `OAI.MaxCutGames.BinaryEncoding.parseClause` |
| *parsed clause list* | `OAI.MaxCutGames.BinaryEncoding.parseClauses` |
| *parsed framed code* | `OAI.MaxCutGames.BinaryEncoding.parseFrame` |
| *parsed literal* | `OAI.MaxCutGames.BinaryEncoding.parseLiteral` |
| *parsed number* | `OAI.MaxCutGames.BinaryEncoding.parseName` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *positivity flag* | `OAI.MaxCutGames.BinaryFormula.Literal.positive` |
| *real value* | `Rat.cast` |
| *reduction computation* | `OAI.OptimalMaxCut.GapReduction.computation` |
| *reduction map* | `OAI.OptimalMaxCut.GapReduction.construct` |
| *returned value* | `Pure.pure` |
| *satisfiable* | `OAI.MaxCutGames.BinaryFormula.Formula.Satisfiable` |
| *scale* | `OAI.OptimalMaxCut.ScaledGraph.scale` |
| *scaled graph* | `OAI.OptimalMaxCut.ScaledGraph` |
| *scaled graph encoding* | `OAI.OptimalMaxCut.ScaledGraph.bits` |
| *scaled graph mk* | `OAI.OptimalMaxCut.ScaledGraph.mk` |
| *some* | `Option.some` |
| *soundness bound* | `OAI.OptimalMaxCut.GapReduction.noBound` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *underlying graph* | `OAI.OptimalMaxCut.ScaledGraph.graph` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *unweighted graph* | `OAI.OptimalMaxCut.Graph` |
| *variable index* | `OAI.MaxCutGames.BinaryFormula.Literal.name` |
| *vertex count* | `OAI.OptimalMaxCut.Graph.vertices` |
| *π* | `Real.pi` |
