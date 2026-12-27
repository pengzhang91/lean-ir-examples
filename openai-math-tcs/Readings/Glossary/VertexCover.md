# Glossary · The Unique Games Conjecture and optimal approximation thresholds (result 102)

Definitions of the labels in [the VertexCover readings](../VertexCover.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *approximation algorithm*

Let α ∈ ℝ. Let run be a function from *explicit graph* to lists of natural numbers. Let computation be an element of *polynomial-time Turing computation*(*explicit graph encoding*, *number list encoding*, run).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*. Suppose that run(G) is *duplicate-free* for every *explicit graph* G. Suppose that for every *explicit graph* G, v < the *vertex count* of G for every v ∈ run(G). Suppose that for every *explicit graph* G, for every e ∈ *edges*(G), ↑(the first component of e) ∈ run(G) or ↑(the second component of e) ∈ run(G). Suppose that ↑*length*(run(G)) ≤ α · ↑(the *vertex cover number* of G) for every *explicit graph* G.

Together, these make the element of *approximation algorithm*(α) whose *cover map* is run and whose *computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L129) · `OAI.VertexCover.Approximation`

## *decision procedure for 3 SAT*

Let run be a function from lists of Booleans to Bool. Let computation be an element of *polynomial-time Turing computation*(*identity*, (b ↦ [b]), run).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*. Suppose that for every list w of Booleans, run(w) = *Boolean true* if and only if w is *in binary 3 SAT*.

Together, these make the *decision procedure for 3 SAT* whose *decision map* is run and whose *decision computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L138) · `OAI.VertexCover.ThreeSATDecision`

## *gap reduction*

Let m ∈ ℕ. Let construct be a function from lists of Booleans to *explicit graph*. Let computation be an element of *polynomial-time Turing computation*(*identity*, *explicit graph encoding*, construct).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*. Suppose that for every list w of Booleans, if w is *in binary 3 SAT*, then in ℝ, the *vertex cover number* of construct(w) < (1 / 2 + 1 / m) · (the *vertex count* of construct(w)). Suppose that for every list w of Booleans, if w is not *in binary 3 SAT*, then in ℝ, (1 − 1 / m) · (the *vertex count* of construct(w)) < the *vertex cover number* of construct(w).

Together, these make the element of *gap reduction*(m) whose *reduction map* is construct and whose *reduction computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L114) · `OAI.VertexCover.GapReduction`

## *computation*

*computation* is a field of *approximation algorithm*: the entry of *approximation algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L131) · `OAI.VertexCover.Approximation.computation` · field of `OAI.VertexCover.Approximation`

## *approximation mk*

*approximation mk* is the constructor of *approximation algorithm*: the entry of *approximation algorithm* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L129) · `OAI.VertexCover.Approximation.mk` · constructor of `OAI.VertexCover.Approximation`

## *cover map*

*cover map* is a field of *approximation algorithm*: the entry of *approximation algorithm* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L130) · `OAI.VertexCover.Approximation.run` · field of `OAI.VertexCover.Approximation`

## *explicit graph*

Let n ∈ ℕ. Let edges be a list of pairs in {0, …, n − 1} × {0, …, n − 1}.

Suppose that (the first component of e) < (the second component of e) for every e ∈ edges. Suppose that edges is *duplicate-free*.

Together, these make the *explicit graph* whose *vertex count* is n and whose *edges* are edges.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L87) · `OAI.VertexCover.ExplicitGraph`

## *explicit graph encoding*

Let G be an *explicit graph*. Let names = (([the *vertex count* of G] ++ [0, 1, …, (the *vertex count* of G) − 1]) ++ [*length*(*edges*(G))]) ++ *concatenated images*((e ∈ ({0, …, (the *vertex count* of G) − 1} × {0, …, (the *vertex count* of G) − 1}) ↦ [(↑(the first component of e) : ℕ), (↑(the second component of e) : ℕ)]), *edges*(G)).

Then *explicit graph encoding*(G) = *concatenated images*(*number code*, names).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L105) · `OAI.VertexCover.ExplicitGraph.bits`

## *vertex cover number*

Let G be an *explicit graph*.

By definition, the *vertex cover number* of G = *least witness*(*feasibility proof*(G)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L101) · `OAI.VertexCover.ExplicitGraph.coverNumber`

## *edges*

*edges* is a field of *explicit graph*: the entry of *explicit graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L89) · `OAI.VertexCover.ExplicitGraph.edges` · field of `OAI.VertexCover.ExplicitGraph`

## *vertex count*

*vertex count* is a field of *explicit graph*: the entry of *explicit graph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L88) · `OAI.VertexCover.ExplicitGraph.n` · field of `OAI.VertexCover.ExplicitGraph`

## *has finite stack alphabets*

Let M be a *multi-stack Turing machine*.

By definition, M *has finite stack alphabets* if and only if the following holds.

Let k be an element of *stack index*(M).

Then *stack alphabet*(M, k) is *finite*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L112) · `OAI.VertexCover.FiniteAlphabet`

## *reduction computation*

*reduction computation* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L116) · `OAI.VertexCover.GapReduction.computation` · field of `OAI.VertexCover.GapReduction`

## *reduction map*

*reduction map* is a field of *gap reduction*: the entry of *gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L115) · `OAI.VertexCover.GapReduction.construct` · field of `OAI.VertexCover.GapReduction`

## *gap reduction mk*

*gap reduction mk* is the constructor of *gap reduction*: the entry of *gap reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L114) · `OAI.VertexCover.GapReduction.mk` · constructor of `OAI.VertexCover.GapReduction`

## *in binary 3 SAT*

Let w be a list of Booleans.

By definition, w is *in binary 3 SAT* if and only if the following holds.

There is a *formula* φ such that *decoded formula*(w) = *some*(φ) and φ is *satisfiable*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L83) · `OAI.VertexCover.ThreeSAT`

## *decision computation*

*decision computation* is a field of *decision procedure for 3 SAT*: the entry of *decision procedure for 3 SAT* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L140) · `OAI.VertexCover.ThreeSATDecision.computation` · field of `OAI.VertexCover.ThreeSATDecision`

## *three SAT decision mk*

*three SAT decision mk* is the constructor of *decision procedure for 3 SAT*: the entry of *decision procedure for 3 SAT* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L138) · `OAI.VertexCover.ThreeSATDecision.mk` · constructor of `OAI.VertexCover.ThreeSATDecision`

## *decision map*

*decision map* is a field of *decision procedure for 3 SAT*: the entry of *decision procedure for 3 SAT* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L139) · `OAI.VertexCover.ThreeSATDecision.run` · field of `OAI.VertexCover.ThreeSATDecision`

## *number list encoding*

Let L be a list of natural numbers.

By definition, *number list encoding*(L) = *concatenated images*(*number code*, *list with head*(*length*(L), L)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L126) · `OAI.VertexCover.natListBits`

## *decoded formula*

Let w be a list of Booleans.

Then *decoded formula*(w) = *bind*(*parsed clause list*(*length*(w) + 1, w), (p ↦ ((*some*((the *formula* whose *clauses* are clauses)) if rest = [], and *none* otherwise), where p = (clauses, rest)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L75) · `OAI.UniqueGames.BinaryEncoding.decodeFormula`

## *number code*

Let name ∈ ℕ.

By definition, *number code*(name) = *framed code*(the *binary digits* of name).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L47) · `OAI.UniqueGames.BinaryEncoding.nameBits`

## *formula*

Let clauses be a list of *clauses*.

Together, these make the *formula* whose *clauses* are clauses.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L20) · `OAI.UniqueGames.BinaryFormula.Formula`

## *satisfiable*

Let F be a *formula*.

By definition, F is *satisfiable* if and only if the following holds.

There is a sequence assignment of Booleans, depending only on F, with the following property.

Let clause ∈ *clauses*(F).

Then *clause value*(clause, assignment) = *Boolean true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L23) · `OAI.UniqueGames.BinaryFormula.Formula.Satisfiable`

## *explicit graph mk*

*explicit graph mk* is the constructor of *explicit graph*: the entry of *explicit graph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L87) · `OAI.VertexCover.ExplicitGraph.mk` · constructor of `OAI.VertexCover.ExplicitGraph`

## *framed code*

All of the following hold:
- *framed code*([]) = [*Boolean false*].
- Let b be a Boolean. Let bits be a list of Booleans. Then *framed code*(*list with head*(b, bits)) = *list with head*(*Boolean true*, *list with head*(b, *framed code*(bits))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L36) · `OAI.UniqueGames.BinaryEncoding.frame`

## *parsed clause list*

All of the following hold:
- *parsed clause list*(0, l) = *none* for every list l of Booleans.
- Let x ∈ ℕ. Let rest be a list of Booleans. Then *parsed clause list*(x + 1, *list with head*(*Boolean false*, rest)) = *some*(([], rest)).
- Let fuel ∈ ℕ. Let w be a list of Booleans. Then *parsed clause list*(fuel + 1, *list with head*(*Boolean true*, w)) = *bind*(*parsed clause*(w), (p ↦ (*bind*(*parsed clause list*(fuel, w_1), (p_1 ↦ (*returned value*((*list with head*(clause, clauses), rest)), where p_1 = (clauses, rest)))), where p = (clause, w_1)))).
- *parsed clause list*(n + 1, []) = *none* for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L66) · `OAI.UniqueGames.BinaryEncoding.parseClauses`

## *clause*

By definition, *clauses* are elements of *fixed-length list*(*literal*, 3).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L15) · `OAI.UniqueGames.BinaryFormula.Clause`

## *clause value*

Let clause be a *clause*. Let assignment be a sequence of Booleans.

By definition, *clause value*(clause, assignment) = *literal value*(*entry*(clause, 0), assignment) ∨ *literal value*(*entry*(clause, 1), assignment) ∨ *literal value*(*entry*(clause, 2), assignment).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L17) · `OAI.UniqueGames.BinaryFormula.Clause.eval`

## *clauses*

*clauses* is a field of *formula*: the entry of *formula* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L21) · `OAI.UniqueGames.BinaryFormula.Formula.clauses` · field of `OAI.UniqueGames.BinaryFormula.Formula`

## *formula mk*

*formula mk* is the constructor of *formula*: the entry of *formula* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L20) · `OAI.UniqueGames.BinaryFormula.Formula.mk` · constructor of `OAI.UniqueGames.BinaryFormula.Formula`

## *parsed clause*

Let w be a list of Booleans.

Then *parsed clause*(w) = *bind*(*parsed literal*(w), (p ↦ (*bind*(*parsed literal*(rest), (p_1 ↦ (*bind*(*parsed literal*(rest_1), (p_2 ↦ (*returned value*((*fixed-length list from array*(*array*([c, c_1, c_2])), rest_2)), where p_2 = (c_2, rest_2)))), where p_1 = (c_1, rest_1)))), where p = (c, rest)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L60) · `OAI.UniqueGames.BinaryEncoding.parseClause`

## *literal*

Let name ∈ ℕ. Let positive be a Boolean.

Together, these make the *literal* whose *variable index* is name and whose *positivity flag* is positive.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L7) · `OAI.UniqueGames.BinaryFormula.Literal`

## *literal value*

Let ℓ be a *literal*. Let assignment be a sequence of Booleans.

By definition, *literal value*(ℓ, assignment) = (assignment(*variable index*(ℓ)) if *positivity flag*(ℓ) = *Boolean true*, and ¬assignment(*variable index*(ℓ)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L12) · `OAI.UniqueGames.BinaryFormula.Literal.eval`

## *parsed literal*

All of the following hold:
- Let sign be a Boolean. Let w be a list of Booleans. Then *parsed literal*(*list with head*(sign, w)) = *bind*(*parsed number*(w), (p ↦ (*returned value*(((the *literal* whose *variable index* is name and whose *positivity flag* is sign), rest)), where p = (name, rest)))).
- *parsed literal*([]) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L54) · `OAI.UniqueGames.BinaryEncoding.parseLiteral`

## *literal mk*

*literal mk* is the constructor of *literal*: the entry of *literal* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L7) · `OAI.UniqueGames.BinaryFormula.Literal.mk` · constructor of `OAI.UniqueGames.BinaryFormula.Literal`

## *variable index*

*variable index* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L8) · `OAI.UniqueGames.BinaryFormula.Literal.name` · field of `OAI.UniqueGames.BinaryFormula.Literal`

## *positivity flag*

*positivity flag* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L9) · `OAI.UniqueGames.BinaryFormula.Literal.positive` · field of `OAI.UniqueGames.BinaryFormula.Literal`

## *parsed number*

Let w be a list of Booleans.

Then *parsed number*(w) = *bind*(*parsed framed code*(w), (p ↦ ((*some*((*binary value*(bits), trailing)) if bits = the *binary digits* of *binary value*(bits), and *none* otherwise), where p = (bits, trailing)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L49) · `OAI.UniqueGames.BinaryEncoding.parseName`

## *binary value*

All of the following hold:
- *binary value*([]) = 0.
- Let b be a Boolean. Let bits be a list of Booleans. Then *binary value*(*list with head*(b, bits)) = *bit appended to*(b, *binary value*(bits)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L32) · `OAI.UniqueGames.BinaryEncoding.bitsValue`

## *parsed framed code*

All of the following hold:
- *parsed framed code*(*list with head*(*Boolean false*, rest)) = *some*(([], rest)) for every list rest of Booleans.
- Let b be a Boolean. Let rest be a list of Booleans. Then *parsed framed code*(*list with head*(*Boolean true*, *list with head*(b, rest))) = *bind*(*parsed framed code*(rest), (p ↦ (*returned value*((*list with head*(b, bits), trailing)), where p = (bits, trailing)))).
- Let l be a list of Booleans. Suppose that for every list l_1 of Booleans, if l = *list with head*(*Boolean false*, l_1), then *false* holds. Suppose that for every Boolean b, for every list l_1 of Booleans, if l = *list with head*(*Boolean true*, *list with head*(b, l_1)), then *false* holds. Then *parsed framed code*(l) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/VertexCover.lean#L40) · `OAI.UniqueGames.BinaryEncoding.parseFrame`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *approximation algorithm* | `OAI.VertexCover.Approximation` |
| *approximation mk* | `OAI.VertexCover.Approximation.mk` |
| *array* | `List.toArray` |
| *binary digits* | `Nat.bits` |
| *binary value* | `OAI.UniqueGames.BinaryEncoding.bitsValue` |
| *bind* | `Bind.bind` |
| *bit appended to* | `Nat.bit` |
| *clause* | `OAI.UniqueGames.BinaryFormula.Clause` |
| *clause value* | `OAI.UniqueGames.BinaryFormula.Clause.eval` |
| *clauses* | `OAI.UniqueGames.BinaryFormula.Formula.clauses` |
| *computation* | `OAI.VertexCover.Approximation.computation` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *cover map* | `OAI.VertexCover.Approximation.run` |
| *decision computation* | `OAI.VertexCover.ThreeSATDecision.computation` |
| *decision map* | `OAI.VertexCover.ThreeSATDecision.run` |
| *decision procedure for 3 SAT* | `OAI.VertexCover.ThreeSATDecision` |
| *decoded formula* | `OAI.UniqueGames.BinaryEncoding.decodeFormula` |
| *duplicate-free* | `List.Nodup` |
| *edges* | `OAI.VertexCover.ExplicitGraph.edges` |
| *entry* | `GetElem.getElem` |
| *explicit graph* | `OAI.VertexCover.ExplicitGraph` |
| *explicit graph encoding* | `OAI.VertexCover.ExplicitGraph.bits` |
| *explicit graph mk* | `OAI.VertexCover.ExplicitGraph.mk` |
| *false* | `False` |
| *feasibility proof* | `OAI.VertexCover.ExplicitGraph.coverNumber._proof_1` |
| *finite* | `Finite` |
| *fixed-length list* | `Vector` |
| *fixed-length list from array* | `Vector.mk` |
| *formula* | `OAI.UniqueGames.BinaryFormula.Formula` |
| *formula mk* | `OAI.UniqueGames.BinaryFormula.Formula.mk` |
| *framed code* | `OAI.UniqueGames.BinaryEncoding.frame` |
| *gap reduction* | `OAI.VertexCover.GapReduction` |
| *gap reduction mk* | `OAI.VertexCover.GapReduction.mk` |
| *has finite stack alphabets* | `OAI.VertexCover.FiniteAlphabet` |
| *identity* | `id` |
| *in binary 3 SAT* | `OAI.VertexCover.ThreeSAT` |
| *least witness* | `Nat.find` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *literal* | `OAI.UniqueGames.BinaryFormula.Literal` |
| *literal mk* | `OAI.UniqueGames.BinaryFormula.Literal.mk` |
| *literal value* | `OAI.UniqueGames.BinaryFormula.Literal.eval` |
| *multi-stack Turing machine* | `Turing.FinTM2` |
| *none* | `Option.none` |
| *number code* | `OAI.UniqueGames.BinaryEncoding.nameBits` |
| *number list encoding* | `OAI.VertexCover.natListBits` |
| *parsed clause* | `OAI.UniqueGames.BinaryEncoding.parseClause` |
| *parsed clause list* | `OAI.UniqueGames.BinaryEncoding.parseClauses` |
| *parsed framed code* | `OAI.UniqueGames.BinaryEncoding.parseFrame` |
| *parsed literal* | `OAI.UniqueGames.BinaryEncoding.parseLiteral` |
| *parsed number* | `OAI.UniqueGames.BinaryEncoding.parseName` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *positivity flag* | `OAI.UniqueGames.BinaryFormula.Literal.positive` |
| *reduction computation* | `OAI.VertexCover.GapReduction.computation` |
| *reduction map* | `OAI.VertexCover.GapReduction.construct` |
| *returned value* | `Pure.pure` |
| *satisfiable* | `OAI.UniqueGames.BinaryFormula.Formula.Satisfiable` |
| *some* | `Option.some` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *three SAT decision mk* | `OAI.VertexCover.ThreeSATDecision.mk` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *variable index* | `OAI.UniqueGames.BinaryFormula.Literal.name` |
| *vertex count* | `OAI.VertexCover.ExplicitGraph.n` |
| *vertex cover number* | `OAI.VertexCover.ExplicitGraph.coverNumber` |
