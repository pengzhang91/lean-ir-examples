# Glossary · The Unique Games Conjecture and optimal approximation thresholds (result 102)

Definitions of the labels in [the UniqueGamesTheorem readings](../UniqueGamesTheorem.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let q ∈ ℕ. Let game be an element of *unique game*(q).

## *unique games gap reduction*

Let ε and δ be real numbers. Let alphabet ∈ ℕ.

Suppose that 2 ≤ alphabet.

Let s ∈ ℕ.

Suppose that 1 ≤ s.

Let coordinates be a bijection from elements of {0, …, alphabet − 1} to elements of *binary vector*(s). Let construct be a function from lists of Booleans to *unique game*(alphabet). Let simpleBipartite be a function assigning to each list w of Booleans an element of *simple bipartite witness*(construct(w)).

Suppose that construct(w) is a *translation game* under coordinates for every list w of Booleans.

Let computation be an element of *polynomial-time Turing computation*(*identity*, *game encoding*, construct).

Suppose that the *underlying machine* of (the *computation data* of computation) *has finite stack alphabets*. Suppose that for every list w of Booleans, if w is *in binary 3 SAT*, then there is a function labeling from {0, …, *vertex count*(construct(w)) − 1} to {0, …, alphabet − 1} such that 1 − ε ≤ *number of satisfied constraints*(labeling, *constraints*(construct(w))) / *length*(*constraints*(construct(w))). Suppose that for every list w of Booleans, if w is not *in binary 3 SAT*, then *number of satisfied constraints*(labeling, *constraints*(construct(w))) / *length*(*constraints*(construct(w))) ≤ δ for every function labeling from {0, …, *vertex count*(construct(w)) − 1} to {0, …, alphabet − 1}.

Together, these make the element of *unique games gap reduction*(ε, δ) whose *alphabet* is alphabet, whose *dimension* is s, whose *coordinates* are coordinates, whose *reduction map* is construct, whose *bipartiteness certificate* is simpleBipartite and whose *reduction computation* is computation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L200) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction`

## *in binary 3 SAT*

Let w be a list of Booleans.

By definition, w is *in binary 3 SAT* if and only if the following holds.

There is a *formula* φ such that *decoded formula*(w) = *some*(φ) and φ is *satisfiable*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L119) · `OAI.UniqueGamesTheorem.BinaryLanguage.language`

## *alphabet*

*alphabet* is a field of *unique games gap reduction*: the entry of *unique games gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L204) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.alphabet` · field of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction`

## *reduction computation*

*reduction computation* is a field of *unique games gap reduction*: the entry of *unique games gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L213) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.computation` · field of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction`

## *reduction map*

*reduction map* is a field of *unique games gap reduction*: the entry of *unique games gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L209) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.construct` · field of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction`

## *coordinates*

*coordinates* is a field of *unique games gap reduction*: the entry of *unique games gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L208) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.coordinates` · field of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction`

## *dimension*

*dimension* is a field of *unique games gap reduction*: the entry of *unique games gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L206) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.dimension` · field of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction`

## *binary gap reduction mk*

*binary gap reduction mk* is the constructor of *unique games gap reduction*: the entry of *unique games gap reduction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L203) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.mk` · constructor of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction`

## *bipartiteness certificate*

*bipartiteness certificate* is a field of *unique games gap reduction*: the entry of *unique games gap reduction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L210) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.simpleBipartite` · field of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction`

## *simple bipartite witness*

*Setting A.* Let C = *constraints*(game). Let side be a function from {0, …, *vertex count*(game) − 1} to Bool.

Suppose that side(*source*(*entry*((xs ↦ the property i_1 ∈ {0, …, *length*(C) − 1} ↦ i_1 < *length*(xs)), C, i))) = *Boolean false* for every i ∈ {0, …, *length*(C) − 1}. Suppose that side(*target*(*entry*((xs ↦ the property i_1 ∈ {0, …, *length*(C) − 1} ↦ i_1 < *length*(xs)), C, i))) = *Boolean true* for every i ∈ {0, …, *length*(C) − 1}. Suppose that (i ↦ (*source*(*entry*((xs ↦ the property i_1 ∈ {0, …, *length*(C) − 1} ↦ i_1 < *length*(xs)), C, i)), *target*(*entry*((xs ↦ the property i_1 ∈ {0, …, *length*(C) − 1} ↦ i_1 < *length*(xs)), C, i)))) is *injective*.

Together, these make the element of *simple bipartite witness*(game) whose *side* is side.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L188) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.SimpleBipartite`

## *has finite stack alphabets*

Let M be a *multi-stack Turing machine*.

By definition, M *has finite stack alphabets* if and only if the following holds.

Let k be an element of *stack index*(M).

Then *stack alphabet*(M, k) is *finite*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L176) · `OAI.UniqueGamesTheorem.Foundations.Complexity.MachineFiniteAlphabet.FiniteAlphabet`

## *game encoding*

*Setting A.*

By definition, *game encoding*(game) = *number list encoding*(*game number list*(game)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L168) · `OAI.UniqueGamesTheorem.Foundations.Complexity.gameBits`

## *unique game*

Let alphabet and vertices be natural numbers. Let constraints be a list of elements of *constraint*(vertices, alphabet).

Suppose that constraints ≠ [].

Together, these make the element of *unique game*(alphabet) whose *vertex count* is vertices and whose *constraints* are constraints.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L24) · `OAI.UniqueGamesTheorem.Foundations.Target.Instance`

## *constraints*

*constraints* is a field of *unique game*: the entry of *unique game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L28) · `OAI.UniqueGamesTheorem.Foundations.Target.Instance.constraints` · field of `OAI.UniqueGamesTheorem.Foundations.Target.Instance`

## *vertex count*

*vertex count* is a field of *unique game*: the entry of *unique game* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L27) · `OAI.UniqueGamesTheorem.Foundations.Target.Instance.vertices` · field of `OAI.UniqueGamesTheorem.Foundations.Target.Instance`

## *number of satisfied constraints*

Let n and q be natural numbers. Let labeling be a function from {0, …, n − 1} to {0, …, q − 1}.

All of the following hold:
- *number of satisfied constraints*(labeling, []) = 0.
- Let constraint be an element of *constraint*(n, q). Let rest be a list of elements of *constraint*(n, q). Then *number of satisfied constraints*(labeling, *list with head*(constraint, rest)) = (1 if *satisfied*(constraint, labeling) = *Boolean true*, and 0 otherwise) + *number of satisfied constraints*(labeling, rest).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L31) · `OAI.UniqueGamesTheorem.Foundations.Target.countSatisfied`

## *binary vector*

Let n ∈ ℕ.

By definition, elements of *binary vector*(n) are functions from {0, …, n − 1} to *two-element field*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L128) · `OAI.UniqueGamesTheorem.Integration.BinaryLinear.Vector`

## *translation game*

Let q and s be natural numbers. Let coordinates be a bijection from elements of {0, …, q − 1} to elements of *binary vector*(s). Let g be an element of *unique game*(q).

By definition, g is a *translation game* under coordinates if and only if the following holds.

Let constraint ∈ *constraints*(g).

There is an element shift of *binary vector*(s), depending only on q, s, coordinates, g and constraint, with the following property.

Let label ∈ {0, …, q − 1}.

Then coordinates(*entry*(*images*(*permutation*(constraint)), label)) = coordinates(label) + shift.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L137) · `OAI.UniqueGamesTheorem.Integration.TranslationTarget.IsTranslationInstance`

## *decoded formula*

Let w be a list of Booleans.

Then *decoded formula*(w) = *bind*(*parsed clause list*(*length*(w) + 1, w), (p ↦ ((*some*((the *formula* whose *clauses* are clauses)) if rest = [], and *none* otherwise), where p = (clauses, rest)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L109) · `OAI.UniqueGamesTheorem.BinaryEncoding.decodeFormula`

## *formula*

Let clauses be a list of *clauses*.

Together, these make the *formula* whose *clauses* are clauses.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L56) · `OAI.UniqueGamesTheorem.BinaryFormula.Formula`

## *satisfiable*

Let F be a *formula*.

By definition, F is *satisfiable* if and only if the following holds.

There is a sequence assignment of Booleans, depending only on F, with the following property.

Let clause ∈ *clauses*(F).

Then *clause value*(clause, assignment) = *Boolean true*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L61) · `OAI.UniqueGamesTheorem.BinaryFormula.Formula.Satisfiable`

## *simple bipartite mk*

*simple bipartite mk* is the constructor of *simple bipartite witness*: the entry of *simple bipartite witness* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L191) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.SimpleBipartite.mk` · constructor of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.SimpleBipartite`

## *side*

*side* is a field of *simple bipartite witness*: the entry of *simple bipartite witness* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L192) · `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.SimpleBipartite.side` · field of `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.SimpleBipartite`

## *number list encoding*

All of the following hold:
- *number list encoding*([]) = [].
- Let n ∈ ℕ. Let ns be a list of natural numbers. Then *number list encoding*(*list with head*(n, ns)) = (the *unary code* of n) ++ *number list encoding*(ns).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L149) · `OAI.UniqueGamesTheorem.Foundations.Complexity.encodeWords`

## *game number list*

*Setting A.*

By definition, *game number list*(game) = [*vertex count*(game), q, *length*(*constraints*(game))] ++ *concatenated images*(*constraint number list*, *constraints*(game)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L165) · `OAI.UniqueGamesTheorem.Foundations.Complexity.gameWords`

## *constraint*

Let vertices and alphabet be natural numbers. Let source and target be elements of {0, …, vertices − 1}. Let permutation be an element of *permutation table*(alphabet).

Together, these make the element of *constraint*(vertices, alphabet) whose *source* is source, whose *target* is target and whose *permutation* is permutation.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L15) · `OAI.UniqueGamesTheorem.Foundations.Target.Constraint`

## *permutation*

*permutation* is a field of *constraint*: the entry of *constraint* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L18) · `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.permutation` · field of `OAI.UniqueGamesTheorem.Foundations.Target.Constraint`

## *satisfied*

Let n and q be natural numbers. Let constraint be an element of *constraint*(n, q). Let labeling be a function from {0, …, n − 1} to {0, …, q − 1}.

By definition, *satisfied*(constraint, labeling) = *true* exactly when *entry*(*images*(*permutation*(constraint)), labeling(*source*(constraint))) = labeling(*target*(constraint)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L20) · `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.satisfied`

## *source*

*source* is a field of *constraint*: the entry of *constraint* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L16) · `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.source` · field of `OAI.UniqueGamesTheorem.Foundations.Target.Constraint`

## *target*

*target* is a field of *constraint*: the entry of *constraint* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L17) · `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.target` · field of `OAI.UniqueGamesTheorem.Foundations.Target.Constraint`

## *instance mk*

*instance mk* is the constructor of *unique game*: the entry of *unique game* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L26) · `OAI.UniqueGamesTheorem.Foundations.Target.Instance.mk` · constructor of `OAI.UniqueGamesTheorem.Foundations.Target.Instance`

## *images*

*images* is a field of *permutation table*: the entry of *permutation table* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L10) · `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable.images` · field of `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable`

## *two-element field*

By definition, *two-element fields* are elements of *integers modulo*(2).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L126) · `OAI.UniqueGamesTheorem.Integration.BinaryLinear.F2`

## *parsed clause list*

All of the following hold:
- *parsed clause list*(0, l) = *none* for every list l of Booleans.
- Let n ∈ ℕ. Let rest be a list of Booleans. Then *parsed clause list*(n + 1, *list with head*(*Boolean false*, rest)) = *some*(([], rest)).
- Let fuel ∈ ℕ. Let w be a list of Booleans. Then *parsed clause list*(fuel + 1, *list with head*(*Boolean true*, w)) = *bind*(*parsed clause*(w), (p ↦ (*bind*(*parsed clause list*(fuel, w_1), (p_1 ↦ (*returned value*((*list with head*(clause, clauses), rest)), where p_1 = (clauses, rest)))), where p = (clause, w_1)))).
- *parsed clause list*(n + 1, []) = *none* for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L99) · `OAI.UniqueGamesTheorem.BinaryEncoding.parseClauses`

## *clause*

By definition, *clauses* are elements of *fixed-length list*(*literal*, 3).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L51) · `OAI.UniqueGamesTheorem.BinaryFormula.Clause`

## *clause value*

Let clause be a *clause*. Let assignment be a sequence of Booleans.

By definition, *clause value*(clause, assignment) = *literal value*(*entry*(clause, 0), assignment) ∨ *literal value*(*entry*(clause, 1), assignment) ∨ *literal value*(*entry*(clause, 2), assignment).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L53) · `OAI.UniqueGamesTheorem.BinaryFormula.Clause.eval`

## *clauses*

*clauses* is a field of *formula*: the entry of *formula* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L59) · `OAI.UniqueGamesTheorem.BinaryFormula.Formula.clauses` · field of `OAI.UniqueGamesTheorem.BinaryFormula.Formula`

## *formula mk*

*formula mk* is the constructor of *formula*: the entry of *formula* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L58) · `OAI.UniqueGamesTheorem.BinaryFormula.Formula.mk` · constructor of `OAI.UniqueGamesTheorem.BinaryFormula.Formula`

## *constraint number list*

Let n and q be natural numbers. Let constraint be an element of *constraint*(n, q).

By definition, *constraint number list*(constraint) = [(*source*(constraint) : ℕ), (*target*(constraint) : ℕ)] ++ *table number list*(*permutation*(constraint)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L162) · `OAI.UniqueGamesTheorem.Foundations.Complexity.constraintWords`

## *unary code*

Let n ∈ ℕ.

By definition, the *unary code* of n = *constant list*(n, *Boolean true*) ++ [*Boolean false*].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L147) · `OAI.UniqueGamesTheorem.Foundations.Complexity.encodeWord`

## *constraint mk*

*constraint mk* is the constructor of *constraint*: the entry of *constraint* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L15) · `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.mk` · constructor of `OAI.UniqueGamesTheorem.Foundations.Target.Constraint`

## *permutation table*

Let alphabet ∈ ℕ. Let images and inverseImages be elements of *fixed-length list*({0, …, alphabet − 1}, alphabet).

Suppose that *entry*(inverseImages, *entry*(images, label)) = label for every label ∈ {0, …, alphabet − 1}. Suppose that *entry*(images, *entry*(inverseImages, label)) = label for every label ∈ {0, …, alphabet − 1}.

Together, these make the element of *permutation table*(alphabet) whose *images* are images and whose *inverse images* are inverseImages.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L7) · `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable`

## *inverse images*

*inverse images* is a field of *permutation table*: the entry of *permutation table* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L11) · `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable.inverseImages` · field of `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable`

## *parsed clause*

Let w be a list of Booleans.

Then *parsed clause*(w) = *bind*(*parsed literal*(w), (p ↦ (*bind*(*parsed literal*(rest), (p_1 ↦ (*bind*(*parsed literal*(rest_1), (p_2 ↦ (*returned value*((*fixed-length list from array*(*array*([c, c_1, c_2])), rest_2)), where p_2 = (c_2, rest_2)))), where p_1 = (c_1, rest_1)))), where p = (c, rest)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L93) · `OAI.UniqueGamesTheorem.BinaryEncoding.parseClause`

## *literal*

Let name ∈ ℕ. Let positive be a Boolean.

Together, these make the *literal* whose *variable index* is name and whose *positivity flag* is positive.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L43) · `OAI.UniqueGamesTheorem.BinaryFormula.Literal`

## *literal value*

Let ℓ be a *literal*. Let assignment be a sequence of Booleans.

By definition, *literal value*(ℓ, assignment) = (assignment(*variable index*(ℓ)) if *positivity flag*(ℓ) = *Boolean true*, and ¬assignment(*variable index*(ℓ)) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L48) · `OAI.UniqueGamesTheorem.BinaryFormula.Literal.eval`

## *table number list*

Let q ∈ ℕ. Let table be an element of *permutation table*(q).

By definition, *table number list*(table) = (the list of ↑x for the entries x of (the *underlying list* of *images*(table))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L159) · `OAI.UniqueGamesTheorem.Foundations.Complexity.tableWords`

## *permutation table mk*

*permutation table mk* is the constructor of *permutation table*: the entry of *permutation table* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L9) · `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable.mk` · constructor of `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable`

## *parsed literal*

All of the following hold:
- Let sign be a Boolean. Let w be a list of Booleans. Then *parsed literal*(*list with head*(sign, w)) = *bind*(*parsed number*(w), (p ↦ (*returned value*(((the *literal* whose *variable index* is name and whose *positivity flag* is sign), rest)), where p = (name, rest)))).
- *parsed literal*([]) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L87) · `OAI.UniqueGamesTheorem.BinaryEncoding.parseLiteral`

## *literal mk*

*literal mk* is the constructor of *literal*: the entry of *literal* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L43) · `OAI.UniqueGamesTheorem.BinaryFormula.Literal.mk` · constructor of `OAI.UniqueGamesTheorem.BinaryFormula.Literal`

## *variable index*

*variable index* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L44) · `OAI.UniqueGamesTheorem.BinaryFormula.Literal.name` · field of `OAI.UniqueGamesTheorem.BinaryFormula.Literal`

## *positivity flag*

*positivity flag* is a field of *literal*: the entry of *literal* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L45) · `OAI.UniqueGamesTheorem.BinaryFormula.Literal.positive` · field of `OAI.UniqueGamesTheorem.BinaryFormula.Literal`

## *parsed number*

Let w be a list of Booleans.

Then *parsed number*(w) = *bind*(*parsed framed code*(w), (p ↦ ((*some*((*binary value*(bits), trailing)) if bits = the *binary digits* of *binary value*(bits), and *none* otherwise), where p = (bits, trailing)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L81) · `OAI.UniqueGamesTheorem.BinaryEncoding.parseName`

## *binary value*

All of the following hold:
- *binary value*([]) = 0.
- Let b be a Boolean. Let bits be a list of Booleans. Then *binary value*(*list with head*(b, bits)) = *bit appended to*(b, *binary value*(bits)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L70) · `OAI.UniqueGamesTheorem.BinaryEncoding.bitsValue`

## *parsed framed code*

All of the following hold:
- *parsed framed code*(*list with head*(*Boolean false*, rest)) = *some*(([], rest)) for every list rest of Booleans.
- Let b be a Boolean. Let rest be a list of Booleans. Then *parsed framed code*(*list with head*(*Boolean true*, *list with head*(b, rest))) = *bind*(*parsed framed code*(rest), (p ↦ (*returned value*((*list with head*(b, bits), trailing)), where p = (bits, trailing)))).
- Let l be a list of Booleans. Suppose that for every list l_1 of Booleans, if l = *list with head*(*Boolean false*, l_1), then *false* holds. Suppose that for every Boolean b, for every list l_1 of Booleans, if l = *list with head*(*Boolean true*, *list with head*(b, l_1)), then *false* holds. Then *parsed framed code*(l) = *none*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/UniqueGamesTheorem.lean#L74) · `OAI.UniqueGamesTheorem.BinaryEncoding.parseFrame`

## Labels

| Label | Lean constant |
|---|---|
| *Boolean false* | `Bool.false` |
| *Boolean true* | `Bool.true` |
| *alphabet* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.alphabet` |
| *array* | `List.toArray` |
| *binary digits* | `Nat.bits` |
| *binary gap reduction mk* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.mk` |
| *binary value* | `OAI.UniqueGamesTheorem.BinaryEncoding.bitsValue` |
| *binary vector* | `OAI.UniqueGamesTheorem.Integration.BinaryLinear.Vector` |
| *bind* | `Bind.bind` |
| *bipartiteness certificate* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.simpleBipartite` |
| *bit appended to* | `Nat.bit` |
| *clause* | `OAI.UniqueGamesTheorem.BinaryFormula.Clause` |
| *clause value* | `OAI.UniqueGamesTheorem.BinaryFormula.Clause.eval` |
| *clauses* | `OAI.UniqueGamesTheorem.BinaryFormula.Formula.clauses` |
| *computation data* | `Turing.TM2ComputableInPolyTime.toTM2ComputableAux` |
| *concatenated images* | `List.flatMap` |
| *constant list* | `List.replicate` |
| *constraint* | `OAI.UniqueGamesTheorem.Foundations.Target.Constraint` |
| *constraint mk* | `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.mk` |
| *constraint number list* | `OAI.UniqueGamesTheorem.Foundations.Complexity.constraintWords` |
| *constraints* | `OAI.UniqueGamesTheorem.Foundations.Target.Instance.constraints` |
| *coordinates* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.coordinates` |
| *decoded formula* | `OAI.UniqueGamesTheorem.BinaryEncoding.decodeFormula` |
| *dimension* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.dimension` |
| *entry* | `GetElem.getElem` |
| *false* | `False` |
| *finite* | `Finite` |
| *fixed-length list* | `Vector` |
| *fixed-length list from array* | `Vector.mk` |
| *formula* | `OAI.UniqueGamesTheorem.BinaryFormula.Formula` |
| *formula mk* | `OAI.UniqueGamesTheorem.BinaryFormula.Formula.mk` |
| *game encoding* | `OAI.UniqueGamesTheorem.Foundations.Complexity.gameBits` |
| *game number list* | `OAI.UniqueGamesTheorem.Foundations.Complexity.gameWords` |
| *has finite stack alphabets* | `OAI.UniqueGamesTheorem.Foundations.Complexity.MachineFiniteAlphabet.FiniteAlphabet` |
| *identity* | `id` |
| *images* | `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable.images` |
| *in binary 3 SAT* | `OAI.UniqueGamesTheorem.BinaryLanguage.language` |
| *injective* | `Function.Injective` |
| *instance mk* | `OAI.UniqueGamesTheorem.Foundations.Target.Instance.mk` |
| *integers modulo* | `ZMod` |
| *inverse images* | `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable.inverseImages` |
| *length* | `List.length` |
| *list with head* | `List.cons` |
| *literal* | `OAI.UniqueGamesTheorem.BinaryFormula.Literal` |
| *literal mk* | `OAI.UniqueGamesTheorem.BinaryFormula.Literal.mk` |
| *literal value* | `OAI.UniqueGamesTheorem.BinaryFormula.Literal.eval` |
| *multi-stack Turing machine* | `Turing.FinTM2` |
| *none* | `Option.none` |
| *number list encoding* | `OAI.UniqueGamesTheorem.Foundations.Complexity.encodeWords` |
| *number of satisfied constraints* | `OAI.UniqueGamesTheorem.Foundations.Target.countSatisfied` |
| *parsed clause* | `OAI.UniqueGamesTheorem.BinaryEncoding.parseClause` |
| *parsed clause list* | `OAI.UniqueGamesTheorem.BinaryEncoding.parseClauses` |
| *parsed framed code* | `OAI.UniqueGamesTheorem.BinaryEncoding.parseFrame` |
| *parsed literal* | `OAI.UniqueGamesTheorem.BinaryEncoding.parseLiteral` |
| *parsed number* | `OAI.UniqueGamesTheorem.BinaryEncoding.parseName` |
| *permutation* | `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.permutation` |
| *permutation table* | `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable` |
| *permutation table mk* | `OAI.UniqueGamesTheorem.Foundations.Target.PermutationTable.mk` |
| *polynomial-time Turing computation* | `Turing.TM2ComputableInPolyTime` |
| *positivity flag* | `OAI.UniqueGamesTheorem.BinaryFormula.Literal.positive` |
| *reduction computation* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.computation` |
| *reduction map* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction.construct` |
| *returned value* | `Pure.pure` |
| *satisfiable* | `OAI.UniqueGamesTheorem.BinaryFormula.Formula.Satisfiable` |
| *satisfied* | `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.satisfied` |
| *side* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.SimpleBipartite.side` |
| *simple bipartite mk* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.SimpleBipartite.mk` |
| *simple bipartite witness* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.SimpleBipartite` |
| *some* | `Option.some` |
| *source* | `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.source` |
| *stack alphabet* | `Turing.FinTM2.Γ` |
| *stack index* | `Turing.FinTM2.K` |
| *table number list* | `OAI.UniqueGamesTheorem.Foundations.Complexity.tableWords` |
| *target* | `OAI.UniqueGamesTheorem.Foundations.Target.Constraint.target` |
| *translation game* | `OAI.UniqueGamesTheorem.Integration.TranslationTarget.IsTranslationInstance` |
| *two-element field* | `OAI.UniqueGamesTheorem.Integration.BinaryLinear.F2` |
| *unary code* | `OAI.UniqueGamesTheorem.Foundations.Complexity.encodeWord` |
| *underlying list* | `Vector.toList` |
| *underlying machine* | `Turing.TM2ComputableAux.tm` |
| *unique game* | `OAI.UniqueGamesTheorem.Foundations.Target.Instance` |
| *unique games gap reduction* | `OAI.UniqueGamesTheorem.Explicit.MachineOutputContract.BinaryGapReduction` |
| *variable index* | `OAI.UniqueGamesTheorem.BinaryFormula.Literal.name` |
| *vertex count* | `OAI.UniqueGamesTheorem.Foundations.Target.Instance.vertices` |
