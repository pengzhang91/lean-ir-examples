# Glossary · Perfect completeness for 2-to-1 games (result 105)

Definitions of the labels in [the PerfectCompleteness readings](../PerfectCompleteness.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## *perfect-completeness reduction*

Let δ ∈ ℚ. Let alphabet ∈ ℕ.

Suppose that 2 ≤ alphabet.

Let construct be a function from lists of Booleans to *two-to-one game*(alphabet). Let computation be an element of *polynomial-time Turing computation*(*identity*, *game encoding*, construct).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*. Suppose that for every list w of Booleans, if w is *in binary three-SAT*, then *value*(construct(w)) = 1. Suppose that for every list w of Booleans, if w is not *in binary three-SAT*, then *value*(construct(w)) ≤ *real value*(δ).

Together, these make the element of *perfect-completeness reduction*(δ) whose *alphabet size* is alphabet, whose *construction map* is construct and whose *polynomial-time computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L165) · `OAI.PerfectCompleteness.BinaryGapReduction`

## *alphabet size*

*alphabet size* is a field of *perfect-completeness reduction*: the entry of *perfect-completeness reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L166) · `OAI.PerfectCompleteness.BinaryGapReduction.alphabet` · field of `OAI.PerfectCompleteness.BinaryGapReduction`

## *polynomial-time computation*

*polynomial-time computation* is a field of *perfect-completeness reduction*: the entry of *perfect-completeness reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L169) · `OAI.PerfectCompleteness.BinaryGapReduction.computation` · field of `OAI.PerfectCompleteness.BinaryGapReduction`

## *construction map*

*construction map* is a field of *perfect-completeness reduction*: the entry of *perfect-completeness reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L168) · `OAI.PerfectCompleteness.BinaryGapReduction.construct` · field of `OAI.PerfectCompleteness.BinaryGapReduction`

## *binary gap reduction mk*

*binary gap reduction mk* is the constructor of *perfect-completeness reduction*: the entry of *perfect-completeness reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L165) · `OAI.PerfectCompleteness.BinaryGapReduction.mk` · constructor of `OAI.PerfectCompleteness.BinaryGapReduction`

## *in binary three-SAT*

Let w be a list of Booleans.

By definition, w is *in binary three-SAT* if and only if the following holds.

There is a *three-CNF formula* φ such that *decoded formula*(w) = *some*(φ) and φ is *satisfiable*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L95) · `OAI.PerfectCompleteness.BinaryLanguage.language`

## *game encoding*

Let q ∈ ℕ. Let game be an element of *two-to-one game*(q).

By definition, *game encoding*(game) = *concatenated unary codes*(*numeric game encoding*(game)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L156) · `OAI.PerfectCompleteness.Encoding.gameBits`

## *two-to-one game*

Let q, leftVertices and rightVertices be natural numbers. Let edges be a list of elements of *edge*(leftVertices, rightVertices, q).

Suppose that edges ≠ [].

Together, these make the element of *two-to-one game*(q) whose *number of left vertices* is leftVertices, whose *number of right vertices* is rightVertices and whose *edges* are edges.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L112) · `OAI.PerfectCompleteness.Instance`

## *value*

Let q ∈ ℕ. Let G be an element of *two-to-one game*(q).

By definition, *value*(G) = *maximum number of satisfied edges*(G) / *length*(*edges*(G)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L137) · `OAI.PerfectCompleteness.Instance.value`

## *has finite stack alphabets*

Let M be a *multi-stack Turing machine*.

By definition, M *has finite stack alphabets* if and only if the following holds.

Let k be an element of *stack index*(M).

Then *stack alphabet*(M, k) is *finite*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L19) · `OAI.UniqueGamesTheorem.Foundations.Complexity.MachineFiniteAlphabet.FiniteAlphabet`

## *decoded formula*

Let w be a list of Booleans.

Then *decoded formula*(w) = *bind*(*parsed clause list*(*length*(w) + 1, w), (p ↦ ((*some*((the *three-CNF formula* whose *clauses* are clauses)) if rest = [], and *none* otherwise), where p = (clauses, rest)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L87) · `OAI.PerfectCompleteness.BinaryEncoding.decodeFormula`

## *three-CNF formula*

Let clauses be a list of *three-literal clauses*.

Together, these make the *three-CNF formula* whose *clauses* are clauses.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L38) · `OAI.PerfectCompleteness.BinaryFormula.Formula`

## *satisfiable*

Let F be a *three-CNF formula*.

By definition, F is *satisfiable* if and only if the following holds.

There is a sequence assignment of Booleans, depending only on F, with the following property.

Let clause ∈ *clauses*(F).

Then *clause truth value*(clause, assignment) = *Boolean true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L41) · `OAI.PerfectCompleteness.BinaryFormula.Formula.Satisfiable`

## *edge*

Let leftVertices, rightVertices and q be natural numbers. Let left ∈ {0, …, leftVertices − 1}. Let right ∈ {0, …, rightVertices − 1}. Let projection be an element of *projection table*(q).

Together, these make the element of *edge*(leftVertices, rightVertices, q) whose *left endpoint* is left, whose *right endpoint* is right and whose *constraint projection* is projection.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L107) · `OAI.PerfectCompleteness.Edge`

## *numeric game encoding*

Let q ∈ ℕ. Let game be an element of *two-to-one game*(q).

By definition, *numeric game encoding*(game) = [*number of left vertices*(game), *number of right vertices*(game), q, *length*(*edges*(game))] ++ *concatenated images*(*numeric edge encoding*, *edges*(game)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L152) · `OAI.PerfectCompleteness.Encoding.gameWords`

## *edges*

*edges* is a field of *two-to-one game*: the entry of *two-to-one game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L115) · `OAI.PerfectCompleteness.Instance.edges` · field of `OAI.PerfectCompleteness.Instance`

## *number of left vertices*

*number of left vertices* is a field of *two-to-one game*: the entry of *two-to-one game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L113) · `OAI.PerfectCompleteness.Instance.leftVertices` · field of `OAI.PerfectCompleteness.Instance`

## *maximum number of satisfied edges*

Let q ∈ ℕ. Let G be an element of *two-to-one game*(q).

By definition, *maximum number of satisfied edges*(G) = (the maximum of *number of satisfied edges*((the first component of s), (the second component of s), *edges*(G)) over all s).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L134) · `OAI.PerfectCompleteness.Instance.maxSatisfied`

## *instance mk*

*instance mk* is the constructor of *two-to-one game*: the entry of *two-to-one game* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L112) · `OAI.PerfectCompleteness.Instance.mk` · constructor of `OAI.PerfectCompleteness.Instance`

## *number of right vertices*

*number of right vertices* is a field of *two-to-one game*: the entry of *two-to-one game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L114) · `OAI.PerfectCompleteness.Instance.rightVertices` · field of `OAI.PerfectCompleteness.Instance`

## *concatenated unary codes*

All of the following hold:
- *concatenated unary codes*([]) = [].
- Let n ∈ ℕ. Let ns be a list of natural numbers. Then *concatenated unary codes*(*list with head*(n, ns)) = (the *unary code* of n) ++ *concatenated unary codes*(ns).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L9) · `OAI.UniqueGamesTheorem.Foundations.Complexity.encodeWords`

## *parsed clause list*

All of the following hold:
- *parsed clause list*(0, l) = *none* for every list l of Booleans.
- Let n ∈ ℕ. Let rest be a list of Booleans. Then *parsed clause list*(n + 1, *list with head*(*Boolean false*, rest)) = *some*(([], rest)).
- Let fuel ∈ ℕ. Let w be a list of Booleans. Then *parsed clause list*(fuel + 1, *list with head*(*Boolean true*, w)) = *bind*(*parsed clause*(w), (p ↦ (*bind*(*parsed clause list*(fuel, w_1), (p_1 ↦ (*returned value*((*list with head*(clause, clauses), rest)), where p_1 = (clauses, rest)))), where p = (clause, w_1)))).
- *parsed clause list*(n + 1, []) = *none* for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L78) · `OAI.PerfectCompleteness.BinaryEncoding.parseClauses`

## *three-literal clause*

By definition, *three-literal clauses* are elements of *fixed-length list*(*literal*, 3).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L33) · `OAI.PerfectCompleteness.BinaryFormula.Clause`

## *clause truth value*

Let clause be a *three-literal clause*. Let assignment be a sequence of Booleans.

By definition, *clause truth value*(clause, assignment) = *literal truth value*(*entry*(clause, 0), assignment) ∨ *literal truth value*(*entry*(clause, 1), assignment) ∨ *literal truth value*(*entry*(clause, 2), assignment).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L35) · `OAI.PerfectCompleteness.BinaryFormula.Clause.eval`

## *clauses*

*clauses* is a field of *three-CNF formula*: the entry of *three-CNF formula* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L39) · `OAI.PerfectCompleteness.BinaryFormula.Formula.clauses` · field of `OAI.PerfectCompleteness.BinaryFormula.Formula`

## *formula mk*

*formula mk* is the constructor of *three-CNF formula*: the entry of *three-CNF formula* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L38) · `OAI.PerfectCompleteness.BinaryFormula.Formula.mk` · constructor of `OAI.PerfectCompleteness.BinaryFormula.Formula`

## *left endpoint*

*left endpoint* is a field of *edge*: the entry of *edge* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L108) · `OAI.PerfectCompleteness.Edge.left` · field of `OAI.PerfectCompleteness.Edge`

## *edge mk*

*edge mk* is the constructor of *edge*: the entry of *edge* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L107) · `OAI.PerfectCompleteness.Edge.mk` · constructor of `OAI.PerfectCompleteness.Edge`

## *constraint projection*

*constraint projection* is a field of *edge*: the entry of *edge* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L110) · `OAI.PerfectCompleteness.Edge.projection` · field of `OAI.PerfectCompleteness.Edge`

## *right endpoint*

*right endpoint* is a field of *edge*: the entry of *edge* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L109) · `OAI.PerfectCompleteness.Edge.right` · field of `OAI.PerfectCompleteness.Edge`

## *numeric edge encoding*

Let l, r and q be natural numbers. Let edge be an element of *edge*(l, r, q).

By definition, *numeric edge encoding*(edge) = [(*left endpoint*(edge) : ℕ), (*right endpoint*(edge) : ℕ)] ++ *numeric table encoding*(*constraint projection*(edge)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L149) · `OAI.PerfectCompleteness.Encoding.edgeWords`

## *projection table*

Let q ∈ ℕ. Let images be an element of *fixed-length list*({0, …, q − 1}, 2 · q).

Suppose that *filter*((a ↦ (*Boolean true* if *entry*(images, a) = b, and *Boolean false* otherwise)), *index list*(2 · q)) has length 2 for every b ∈ {0, …, q − 1}.

Together, these make the element of *projection table*(q) whose *images* are images.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L102) · `OAI.PerfectCompleteness.ProjectionTable`

## *number of satisfied edges*

Let l, r and q be natural numbers. Let a be a function from {0, …, l − 1} to {0, …, (2 · q) − 1}. Let b be a function from {0, …, r − 1} to {0, …, q − 1}.

All of the following hold:
- *number of satisfied edges*(a, b, []) = 0.
- Let e be an element of *edge*(l, r, q). Let es be a list of elements of *edge*(l, r, q). Then *number of satisfied edges*(a, b, *list with head*(e, es)) = (1 if *satisfied*(e, a, b) = *Boolean true*, and 0 otherwise) + *number of satisfied edges*(a, b, es).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L125) · `OAI.PerfectCompleteness.countSatisfied`

## *unary code*

Let n ∈ ℕ.

By definition, the *unary code* of n = *constant list*(n, *Boolean true*) ++ [*Boolean false*].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L7) · `OAI.UniqueGamesTheorem.Foundations.Complexity.encodeWord`

## *parsed clause*

Let w be a list of Booleans.

Then *parsed clause*(w) = *bind*(*parsed literal*(w), (p ↦ (*bind*(*parsed literal*(rest), (p_1 ↦ (*bind*(*parsed literal*(rest_1), (p_2 ↦ (*returned value*((*fixed-length list from array*(*array*([c, c_1, c_2])), rest_2)), where p_2 = (c_2, rest_2)))), where p_1 = (c_1, rest_1)))), where p = (c, rest)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L72) · `OAI.PerfectCompleteness.BinaryEncoding.parseClause`

## *literal*

Let v ∈ ℕ. Let b be a Boolean.

Together, these make the *literal* whose *variable index* is v and whose *polarity* is b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L25) · `OAI.PerfectCompleteness.BinaryFormula.Literal`

## *literal truth value*

Let ℓ be a *literal*. Let assignment be a sequence of Booleans.

By definition, *literal truth value*(ℓ, assignment) = (assignment(*variable index*(ℓ)) if *polarity*(ℓ) = *Boolean true*, and ¬assignment(*variable index*(ℓ)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L30) · `OAI.PerfectCompleteness.BinaryFormula.Literal.eval`

## *satisfied*

Let l, r and q be natural numbers. Let e be an element of *edge*(l, r, q). Let a be a function from {0, …, l − 1} to {0, …, (2 · q) − 1}. Let b be a function from {0, …, r − 1} to {0, …, q − 1}.

By definition, *satisfied*(e, a, b) = *true* exactly when *entry*(*images*(*constraint projection*(e)), a(*left endpoint*(e))) = b(*right endpoint*(e)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L121) · `OAI.PerfectCompleteness.Edge.satisfied`

## *numeric table encoding*

Let q ∈ ℕ. Let table be an element of *projection table*(q).

By definition, *numeric table encoding*(table) = (the list of ↑x for the entries x of (the *underlying list* of *images*(table))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L146) · `OAI.PerfectCompleteness.Encoding.tableWords`

## *images*

*images* is a field of *projection table*: the entry of *projection table* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L103) · `OAI.PerfectCompleteness.ProjectionTable.images` · field of `OAI.PerfectCompleteness.ProjectionTable`

## *projection table mk*

*projection table mk* is the constructor of *projection table*: the entry of *projection table* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L102) · `OAI.PerfectCompleteness.ProjectionTable.mk` · constructor of `OAI.PerfectCompleteness.ProjectionTable`

## *parsed literal*

All of the following hold:
- Let sign be a Boolean. Let w be a list of Booleans. Then *parsed literal*(*list with head*(sign, w)) = *bind*(*parsed variable index*(w), (p ↦ (*returned value*(((the *literal* whose *variable index* is v and whose *polarity* is sign), rest)), where p = (v, rest)))).
- *parsed literal*([]) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L66) · `OAI.PerfectCompleteness.BinaryEncoding.parseLiteral`

## *literal mk*

*literal mk* is the constructor of *literal*: the entry of *literal* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L25) · `OAI.PerfectCompleteness.BinaryFormula.Literal.mk` · constructor of `OAI.PerfectCompleteness.BinaryFormula.Literal`

## *variable index*

*variable index* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L26) · `OAI.PerfectCompleteness.BinaryFormula.Literal.name` · field of `OAI.PerfectCompleteness.BinaryFormula.Literal`

## *polarity*

*polarity* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L27) · `OAI.PerfectCompleteness.BinaryFormula.Literal.positive` · field of `OAI.PerfectCompleteness.BinaryFormula.Literal`

## *parsed variable index*

Let w be a list of Booleans.

Then *parsed variable index*(w) = *bind*(*parsed framed bits*(w), (p ↦ ((*some*((*little-endian binary value*(bits), trailing)) if bits = the *binary digits* of *little-endian binary value*(bits), and *none* otherwise), where p = (bits, trailing)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L61) · `OAI.PerfectCompleteness.BinaryEncoding.parseName`

## *little-endian binary value*

All of the following hold:
- *little-endian binary value*([]) = 0.
- Let b be a Boolean. Let bits be a list of Booleans. Then *little-endian binary value*(*list with head*(b, bits)) = *bit appended to*(b, *little-endian binary value*(bits)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L50) · `OAI.PerfectCompleteness.BinaryEncoding.bitsValue`

## *parsed framed bits*

All of the following hold:
- *parsed framed bits*(*list with head*(*Boolean false*, rest)) = *some*(([], rest)) for every list rest of Booleans.
- Let b be a Boolean. Let rest be a list of Booleans. Then *parsed framed bits*(*list with head*(*Boolean true*, *list with head*(b, rest))) = *bind*(*parsed framed bits*(rest), (p ↦ (*returned value*((*list with head*(b, bits), trailing)), where p = (bits, trailing)))).
- Let l be a list of Booleans. Suppose that for every list l_1 of Booleans, if l = *list with head*(*Boolean false*, l_1), then *false* holds. Suppose that for every Boolean b, for every list l_1 of Booleans, if l = *list with head*(*Boolean true*, *list with head*(b, l_1)), then *false* holds. Then *parsed framed bits*(l) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/PerfectCompleteness.lean#L54) · `OAI.PerfectCompleteness.BinaryEncoding.parseFrame`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *alphabet size* | `OAI.PerfectCompleteness.BinaryGapReduction.alphabet` |
| *array* | `List.toArray` |
| *binary digits* | `Nat.bits` |
| *binary gap reduction mk* | `OAI.PerfectCompleteness.BinaryGapReduction.mk` |
| *bind* | `Bind.bind` |
| *bit appended to* | `Nat.bit` |
| *clause truth value* | `OAI.PerfectCompleteness.BinaryFormula.Clause.eval` |
| *clauses* | `OAI.PerfectCompleteness.BinaryFormula.Formula.clauses` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *concatenated unary codes* | `OAI.UniqueGamesTheorem.Foundations.Complexity.encodeWords` |
| *constant list* | `List.replicate` |
| *constraint projection* | `OAI.PerfectCompleteness.Edge.projection` |
| *construction map* | `OAI.PerfectCompleteness.BinaryGapReduction.construct` |
| *decoded formula* | `OAI.PerfectCompleteness.BinaryEncoding.decodeFormula` |
| *edge* | `OAI.PerfectCompleteness.Edge` |
| *edge mk* | `OAI.PerfectCompleteness.Edge.mk` |
| *edges* | `OAI.PerfectCompleteness.Instance.edges` |
| *entry* | `GetElem.getElem` |
| *false* | `False` |
| *filter* | `List.filter` |
| *finite* | `Finite` |
| *fixed-length list* | `Vector` |
| *fixed-length list from array* | `Vector.mk` |
| *formula mk* | `OAI.PerfectCompleteness.BinaryFormula.Formula.mk` |
| *game encoding* | `OAI.PerfectCompleteness.Encoding.gameBits` |
| *has finite stack alphabets* | `OAI.UniqueGamesTheorem.Foundations.Complexity.MachineFiniteAlphabet.FiniteAlphabet` |
| *identity* | `id` |
| *images* | `OAI.PerfectCompleteness.ProjectionTable.images` |
| *in binary three-SAT* | `OAI.PerfectCompleteness.BinaryLanguage.language` |
| *index list* | `List.finRange` |
| *instance mk* | `OAI.PerfectCompleteness.Instance.mk` |
| *left endpoint* | `OAI.PerfectCompleteness.Edge.left` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *literal* | `OAI.PerfectCompleteness.BinaryFormula.Literal` |
| *literal mk* | `OAI.PerfectCompleteness.BinaryFormula.Literal.mk` |
| *literal truth value* | `OAI.PerfectCompleteness.BinaryFormula.Literal.eval` |
| *little-endian binary value* | `OAI.PerfectCompleteness.BinaryEncoding.bitsValue` |
| *maximum number of satisfied edges* | `OAI.PerfectCompleteness.Instance.maxSatisfied` |
| *multi-stack Turing machine* | `Turing.FinTM2` |
| *none* | `Option.none` |
| *number of left vertices* | `OAI.PerfectCompleteness.Instance.leftVertices` |
| *number of right vertices* | `OAI.PerfectCompleteness.Instance.rightVertices` |
| *number of satisfied edges* | `OAI.PerfectCompleteness.countSatisfied` |
| *numeric edge encoding* | `OAI.PerfectCompleteness.Encoding.edgeWords` |
| *numeric game encoding* | `OAI.PerfectCompleteness.Encoding.gameWords` |
| *numeric table encoding* | `OAI.PerfectCompleteness.Encoding.tableWords` |
| *parsed clause* | `OAI.PerfectCompleteness.BinaryEncoding.parseClause` |
| *parsed clause list* | `OAI.PerfectCompleteness.BinaryEncoding.parseClauses` |
| *parsed framed bits* | `OAI.PerfectCompleteness.BinaryEncoding.parseFrame` |
| *parsed literal* | `OAI.PerfectCompleteness.BinaryEncoding.parseLiteral` |
| *parsed variable index* | `OAI.PerfectCompleteness.BinaryEncoding.parseName` |
| *perfect-completeness reduction* | `OAI.PerfectCompleteness.BinaryGapReduction` |
| *polarity* | `OAI.PerfectCompleteness.BinaryFormula.Literal.positive` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *polynomial-time computation* | `OAI.PerfectCompleteness.BinaryGapReduction.computation` |
| *projection table* | `OAI.PerfectCompleteness.ProjectionTable` |
| *projection table mk* | `OAI.PerfectCompleteness.ProjectionTable.mk` |
| *real value* | `Rat.cast` |
| *returned value* | `Pure.pure` |
| *right endpoint* | `OAI.PerfectCompleteness.Edge.right` |
| *satisfiable* | `OAI.PerfectCompleteness.BinaryFormula.Formula.Satisfiable` |
| *satisfied* | `OAI.PerfectCompleteness.Edge.satisfied` |
| *some* | `Option.some` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *three-CNF formula* | `OAI.PerfectCompleteness.BinaryFormula.Formula` |
| *three-literal clause* | `OAI.PerfectCompleteness.BinaryFormula.Clause` |
| *two-to-one game* | `OAI.PerfectCompleteness.Instance` |
| *unary code* | `OAI.UniqueGamesTheorem.Foundations.Complexity.encodeWord` |
| *underlying list* | `Vector.toList` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *value* | `OAI.PerfectCompleteness.Instance.value` |
| *variable index* | `OAI.PerfectCompleteness.BinaryFormula.Literal.name` |
