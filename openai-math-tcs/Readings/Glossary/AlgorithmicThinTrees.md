# Glossary · Deterministic construction of strong thin spanning trees (result 174)

Definitions of the labels in [the AlgorithmicThinTrees readings](../AlgorithmicThinTrees.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n and m be natural numbers. Let G be an element of *loopless multigraph*(n, m). Let T be a finite set of elements of {0, …, m − 1}.

## *strong thin trees in deterministic polynomial time*

By definition, *strong thin trees in deterministic polynomial time* holds if and only if the following holds.

There is C ∈ ℝ with the following properties:
- 0 < C.
- There are a *stack machine* M, a ∈ ℕ and k ∈ ℕ with the following properties:
  - 0 < a.
  - Let x be an *input*. Suppose that x is *valid*. Let result = *run*(M, *input encoding*(x), a · (*input length*(x) + 1)<sup>k</sup>). Then *state*(result) = *none* and *stack contents*(result, *output stack*(M)) is a *correct output* for x with constant C.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L181) · `OAI.AlgorithmicThinTrees.AlgorithmicStrongThinTrees`

## *correct output*

Let C ∈ ℝ. Let x be an *input*. Let bits be a list of Booleans.

By definition, bits is a *correct output* for x with constant C if and only if the following holds.

All of the following hold:
- bits is a *thin tree encoding* for x with constant C.
- Suppose that the *number of vertices* of x = 1. Then bits = [].

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L178) · `OAI.AlgorithmicThinTrees.GoodOutput`

## *input*

All of the following hold:
- *explicit form*(x) is an *input* for every *explicit input* x.
- *binary-multiplicity form*(x) is an *input* for every *binary input* x.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L128) · `OAI.AlgorithmicThinTrees.Input`

## *input encoding*

All of the following hold:
- *input encoding*(*explicit form*(x_1)) = *list with head*(*false*, *explicit-input encoding*(x_1)) for every *explicit input* x_1.
- *input encoding*(*binary-multiplicity form*(x_1)) = *list with head*(*true*, *binary-input encoding*(x_1)) for every *binary input* x_1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L144) · `OAI.AlgorithmicThinTrees.Input.encode`

## *input length*

Let x be an *input*.

By definition, *input length*(x) = *list length*(*input encoding*(x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L148) · `OAI.AlgorithmicThinTrees.Input.length`

## *valid*

All of the following hold:
- Let x_1 be an *explicit input*. The following are equivalent:
  - *explicit form*(x_1) is *valid*.
  - 1 ≤ *explicit-input vertex count*(x_1) and 1 ≤ *explicit-input connectivity parameter*(x_1) and *explicit-input multigraph*(x_1) is *explicit-input connectivity parameter*(x_1)-*edge-connected*.
- Let x_1 be a *binary input*. The following are equivalent:
  - *binary-multiplicity form*(x_1) is *valid*.
  - 1 ≤ *binary-input vertex count*(x_1) and 1 ≤ *binary-input connectivity parameter*(x_1) and *binary-input multigraph*(x_1) is *binary-input connectivity parameter*(x_1)-*edge-connected*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L154) · `OAI.AlgorithmicThinTrees.Valid`

## *stack contents*

*stack contents* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L69) · `OAI.CurrentKS.Config.stacks`

## *state*

*state* is a field of *configuration*: the entry of *configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L68) · `OAI.CurrentKS.Config.state`

## *stack machine*

Let stackCount and states be natural numbers. Let initial ∈ {0, …, states − 1}. Let inputStack and outputStack be elements of {0, …, stackCount − 1}. Let table be a list of elements of *instruction*(stackCount, states).

Together, these make the *stack machine* whose *number of stacks* is stackCount, whose *number of states* is states, whose *initial state* is initial, whose *input stack* is inputStack, whose *output stack* is outputStack and whose *transition table* is table.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L59) · `OAI.CurrentKS.Machine`

## *output stack*

*output stack* is a field of *stack machine*: the entry of *stack machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L64) · `OAI.CurrentKS.Machine.outputStack` · field of `OAI.CurrentKS.Machine`

## *run*

Let M be a *stack machine*. Let w be a list of Booleans. Let fuel ∈ ℕ.

By definition, *run*(M, w, fuel) = (*step*(M) applied fuel times to *initial configuration*(M, w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L93) · `OAI.CurrentKS.Machine.run`

## *binary input*

Let n, p and k be natural numbers. Let left and right be functions from {0, …, p − 1} to {0, …, n − 1}.

Suppose that left(i) < right(i) for every i ∈ {0, …, p − 1}. Suppose that (i ↦ (left(i), right(i))) is *injective*.

Let multiplicity be a function from {0, …, p − 1} to ℕ.

Together, these make the *binary input* whose *binary-input vertex count* is n, whose *number of edge classes* is p, whose *binary-input connectivity parameter* is k, whose *smaller endpoint* is left, whose *larger endpoint* is right and whose *multiplicity* is multiplicity.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L107) · `OAI.AlgorithmicThinTrees.BinaryInput`

## *binary-input encoding*

Let x be a *binary input*.

By definition, *binary-input encoding*(x) = ((*framed number code*(*binary-input vertex count*(x)) ++ *framed number code*(*number of edge classes*(x))) ++ *framed number code*(*binary-input connectivity parameter*(x))) ++ *concatenation*(*list of values*((i ↦ (*framed number code*(*smaller endpoint*(x, i)) ++ *framed number code*(*larger endpoint*(x, i))) ++ *framed number code*(*multiplicity*(x, i))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L138) · `OAI.AlgorithmicThinTrees.BinaryInput.encode`

## *binary-input multigraph*

Let x be a *binary input*. Let K = *inverse*(*edge numbering*(x)).

By definition, *binary-input multigraph*(x) = *multigraph with endpoints*((e ↦ *smaller endpoint*(x, the *first component* of K(e))), (e ↦ *larger endpoint*(x, the *first component* of K(e))), *looplessness proof*(x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L122) · `OAI.AlgorithmicThinTrees.BinaryInput.graph`

## *binary-input connectivity parameter*

*binary-input connectivity parameter* is a field of *binary input*: the entry of *binary input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L110) · `OAI.AlgorithmicThinTrees.BinaryInput.k` · field of `OAI.AlgorithmicThinTrees.BinaryInput`

## *binary-input vertex count*

*binary-input vertex count* is a field of *binary input*: the entry of *binary input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L108) · `OAI.AlgorithmicThinTrees.BinaryInput.n` · field of `OAI.AlgorithmicThinTrees.BinaryInput`

## *explicit input*

Let n, m and k be natural numbers. Let graph be an element of *loopless multigraph*(n, m).

Together, these make the *explicit input* whose *explicit-input vertex count* is n, whose *number of edges* is m, whose *explicit-input connectivity parameter* is k and whose *explicit-input multigraph* is graph.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L101) · `OAI.AlgorithmicThinTrees.ExplicitInput`

## *explicit-input encoding*

Let x be an *explicit input*.

By definition, *explicit-input encoding*(x) = ((*framed number code*(*explicit-input vertex count*(x)) ++ *framed number code*(*number of edges*(x))) ++ *framed number code*(*explicit-input connectivity parameter*(x))) ++ *concatenation*(*list of values*((i ∈ {0, …, *number of edges*(x) − 1} ↦ *framed number code*(*first endpoint*(*explicit-input multigraph*(x), i)) ++ *framed number code*(*second endpoint*(*explicit-input multigraph*(x), i))))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L132) · `OAI.AlgorithmicThinTrees.ExplicitInput.encode`

## *explicit-input multigraph*

*explicit-input multigraph* is a field of *explicit input*: the entry of *explicit input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L105) · `OAI.AlgorithmicThinTrees.ExplicitInput.graph` · field of `OAI.AlgorithmicThinTrees.ExplicitInput`

## *explicit-input connectivity parameter*

*explicit-input connectivity parameter* is a field of *explicit input*: the entry of *explicit input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L104) · `OAI.AlgorithmicThinTrees.ExplicitInput.k` · field of `OAI.AlgorithmicThinTrees.ExplicitInput`

## *explicit-input vertex count*

*explicit-input vertex count* is a field of *explicit input*: the entry of *explicit input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L102) · `OAI.AlgorithmicThinTrees.ExplicitInput.n` · field of `OAI.AlgorithmicThinTrees.ExplicitInput`

## *binary-multiplicity form*

Let x be a *binary input*.

Then *binary-multiplicity form*(x) is an *input*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L130) · `OAI.AlgorithmicThinTrees.Input.binary` · constructor of `OAI.AlgorithmicThinTrees.Input`

## *explicit form*

Let x be an *explicit input*.

Then *explicit form*(x) is an *input*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L129) · `OAI.AlgorithmicThinTrees.Input.explicit` · constructor of `OAI.AlgorithmicThinTrees.Input`

## *number of vertices*

All of the following hold:
- the *number of vertices* of *explicit form*(x_1) = *explicit-input vertex count*(x_1) for every *explicit input* x_1.
- the *number of vertices* of *binary-multiplicity form*(x_1) = *binary-input vertex count*(x_1) for every *binary input* x_1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L150) · `OAI.AlgorithmicThinTrees.Input.n`

## *thin tree encoding*

Let C ∈ ℝ. Let l be a list of Booleans.

All of the following hold:
- Let x_2 be an *explicit input*. The following are equivalent:
  - l is a *thin tree encoding* for *explicit form*(x_2) with constant C.
  - There is a list edges of elements of {0, …, *number of edges*(x_2) − 1} such that edges is *duplicate-free* and l = *explicit-input edge encoding*(x_2, edges) and *set of entries*(edges) is a *strong thin tree* of *explicit-input multigraph*(x_2) with constant C relative to *explicit-input connectivity parameter*(x_2).
- Let x_2 be a *binary input*. The following are equivalent:
  - l is a *thin tree encoding* for *binary-multiplicity form*(x_2) with constant C.
  - There is a list edges of elements of *edge copies*(x_2) such that edges is *duplicate-free* and l = *binary-input edge encoding*(x_2, edges) and *selected edges*(x_2, edges) is a *strong thin tree* of *binary-input multigraph*(x_2) with constant C relative to *binary-input connectivity parameter*(x_2).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L172) · `OAI.AlgorithmicThinTrees.TreeOutput`

## *instruction*

Let k and q be natural numbers. Let next be an optional element of {0, …, q − 1}. Let actions be a function from {0, …, k − 1} to *stack action*.

Together, these make the element of *instruction*(k, q) whose *next state* is next and whose *actions* are actions.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L53) · `OAI.CurrentKS.Instruction`

## *initial state*

*initial state* is a field of *stack machine*: the entry of *stack machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L62) · `OAI.CurrentKS.Machine.initial` · field of `OAI.CurrentKS.Machine`

## *input stack*

*input stack* is a field of *stack machine*: the entry of *stack machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L63) · `OAI.CurrentKS.Machine.inputStack` · field of `OAI.CurrentKS.Machine`

## *machine mk*

*machine mk* is the constructor of *stack machine*: the entry of *stack machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L59) · `OAI.CurrentKS.Machine.mk` · constructor of `OAI.CurrentKS.Machine`

## *number of stacks*

*number of stacks* is a field of *stack machine*: the entry of *stack machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L60) · `OAI.CurrentKS.Machine.stackCount` · field of `OAI.CurrentKS.Machine`

## *number of states*

*number of states* is a field of *stack machine*: the entry of *stack machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L61) · `OAI.CurrentKS.Machine.states` · field of `OAI.CurrentKS.Machine`

## *transition table*

*transition table* is a field of *stack machine*: the entry of *stack machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L65) · `OAI.CurrentKS.Machine.table` · field of `OAI.CurrentKS.Machine`

## *edge-connected*

Let n and m be natural numbers. Let G be an element of *loopless multigraph*(n, m). Let k ∈ ℕ.

By definition, G is k-*edge-connected* if and only if the following holds.

Let S be a finite set of elements of {0, …, n − 1}.

Suppose that S is *nonempty*. Suppose that S ≠ *full set*.

Then k ≤ #*cut*(G, *full set*, S).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L27) · `OAI.StrongThinTree.MultiGraph.EdgeConnected`

## *edge copies*

Let x be a *binary input*.

By definition, elements of *edge copies*(x) are elements of *dependent pair*((i ↦ the type {0, …, *multiplicity*(x, i) − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L117) · `OAI.AlgorithmicThinTrees.BinaryInput.Edge`

## *edge numbering*

Let x be a *binary input*.

By definition, *edge numbering*(x) = *enumeration*(*edge copies*(x)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L119) · `OAI.AlgorithmicThinTrees.BinaryInput.edgeEquiv`

## *binary-input edge encoding*

Let x be a *binary input*. Let edges be a list of elements of *edge copies*(x).

By definition, *binary-input edge encoding*(x, edges) = *concatenated images*((e ∈ *edge copies*(x) ↦ *framed number code*(↑(the *first component* of e)) ++ *framed number code*(↑(the *second component* of e))), edges).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L166) · `OAI.AlgorithmicThinTrees.BinaryInput.encodeEdges`

## *smaller endpoint*

*smaller endpoint* is a field of *binary input*: the entry of *binary input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L111) · `OAI.AlgorithmicThinTrees.BinaryInput.left` · field of `OAI.AlgorithmicThinTrees.BinaryInput`

## *binary input with*

*binary input with* is the constructor of *binary input*: the entry of *binary input* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L107) · `OAI.AlgorithmicThinTrees.BinaryInput.mk` · constructor of `OAI.AlgorithmicThinTrees.BinaryInput`

## *multiplicity*

*multiplicity* is a field of *binary input*: the entry of *binary input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L115) · `OAI.AlgorithmicThinTrees.BinaryInput.multiplicity` · field of `OAI.AlgorithmicThinTrees.BinaryInput`

## *number of edge classes*

*number of edge classes* is a field of *binary input*: the entry of *binary input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L109) · `OAI.AlgorithmicThinTrees.BinaryInput.p` · field of `OAI.AlgorithmicThinTrees.BinaryInput`

## *larger endpoint*

*larger endpoint* is a field of *binary input*: the entry of *binary input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L112) · `OAI.AlgorithmicThinTrees.BinaryInput.right` · field of `OAI.AlgorithmicThinTrees.BinaryInput`

## *selected edges*

Let x be a *binary input*. Let edges be a list of elements of *edge copies*(x).

By definition, *selected edges*(x, edges) = *image under embedding*(*underlying embedding*(*edge numbering*(x)), *set of entries*(edges)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L169) · `OAI.AlgorithmicThinTrees.BinaryInput.selected`

## *explicit-input edge encoding*

Let x be an *explicit input*. Let edges be a list of elements of {0, …, *number of edges*(x) − 1}.

By definition, *explicit-input edge encoding*(x, edges) = *concatenated images*((e ∈ {0, …, *number of edges*(x) − 1} ↦ *framed number code*(e)), edges).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L163) · `OAI.AlgorithmicThinTrees.ExplicitInput.encodeEdges`

## *number of edges*

*number of edges* is a field of *explicit input*: the entry of *explicit input* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L103) · `OAI.AlgorithmicThinTrees.ExplicitInput.m` · field of `OAI.AlgorithmicThinTrees.ExplicitInput`

## *explicit input with*

*explicit input with* is the constructor of *explicit input*: the entry of *explicit input* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L101) · `OAI.AlgorithmicThinTrees.ExplicitInput.mk` · constructor of `OAI.AlgorithmicThinTrees.ExplicitInput`

## *strong thin tree*

Let n and m be natural numbers. Let C ∈ ℝ. Let k ∈ ℕ. Let G be an element of *loopless multigraph*(n, m). Let T be a finite set of elements of {0, …, m − 1}.

By definition, T is a *strong thin tree* of G with constant C relative to k if and only if the following holds.

All of the following hold:
- T is a *spanning tree* of G.
- Let S be a finite set of elements of {0, …, n − 1}. Suppose that S is *nonempty*. Suppose that S ≠ *full set*. Then #*cut*(G, T, S) ≤ (C / k) · #*cut*(G, *full set*, S).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L158) · `OAI.AlgorithmicThinTrees.ThinTree`

## *configuration with*

*configuration with* is the constructor of *configuration*: the entry of *configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L67) · `OAI.CurrentKS.Config.mk`

## *actions*

*actions* is a field of *instruction*: the entry of *instruction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L55) · `OAI.CurrentKS.Instruction.actions` · field of `OAI.CurrentKS.Instruction`

## *halting instruction*

Let k and q be natural numbers.

By definition, *halting instruction*(k, q) = (the *instruction* whose *next state* is *none* and whose *actions* are (the constant function *stay*)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L57) · `OAI.CurrentKS.Instruction.halt`

## *instruction mk*

*instruction mk* is the constructor of *instruction*: the entry of *instruction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L53) · `OAI.CurrentKS.Instruction.mk` · constructor of `OAI.CurrentKS.Instruction`

## *next state*

*next state* is a field of *instruction*: the entry of *instruction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L54) · `OAI.CurrentKS.Instruction.next` · field of `OAI.CurrentKS.Instruction`

## *stack action*

All of the following hold:
- *stay* is a *stack action*.
- *pop* is a *stack action*.
- *push*(bit) is a *stack action* for every Boolean bit.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L42) · `OAI.CurrentKS.StackAction`

## *apply*

Let l be a list of Booleans.

All of the following hold:
- *apply*(*stay*, l) = l.
- *apply*(*pop*, l) = *tail*(l).
- *apply*(*push*(b), l) = *list with head*(b, l) for every Boolean b.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L48) · `OAI.CurrentKS.StackAction.apply`

## *framed number code*

Let n ∈ ℕ.

By definition, *framed number code*(n) = *framed code*(*binary representation*(n)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L40) · `OAI.CurrentKS.encodeNat`

## *code of the stack tops*

All of the following hold:
- *code of the stack tops*(0, x_2) = 0 for every function x_2 from {0, …, 0 − 1} to lists of Booleans.
- Let k ∈ ℕ. Let s be a function from {0, …, k} to lists of Booleans. Then *code of the stack tops*(k + 1, s) = *top symbol code*(s(0)) + 3 · *code of the stack tops*(k, (j ↦ s(*successor*(j)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L76) · `OAI.CurrentKS.headsCode`

## *loopless multigraph*

Let n and m be natural numbers. Let left and right be functions from {0, …, m − 1} to {0, …, n − 1}.

Suppose that left(e) ≠ right(e) for every e ∈ {0, …, m − 1}.

Together, these make the element of *loopless multigraph*(n, m) whose *first endpoint* is left and whose *second endpoint* is right.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L9) · `OAI.StrongThinTree.MultiGraph`

## *cut*

*Setting A.* Let S be a finite set of elements of {0, …, n − 1}.

By definition, *cut*(G, T, S) = {e ∈ T : (*first endpoint*(G, e) ∈ S and *second endpoint*(G, e) ∉ S) or (*second endpoint*(G, e) ∈ S and *first endpoint*(G, e) ∉ S)}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L16) · `OAI.StrongThinTree.MultiGraph.cut`

## *first endpoint*

*first endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L10) · `OAI.StrongThinTree.MultiGraph.left` · field of `OAI.StrongThinTree.MultiGraph`

## *multigraph with endpoints*

*multigraph with endpoints* is the constructor of *loopless multigraph*: the entry of *loopless multigraph* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L9) · `OAI.StrongThinTree.MultiGraph.mk` · constructor of `OAI.StrongThinTree.MultiGraph`

## *second endpoint*

*second endpoint* is a field of *loopless multigraph*: the entry of *loopless multigraph* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L11) · `OAI.StrongThinTree.MultiGraph.right` · field of `OAI.StrongThinTree.MultiGraph`

## *pop*

*pop* is a *stack action*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L44) · `OAI.CurrentKS.StackAction.pop` · constructor of `OAI.CurrentKS.StackAction`

## *push*

Let bit be a Boolean.

Then *push*(bit) is a *stack action*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L45) · `OAI.CurrentKS.StackAction.push` · constructor of `OAI.CurrentKS.StackAction`

## *stay*

*stay* is a *stack action*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L43) · `OAI.CurrentKS.StackAction.stay` · constructor of `OAI.CurrentKS.StackAction`

## *framed code*

All of the following hold:
- *framed code*([]) = [*true*].
- Let b be a Boolean. Let bs be a list of Booleans. Then *framed code*(*list with head*(b, bs)) = *list with head*(*false*, *list with head*(b, *framed code*(bs))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L36) · `OAI.CurrentKS.frame`

## *top symbol code*

All of the following hold:
- *top symbol code*([]) = 0.
- *top symbol code*(*list with head*(*false*, tail)) = 1 for every list tail of Booleans.
- *top symbol code*(*list with head*(*true*, tail)) = 2 for every list tail of Booleans.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L71) · `OAI.CurrentKS.topCode`

## *spanning tree*

*Setting A.*

By definition, T is a *spanning tree* of G if and only if the following holds.

All of the following hold:
- T *connects* G.
- For every e ∈ T, it is not the case that *without element*(T, e) *connects* G.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L24) · `OAI.StrongThinTree.MultiGraph.SpanningTree`

## *connects*

*Setting A.*

By definition, T *connects* G if and only if the following holds.

Let S be a finite set of elements of {0, …, n − 1}.

Suppose that S is *nonempty*. Suppose that S ≠ *full set*.

Then *cut*(G, T, S) is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/AlgorithmicThinTrees.lean#L21) · `OAI.StrongThinTree.MultiGraph.Connected`

## Labels without a checked definition

- *configuration* `OAI.CurrentKS.Config`: no checked reading yet (Lean: elaboration error: unexpected token 'stacks'; expected '_' or identifier)
- *initial configuration* `OAI.CurrentKS.Machine.init`: no checked reading yet (Lean: elaboration error: unexpected token 'stacks'; expected ')', '↑', '↥', '⇑' or term)
- *step* `OAI.CurrentKS.Machine.step`: no checked reading yet (Lean: elaboration error: unexpected token 'stacks'; expected ')', '↑', '↥', '⇑' or term)

## Labels

| Label | Lean constant |
|---|---|
| *actions* | `OAI.CurrentKS.Instruction.actions` |
| *apply* | `OAI.CurrentKS.StackAction.apply` |
| *binary input* | `OAI.AlgorithmicThinTrees.BinaryInput` |
| *binary input with* | `OAI.AlgorithmicThinTrees.BinaryInput.mk` |
| *binary representation* | `Computability.encodeNat` |
| *binary-input connectivity parameter* | `OAI.AlgorithmicThinTrees.BinaryInput.k` |
| *binary-input edge encoding* | `OAI.AlgorithmicThinTrees.BinaryInput.encodeEdges` |
| *binary-input encoding* | `OAI.AlgorithmicThinTrees.BinaryInput.encode` |
| *binary-input multigraph* | `OAI.AlgorithmicThinTrees.BinaryInput.graph` |
| *binary-input vertex count* | `OAI.AlgorithmicThinTrees.BinaryInput.n` |
| *binary-multiplicity form* | `OAI.AlgorithmicThinTrees.Input.binary` |
| *code of the stack tops* | `OAI.CurrentKS.headsCode` |
| *concatenated images* | `List.flatMap` |
| *concatenation* | `List.flatten` |
| *configuration* | `OAI.CurrentKS.Config` |
| *configuration with* | `OAI.CurrentKS.Config.mk` |
| *connects* | `OAI.StrongThinTree.MultiGraph.Connected` |
| *correct output* | `OAI.AlgorithmicThinTrees.GoodOutput` |
| *cut* | `OAI.StrongThinTree.MultiGraph.cut` |
| *dependent pair* | `Sigma` |
| *duplicate-free* | `List.Nodup` |
| *edge copies* | `OAI.AlgorithmicThinTrees.BinaryInput.Edge` |
| *edge numbering* | `OAI.AlgorithmicThinTrees.BinaryInput.edgeEquiv` |
| *edge-connected* | `OAI.StrongThinTree.MultiGraph.EdgeConnected` |
| *enumeration* | `Fintype.equivFin` |
| *explicit form* | `OAI.AlgorithmicThinTrees.Input.explicit` |
| *explicit input* | `OAI.AlgorithmicThinTrees.ExplicitInput` |
| *explicit input with* | `OAI.AlgorithmicThinTrees.ExplicitInput.mk` |
| *explicit-input connectivity parameter* | `OAI.AlgorithmicThinTrees.ExplicitInput.k` |
| *explicit-input edge encoding* | `OAI.AlgorithmicThinTrees.ExplicitInput.encodeEdges` |
| *explicit-input encoding* | `OAI.AlgorithmicThinTrees.ExplicitInput.encode` |
| *explicit-input multigraph* | `OAI.AlgorithmicThinTrees.ExplicitInput.graph` |
| *explicit-input vertex count* | `OAI.AlgorithmicThinTrees.ExplicitInput.n` |
| *false* | `Bool.false` |
| *first component* | `Sigma.fst` |
| *first endpoint* | `OAI.StrongThinTree.MultiGraph.left` |
| *framed code* | `OAI.CurrentKS.frame` |
| *framed number code* | `OAI.CurrentKS.encodeNat` |
| *full set* | `Finset.univ` |
| *halting instruction* | `OAI.CurrentKS.Instruction.halt` |
| *image under embedding* | `Finset.map` |
| *initial configuration* | `OAI.CurrentKS.Machine.init` |
| *initial state* | `OAI.CurrentKS.Machine.initial` |
| *injective* | `Function.Injective` |
| *input* | `OAI.AlgorithmicThinTrees.Input` |
| *input encoding* | `OAI.AlgorithmicThinTrees.Input.encode` |
| *input length* | `OAI.AlgorithmicThinTrees.Input.length` |
| *input stack* | `OAI.CurrentKS.Machine.inputStack` |
| *instruction* | `OAI.CurrentKS.Instruction` |
| *instruction mk* | `OAI.CurrentKS.Instruction.mk` |
| *inverse* | `Equiv.symm` |
| *larger endpoint* | `OAI.AlgorithmicThinTrees.BinaryInput.right` |
| *list length* | `List.length` |
| *list of values* | `List.ofFn` |
| *list with head* | `List.cons` |
| *loopless multigraph* | `OAI.StrongThinTree.MultiGraph` |
| *looplessness proof* | `OAI.AlgorithmicThinTrees.BinaryInput.graph._proof_1` |
| *machine mk* | `OAI.CurrentKS.Machine.mk` |
| *multigraph with endpoints* | `OAI.StrongThinTree.MultiGraph.mk` |
| *multiplicity* | `OAI.AlgorithmicThinTrees.BinaryInput.multiplicity` |
| *next state* | `OAI.CurrentKS.Instruction.next` |
| *none* | `Option.none` |
| *nonempty* | `Finset.Nonempty` |
| *number of edge classes* | `OAI.AlgorithmicThinTrees.BinaryInput.p` |
| *number of edges* | `OAI.AlgorithmicThinTrees.ExplicitInput.m` |
| *number of stacks* | `OAI.CurrentKS.Machine.stackCount` |
| *number of states* | `OAI.CurrentKS.Machine.states` |
| *number of vertices* | `OAI.AlgorithmicThinTrees.Input.n` |
| *output stack* | `OAI.CurrentKS.Machine.outputStack` |
| *pop* | `OAI.CurrentKS.StackAction.pop` |
| *push* | `OAI.CurrentKS.StackAction.push` |
| *run* | `OAI.CurrentKS.Machine.run` |
| *second component* | `Sigma.snd` |
| *second endpoint* | `OAI.StrongThinTree.MultiGraph.right` |
| *selected edges* | `OAI.AlgorithmicThinTrees.BinaryInput.selected` |
| *set of entries* | `List.toFinset` |
| *smaller endpoint* | `OAI.AlgorithmicThinTrees.BinaryInput.left` |
| *spanning tree* | `OAI.StrongThinTree.MultiGraph.SpanningTree` |
| *stack action* | `OAI.CurrentKS.StackAction` |
| *stack contents* | `OAI.CurrentKS.Config.stacks` |
| *stack machine* | `OAI.CurrentKS.Machine` |
| *state* | `OAI.CurrentKS.Config.state` |
| *stay* | `OAI.CurrentKS.StackAction.stay` |
| *step* | `OAI.CurrentKS.Machine.step` |
| *strong thin tree* | `OAI.AlgorithmicThinTrees.ThinTree` |
| *strong thin trees in deterministic polynomial time* | `OAI.AlgorithmicThinTrees.AlgorithmicStrongThinTrees` |
| *successor* | `Fin.succ` |
| *tail* | `List.tail` |
| *thin tree encoding* | `OAI.AlgorithmicThinTrees.TreeOutput` |
| *top symbol code* | `OAI.CurrentKS.topCode` |
| *transition table* | `OAI.CurrentKS.Machine.table` |
| *true* | `Bool.true` |
| *underlying embedding* | `Equiv.toEmbedding` |
| *valid* | `OAI.AlgorithmicThinTrees.Valid` |
| *without element* | `Finset.erase` |
