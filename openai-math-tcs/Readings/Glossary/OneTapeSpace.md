# Glossary · One-tape time simulation in two-fifths-power space (result 137)

Definitions of the labels in [the OneTapeSpace readings](../OneTapeSpace.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting B

Let X be a type. Let M be an element of *one-tape machine*(X).

### Setting C

Let X, J and Y be types. Let M be an element of *work-tape machine*(X, J, Y).

### Setting D

Let X and J be types. Let r be an element of *input head positions*(J). Let i be an element of *input data*(X, J).

## *argument tag*

All of the following hold:
- x ∈ [*time cap*, *head tag*, *sign*, *magnitude*] for every *argument tag* x.
- *time cap* ≠ *head tag*.
- *time cap* ≠ *sign*.
- *time cap* ≠ *magnitude*.
- *head tag* ≠ *sign*.
- *head tag* ≠ *magnitude*.
- *sign* ≠ *magnitude*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L223) · `OAI.Fifths.Single.Arg`

## *argument word*

*argument word* is a field of *input data*: the entry of *input data* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L53) · `OAI.Fifths.Inputs.arg` · field of `OAI.Fifths.Inputs`

## *binary input*

Let X and J be types. Let pub be a word over X. Let f be a function from J to ℕ.

By definition, *binary input*(pub, f) = (the *input data* whose *public word* is pub and whose *argument word* is (j ↦ the *binary digits* of f(j))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L213) · `OAI.Fifths.binaryIn`

## *control state set*

*control state set* is a field of *one-tape machine*: the entry of *one-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L156) · `OAI.Fifths.Single.Q` · field of `OAI.Fifths.Single`

## *input data*

Let X and J be types. Let publicWord be a word over X. Let arg be a function from J to lists of Booleans.

Together, these make the element of *input data*(X, J) whose *public word* is publicWord and whose *argument word* is arg.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L51) · `OAI.Fifths.Inputs`

## *one-tape machine*

Let X and Q be types. Assume that Q is *finitely enumerated*. Let A be a finite type. Let beginState be an element of Q. Let halted be a function from Q to Bool. Let heads ∈ ℕ. Let program be a function from Q, A and ({0, …, heads − 1} → A) to *one-tape action*(Q, A, heads). Let sensor be a function from words over X, optional elements of {0, …, heads − 1} and ℤ to A.

Together, these make the element of *one-tape machine*(X) whose *control state set* is Q, whose *tape alphabet* is A, whose *initial state* is beginState, whose *halting flag* is halted, whose *number of input heads* is heads, whose *program* is program and whose *input contents* are sensor.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L155) · `OAI.Fifths.Single`

## *outcome at time*

*Setting B.* Let x be a word over X. Let n ∈ ℕ.

By definition, *outcome at time*(M, x, n) = *outcome of state*(M, *current control state*(*configuration at time*(M, x, n))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L198) · `OAI.Fifths.Single.outcome`

## *polylogarithmic-space access*

*Setting B.* Let A be an element of *accessor machine*(M). Let p and q be real numbers. Let x be a word over X. Let T ∈ ℕ.

By definition, *polylogarithmic-space access*(M, A, p, q, x, T) if and only if the following holds.

Let h be an element of *optional head index*(M). Let l ∈ ℤ.

Suppose that l is *within distance* T.

Then there is s ∈ ℕ such that s ≤ p · *log*(T)<sup>q</sup> and A *returns* *input contents*(M, x, h, l) on *binary input*(x, *argument value*(M, T, h, l)) within s bits.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L246) · `OAI.Fifths.Single.Access`

## *public word*

*public word* is a field of *input data*: the entry of *input data* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L52) · `OAI.Fifths.Inputs.publicWord` · field of `OAI.Fifths.Inputs`

## *returns*

*Setting C.* Let i be an element of *input data*(X, J). Let y be an element of Y. Let S ∈ ℕ.

By definition, M *returns* y on i within S bits if and only if the following holds.

There is an element w of *space window*(M) with the following properties:
- *number of window bits*(w) ≤ S.
- There is an element t of *machine configuration*(M) such that *machine step*(M, i) *runs* from *initial machine configuration*(M) to t with result y staying within *inside the window*(w).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L142) · `OAI.Fifths.TM.Within`

## *tape alphabet*

*tape alphabet* is a field of *one-tape machine*: the entry of *one-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L158) · `OAI.Fifths.Single.A` · field of `OAI.Fifths.Single`

## *work-tape machine*

Let X, J, Y and Q be types. Assume that Q is *finite*. Let K be a finite type. Let W be a function from K to Type. Assume that W(k) is *finitely enumerated* for every element k of K. Let blank be a function assigning to each element k of K an element of W(k). Let start be an element of Q. Let table be a function from Q, *scanned input symbols*(X, J) and ((k : K) → W(k)) to (Y ⊕ *machine action*(Q, J, K, W)).

Together, these make the element of *work-tape machine*(X, J, Y) whose *state set* is Q, whose *work tape index set* is K, whose *work tape alphabet* is W, whose *blank* is blank, whose *start state* is start and whose *transition table* is table.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L97) · `OAI.Fifths.TM`

## *log*

Let T ∈ ℕ.

By definition, *log*(T) = *natural logarithm*(T + 2) / *natural logarithm*(2).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L239) · `OAI.Fifths.Cost.Log`

## *inputs mk*

*inputs mk* is the constructor of *input data*: the entry of *input data* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L51) · `OAI.Fifths.Inputs.mk` · constructor of `OAI.Fifths.Inputs`

## *scanned input symbols*

Let X and J be types. Let sx be an element of *marked symbol*(X). Let sarg be a function from J to *marked symbol*(the type Bool).

Together, these make the element of *scanned input symbols*(X, J) whose *public symbol* is sx and whose *argument symbols* are sarg.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L59) · `OAI.Fifths.Reads`

## *runs*

Let σ and Y be types. Let f be a function from σ to (Y ⊕ σ). Let P be a function from σ to Prop. Let s be an element of σ.

All of the following hold:
- `stop`: Let y be an element of Y. Suppose that P(s). Suppose that f(s) = *left injection*(y). Then f *runs* from s to s with result y staying within P.
- `step`: Let s' and t be elements of σ. Let y be an element of Y. Suppose that P(s). Suppose that f(s) = *right injection*(s'). Suppose that f *runs* from s' to t with result y staying within P. Then f *runs* from s to t with result y staying within P.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L45) · `OAI.Fifths.Runs`

## *time cap*

*time cap* is an *argument tag*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L224) · `OAI.Fifths.Single.Arg.cap` · constructor of `OAI.Fifths.Single.Arg`

## *magnitude*

*magnitude* is an *argument tag*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L224) · `OAI.Fifths.Single.Arg.magnitude` · constructor of `OAI.Fifths.Single.Arg`

## *sign*

*sign* is an *argument tag*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L224) · `OAI.Fifths.Single.Arg.minus` · constructor of `OAI.Fifths.Single.Arg`

## *head tag*

*head tag* is an *argument tag*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L224) · `OAI.Fifths.Single.Arg.tag` · constructor of `OAI.Fifths.Single.Arg`

## *current control state*

*current control state* is a field of *one-tape configuration*: the entry of *one-tape configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L175) · `OAI.Fifths.Single.At.state` · field of `OAI.Fifths.Single.At`

## *within distance*

Let t ∈ ℕ. Let q ∈ ℤ.

By definition, q is *within distance* t if and only if the following holds.

−t ≤ q ≤ t.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L201) · `OAI.Fifths.Single.Inside`

## *accessor machine*

*Setting B.*

By definition, elements of *accessor machine*(M) are elements of *work-tape machine*(X, *argument tag*, *tape alphabet*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L229) · `OAI.Fifths.Single.Sym`

## *optional head index*

*Setting B.*

By definition, elements of *optional head index*(M) are optional elements of {0, …, *number of input heads*(M) − 1}.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L172) · `OAI.Fifths.Single.Tag`

## *argument value*

*Setting B.* Let T ∈ ℕ. Let h be an element of *optional head index*(M). Let p ∈ ℤ.

Then *argument value*(M, T, h, p, *time cap*) = T, *argument value*(M, T, h, p, *head tag*) = *enumeration index*(h), *argument value*(M, T, h, p, *sign*) = *zero-one value*((*true* if p < 0, and *false* otherwise)) and *argument value*(M, T, h, p, *magnitude*) = *absolute value*(p).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L231) · `OAI.Fifths.Single.arg`

## *configuration at time*

*Setting B.* Let x be a word over X. Let t ∈ ℕ.

Then *configuration at time*(M, x, t) = *primitive recursion*(*initial one-tape configuration*(M, x), (the constant function (s ↦ *next one-tape configuration*(M, x, s))), t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L192) · `OAI.Fifths.Single.atTime`

## *initial state*

*initial state* is a field of *one-tape machine*: the entry of *one-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L160) · `OAI.Fifths.Single.beginState` · field of `OAI.Fifths.Single`

## *outcome of state*

*Setting B.* Let q be an element of *control state set*(M).

By definition, *outcome of state*(M, q) = (q, *halting flag*(M, q)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L196) · `OAI.Fifths.Single.finish`

## *halting flag*

*halting flag* is a field of *one-tape machine*: the entry of *one-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L161) · `OAI.Fifths.Single.halted` · field of `OAI.Fifths.Single`

## *number of input heads*

*number of input heads* is a field of *one-tape machine*: the entry of *one-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L162) · `OAI.Fifths.Single.heads` · field of `OAI.Fifths.Single`

## *single mk*

*single mk* is the constructor of *one-tape machine*: the entry of *one-tape machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L155) · `OAI.Fifths.Single.mk` · constructor of `OAI.Fifths.Single`

## *program*

*program* is a field of *one-tape machine*: the entry of *one-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L163) · `OAI.Fifths.Single.program` · field of `OAI.Fifths.Single`

## *input contents*

*input contents* is a field of *one-tape machine*: the entry of *one-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L164) · `OAI.Fifths.Single.sensor` · field of `OAI.Fifths.Single`

## *one-tape action*

Let Q and A be types. Let r ∈ ℕ. Let out be an element of Q. Let write be an element of *write-move instruction*(A). Let others be a function from {0, …, r − 1} to *head direction*.

Together, these make the element of *one-tape action*(Q, A, r) whose *successor state* is out, whose *tape action* is write and whose *input head moves* are others.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L150) · `OAI.Fifths.SingleAct`

## *machine action*

Let Q, J and K be types. Let W be a function from K to Type. Let next be an element of Q. Let advance be an element of *input head motion*(J). Let moves be a function assigning to each element k of K an element of *write-move instruction*(W(k)).

Together, these make the element of *machine action*(Q, J, K, W) whose *next state* is next, whose *advance of input heads* is advance and whose *work tape actions* are moves.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L92) · `OAI.Fifths.TAction`

## *machine configuration*

*Setting C.* Let state be an element of *state set*(M). Let ro be an element of *input head positions*(J). Let work be a function assigning to each element k of *work tape index set*(M) an element of *tape*(*work tape alphabet*(M, k)).

Together, these make the element of *machine configuration*(M) whose *machine state* is state, whose *input heads* are ro and whose *work tapes* are work.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L113) · `OAI.Fifths.TM.Cfg`

## *work tape index set*

*work tape index set* is a field of *work-tape machine*: the entry of *work-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L100) · `OAI.Fifths.TM.K` · field of `OAI.Fifths.TM`

## *state set*

*state set* is a field of *work-tape machine*: the entry of *work-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L98) · `OAI.Fifths.TM.Q` · field of `OAI.Fifths.TM`

## *work tape alphabet*

*work tape alphabet* is a field of *work-tape machine*: the entry of *work-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L102) · `OAI.Fifths.TM.W` · field of `OAI.Fifths.TM`

## *space window*

*Setting C.* Let l and h be functions from *work tape index set*(M) to ℕ.

Together, these make the element of *space window*(M) whose *left extent* is l and whose *right extent* is h.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L127) · `OAI.Fifths.TM.Window`

## *number of window bits*

*Setting C.* Let w be an element of *space window*(M).

By definition, *number of window bits*(w) = (the sum of ((*left extent*(w, k) + *right extent*(w, k) + 1) · *bits per cell*(M, k)) over all elements k of *work tape index set*(M)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L138) · `OAI.Fifths.TM.Window.bits`

## *inside the window*

*Setting C.* Let w be an element of *space window*(M). Let s be an element of *machine configuration*(M).

By definition, s is *inside the window* w if and only if the following holds.

Let k be an element of *work tape index set*(M).

Then −*left extent*(w, k) ≤ *head position*(*work tapes*(s, k)) and *head position*(*work tapes*(s, k)) ≤ *right extent*(w, k).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L135) · `OAI.Fifths.TM.Window.ok`

## *blank*

*blank* is a field of *work-tape machine*: the entry of *work-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L104) · `OAI.Fifths.TM.blank` · field of `OAI.Fifths.TM`

## *initial machine configuration*

*Setting C.*

By definition, *initial machine configuration*(M) = (the *machine configuration* whose *machine state* is *start state*(M), whose *input heads* are *home positions*(J) and whose *work tapes* are (k ↦ *constant tape*(*blank*(M, k)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L118) · `OAI.Fifths.TM.initial`

## *TM mk*

*TM mk* is the constructor of *work-tape machine*: the entry of *work-tape machine* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L97) · `OAI.Fifths.TM.mk` · constructor of `OAI.Fifths.TM`

## *start state*

*start state* is a field of *work-tape machine*: the entry of *work-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L105) · `OAI.Fifths.TM.start` · field of `OAI.Fifths.TM`

## *machine step*

*Setting C.* Let i be an element of *input data*(X, J). Let s be an element of *machine configuration*(M). Let R = *input heads*(s).

Then *machine step*(M, i, s) = (*left injection*(y) if *transition table*(M, *machine state*(s), *symbols under input heads*(R, i), (k ↦ *symbol under head*(*work tapes*(s, k)))) = *left injection*(y), and *right injection*((the *machine configuration* whose *machine state* is *next state*(a), whose *input heads* are *moved input heads*(R, i, *advance of input heads*(a)) and whose *work tapes* are (k ↦ *tape after action*(*work tapes*(s, k), *work tape actions*(a, k))))) if *transition table*(M, *machine state*(s), *symbols under input heads*(R, i), (k ↦ *symbol under head*(*work tapes*(s, k)))) = *right injection*(a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L121) · `OAI.Fifths.TM.step`

## *transition table*

*transition table* is a field of *work-tape machine*: the entry of *work-tape machine* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L106) · `OAI.Fifths.TM.table` · field of `OAI.Fifths.TM`

## *input head motion*

Let J be a type. Let dx be a *head direction*. Let darg be a function from J to *head direction*.

Together, these make the element of *input head motion*(J) whose *public head move* is dx and whose *argument head moves* are darg.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L63) · `OAI.Fifths.Advances`

## *head direction*

All of the following hold:
- x ∈ [*move left*, *no move*, *move right*] for every *head direction* x.
- *move left* ≠ *no move*.
- *move left* ≠ *move right*.
- *no move* ≠ *move right*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L11) · `OAI.Fifths.Dir`

## *enumeration index*

Let A be a finite type. Let a be an element of A.

By definition, *enumeration index*(a) = *enumeration*(A)(a).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L209) · `OAI.Fifths.Entry.code`

## *marked symbol*

Let A be a type.

All of the following hold:
- *left end marker*(A) is an element of *marked symbol*(A).
- *input letter*(a) is an element of *marked symbol*(A) for every element a of A.
- *right end marker*(A) is an element of *marked symbol*(A).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L24) · `OAI.Fifths.Mark`

## *input head positions*

Let J be a type. Let px ∈ ℕ. Let parg be a function from J to ℕ.

Together, these make the element of *input head positions*(J) whose *public head position* is px and whose *argument head positions* are parg.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L55) · `OAI.Fifths.Readers`

## *home positions*

Let J be a type.

By definition, *home positions*(J) = (the *input head positions* whose *public head position* is 0 and whose *argument head positions* are (the constant function 0)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L69) · `OAI.Fifths.Readers.home`

## *symbols under input heads*

*Setting D.*

By definition, *symbols under input heads*(r, i) = (the *scanned input symbols* whose *public symbol* is *symbol at position*(*public word*(i), *public head position*(r)) and whose *argument symbols* are (j ↦ *symbol at position*(*argument word*(i, j), *argument head positions*(r, j)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L70) · `OAI.Fifths.Readers.see`

## *moved input heads*

*Setting D.* Let a be an element of *input head motion*(J).

By definition, *moved input heads*(r, i, a) = (the *input head positions* whose *public head position* is *head position after move*(*public word*(i), *public head position*(r), *public head move*(a)) and whose *argument head positions* are (j ↦ *head position after move*(*argument word*(i, j), *argument head positions*(r, j), *argument head moves*(a, j)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L72) · `OAI.Fifths.Readers.walk`

## *reads mk*

*reads mk* is the constructor of *scanned input symbols*: the entry of *scanned input symbols* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L59) · `OAI.Fifths.Reads.mk` · constructor of `OAI.Fifths.Reads`

## *argument symbols*

*argument symbols* is a field of *scanned input symbols*: the entry of *scanned input symbols* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L61) · `OAI.Fifths.Reads.sarg` · field of `OAI.Fifths.Reads`

## *public symbol*

*public symbol* is a field of *scanned input symbols*: the entry of *scanned input symbols* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L60) · `OAI.Fifths.Reads.sx` · field of `OAI.Fifths.Reads`

## *one-tape configuration*

*Setting B.* Let state be an element of *control state set*(M). Let tape be an element of *tape*(*tape alphabet*(M)). Let ro be a function from {0, …, *number of input heads*(M) − 1} to ℤ.

Together, these make the element of *one-tape configuration*(M) whose *current control state* is state, whose *writable tape* is tape and whose *input head locations* are ro.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L174) · `OAI.Fifths.Single.At`

## *input head locations*

*input head locations* is a field of *one-tape configuration*: the entry of *one-tape configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L177) · `OAI.Fifths.Single.At.ro` · field of `OAI.Fifths.Single.At`

## *writable tape*

*writable tape* is a field of *one-tape configuration*: the entry of *one-tape configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L176) · `OAI.Fifths.Single.At.tape` · field of `OAI.Fifths.Single.At`

## *initial one-tape configuration*

*Setting B.* Let x be a word over X.

By definition, *initial one-tape configuration*(M, x) = (the *one-tape configuration* whose *current control state* is *initial state*(M), whose *writable tape* is (the *tape* whose *head position* is 0 and whose *tape symbols* are *input contents*(M, x, *none*)) and whose *input head locations* are (the constant function 0)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L185) · `OAI.Fifths.Single.initial`

## *next one-tape configuration*

*Setting B.* Let x be a word over X. Let s be an element of *one-tape configuration*(M). Let t = *one-tape action of state*(M, *current control state*(s), *symbol under head*(*writable tape*(s)), (i ↦ *input contents*(M, x, *some*(i), *input head locations*(s, i)))).

Then *next one-tape configuration*(M, x, s) = (the *one-tape configuration* whose *current control state* is *successor state*(t), whose *writable tape* is *tape after action*(*writable tape*(s), *tape action*(t)) and whose *input head locations* are (i ↦ *input head locations*(s, i) + *displacement*(*input head moves*(t, i)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L188) · `OAI.Fifths.Single.next`

## *single act mk*

*single act mk* is the constructor of *one-tape action*: the entry of *one-tape action* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L150) · `OAI.Fifths.SingleAct.mk` · constructor of `OAI.Fifths.SingleAct`

## *input head moves*

*input head moves* is a field of *one-tape action*: the entry of *one-tape action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L153) · `OAI.Fifths.SingleAct.others` · field of `OAI.Fifths.SingleAct`

## *successor state*

*successor state* is a field of *one-tape action*: the entry of *one-tape action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L151) · `OAI.Fifths.SingleAct.out` · field of `OAI.Fifths.SingleAct`

## *tape action*

*tape action* is a field of *one-tape action*: the entry of *one-tape action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L152) · `OAI.Fifths.SingleAct.write` · field of `OAI.Fifths.SingleAct`

## *advance of input heads*

*advance of input heads* is a field of *machine action*: the entry of *machine action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L94) · `OAI.Fifths.TAction.advance` · field of `OAI.Fifths.TAction`

## *T action mk*

*T action mk* is the constructor of *machine action*: the entry of *machine action* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L92) · `OAI.Fifths.TAction.mk` · constructor of `OAI.Fifths.TAction`

## *work tape actions*

*work tape actions* is a field of *machine action*: the entry of *machine action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L95) · `OAI.Fifths.TAction.moves` · field of `OAI.Fifths.TAction`

## *next state*

*next state* is a field of *machine action*: the entry of *machine action* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L93) · `OAI.Fifths.TAction.next` · field of `OAI.Fifths.TAction`

## *cfg mk*

*cfg mk* is the constructor of *machine configuration*: the entry of *machine configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L113) · `OAI.Fifths.TM.Cfg.mk` · constructor of `OAI.Fifths.TM.Cfg`

## *input heads*

*input heads* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L115) · `OAI.Fifths.TM.Cfg.ro` · field of `OAI.Fifths.TM.Cfg`

## *machine state*

*machine state* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L114) · `OAI.Fifths.TM.Cfg.state` · field of `OAI.Fifths.TM.Cfg`

## *work tapes*

*work tapes* is a field of *machine configuration*: the entry of *machine configuration* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L116) · `OAI.Fifths.TM.Cfg.work` · field of `OAI.Fifths.TM.Cfg`

## *right extent*

*right extent* is a field of *space window*: the entry of *space window* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L129) · `OAI.Fifths.TM.Window.h` · field of `OAI.Fifths.TM.Window`

## *left extent*

*left extent* is a field of *space window*: the entry of *space window* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L128) · `OAI.Fifths.TM.Window.l` · field of `OAI.Fifths.TM.Window`

## *window mk*

*window mk* is the constructor of *space window*: the entry of *space window* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L127) · `OAI.Fifths.TM.Window.mk` · constructor of `OAI.Fifths.TM.Window`

## *bits per cell*

*Setting C.* Let k be an element of *work tape index set*(M).

By definition, *bits per cell*(M, k) = max(1, *bit length*(((the number of elements of *work tape alphabet*(M, k)) − 1)₊)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L131) · `OAI.Fifths.TM.width`

## *tape*

Let A be a type. Let pos ∈ ℤ. Let sym be a function from ℤ to A.

Together, these make the element of *tape*(A) whose *head position* is pos and whose *tape symbols* are sym.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L76) · `OAI.Fifths.Tape`

## *constant tape*

Let A be a type. Let a be an element of A.

By definition, *constant tape*(a) = (the *tape* whose *head position* is 0 and whose *tape symbols* are (the constant function a)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L86) · `OAI.Fifths.Tape.init`

## *tape after action*

Let A be a type. Let w be an element of *tape*(A). Let m be an element of *write-move instruction*(A).

By definition, *tape after action*(w, m) = (the *tape* whose *head position* is *head position*(w) + *displacement*(*move direction*(m)) and whose *tape symbols* are (*tape symbols*(w) with *head position*(w) sent to *written symbol*(m))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L88) · `OAI.Fifths.Tape.perform`

## *head position*

*head position* is a field of *tape*: the entry of *tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L77) · `OAI.Fifths.Tape.pos` · field of `OAI.Fifths.Tape`

## *symbol under head*

Let A be a type. Let w be an element of *tape*(A).

By definition, *symbol under head*(w) = *tape symbols*(w, *head position*(w)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L87) · `OAI.Fifths.Tape.see`

## *write-move instruction*

Let A be a type. Let sym be an element of A. Let dir be a *head direction*.

Together, these make the element of *write-move instruction*(A) whose *written symbol* is sym and whose *move direction* is dir.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L80) · `OAI.Fifths.WriteMove`

## *argument head moves*

*argument head moves* is a field of *input head motion*: the entry of *input head motion* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L65) · `OAI.Fifths.Advances.darg` · field of `OAI.Fifths.Advances`

## *public head move*

*public head move* is a field of *input head motion*: the entry of *input head motion* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L64) · `OAI.Fifths.Advances.dx` · field of `OAI.Fifths.Advances`

## *advances mk*

*advances mk* is the constructor of *input head motion*: the entry of *input head motion* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L63) · `OAI.Fifths.Advances.mk` · constructor of `OAI.Fifths.Advances`

## *move left*

*move left* is a *head direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L12) · `OAI.Fifths.Dir.L` · constructor of `OAI.Fifths.Dir`

## *no move*

*no move* is a *head direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L12) · `OAI.Fifths.Dir.N` · constructor of `OAI.Fifths.Dir`

## *move right*

*move right* is a *head direction*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L12) · `OAI.Fifths.Dir.R` · constructor of `OAI.Fifths.Dir`

## *displacement*

*displacement*(*move left*) = −1 and *displacement*(*no move*) = 0 and *displacement*(*move right*) = 1.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L18) · `OAI.Fifths.Dir.delta`

## *left end marker*

Let A be a type.

Then *left end marker*(A) is an element of *marked symbol*(A).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L25) · `OAI.Fifths.Mark.left` · constructor of `OAI.Fifths.Mark`

## *right end marker*

Let A be a type.

Then *right end marker*(A) is an element of *marked symbol*(A).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L27) · `OAI.Fifths.Mark.right` · constructor of `OAI.Fifths.Mark`

## *symbol at position*

Let A be a type. Let w be a word over A.

All of the following hold:
- *symbol at position*(w, 0) = *left end marker*(A).
- *symbol at position*(w, p + 1) = (*input letter*(a) if a is the entry of w at position p, and *right end marker*(A) if w has no entry at position p) for every p ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L32) · `OAI.Fifths.Mark.see`

## *input letter*

Let A be a type. Let a be an element of A.

Then *input letter*(a) is an element of *marked symbol*(A).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L26) · `OAI.Fifths.Mark.sym` · constructor of `OAI.Fifths.Mark`

## *head position after move*

Let A be a type. Let w be a word over A. Let p ∈ ℕ.

Then *head position after move*(w, p, *no move*) = p, *head position after move*(w, p, *move left*) = (p − 1)₊ and *head position after move*(w, p, *move right*) = (p if *length*(w) < p, and p + 1 otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L39) · `OAI.Fifths.Mark.walk`

## *readers mk*

*readers mk* is the constructor of *input head positions*: the entry of *input head positions* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L55) · `OAI.Fifths.Readers.mk` · constructor of `OAI.Fifths.Readers`

## *argument head positions*

*argument head positions* is a field of *input head positions*: the entry of *input head positions* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L57) · `OAI.Fifths.Readers.parg` · field of `OAI.Fifths.Readers`

## *public head position*

*public head position* is a field of *input head positions*: the entry of *input head positions* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L56) · `OAI.Fifths.Readers.px` · field of `OAI.Fifths.Readers`

## *at mk*

*at mk* is the constructor of *one-tape configuration*: the entry of *one-tape configuration* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L174) · `OAI.Fifths.Single.At.mk` · constructor of `OAI.Fifths.Single.At`

## *one-tape action of state*

*Setting B.* Let q be an element of *control state set*(M). Let s be an element of *tape alphabet*(M). Let r be a function from {0, …, *number of input heads*(M) − 1} to *tape alphabet*(M).

By definition, *one-tape action of state*(M, q, s, r) = ((the *one-tape action* whose *successor state* is q, whose *tape action* is (the *write-move instruction* whose *written symbol* is s and whose *move direction* is *no move*) and whose *input head moves* are (the constant function *no move*)) if *halting flag*(M, q) = *true*, and *program*(M, q, s, r) otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L179) · `OAI.Fifths.Single.move`

## *tape mk*

*tape mk* is the constructor of *tape*: the entry of *tape* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L76) · `OAI.Fifths.Tape.mk` · constructor of `OAI.Fifths.Tape`

## *tape symbols*

*tape symbols* is a field of *tape*: the entry of *tape* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L78) · `OAI.Fifths.Tape.sym` · field of `OAI.Fifths.Tape`

## *move direction*

*move direction* is a field of *write-move instruction*: the entry of *write-move instruction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L82) · `OAI.Fifths.WriteMove.dir` · field of `OAI.Fifths.WriteMove`

## *write move mk*

*write move mk* is the constructor of *write-move instruction*: the entry of *write-move instruction* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L80) · `OAI.Fifths.WriteMove.mk` · constructor of `OAI.Fifths.WriteMove`

## *written symbol*

*written symbol* is a field of *write-move instruction*: the entry of *write-move instruction* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/OneTapeSpace.lean#L81) · `OAI.Fifths.WriteMove.sym` · field of `OAI.Fifths.WriteMove`

## Labels

| Label | Lean constant |
|---|---|
| *T action mk* | `OAI.Fifths.TAction.mk` |
| *TM mk* | `OAI.Fifths.TM.mk` |
| *absolute value* | `Int.natAbs` |
| *accessor machine* | `OAI.Fifths.Single.Sym` |
| *advance of input heads* | `OAI.Fifths.TAction.advance` |
| *advances mk* | `OAI.Fifths.Advances.mk` |
| *argument head moves* | `OAI.Fifths.Advances.darg` |
| *argument head positions* | `OAI.Fifths.Readers.parg` |
| *argument symbols* | `OAI.Fifths.Reads.sarg` |
| *argument tag* | `OAI.Fifths.Single.Arg` |
| *argument value* | `OAI.Fifths.Single.arg` |
| *argument word* | `OAI.Fifths.Inputs.arg` |
| *at mk* | `OAI.Fifths.Single.At.mk` |
| *binary digits* | `Nat.bits` |
| *binary input* | `OAI.Fifths.binaryIn` |
| *bit length* | `Nat.size` |
| *bits per cell* | `OAI.Fifths.TM.width` |
| *blank* | `OAI.Fifths.TM.blank` |
| *cfg mk* | `OAI.Fifths.TM.Cfg.mk` |
| *configuration at time* | `OAI.Fifths.Single.atTime` |
| *constant tape* | `OAI.Fifths.Tape.init` |
| *control state set* | `OAI.Fifths.Single.Q` |
| *current control state* | `OAI.Fifths.Single.At.state` |
| *displacement* | `OAI.Fifths.Dir.delta` |
| *enumeration* | `Fintype.equivFin` |
| *enumeration index* | `OAI.Fifths.Entry.code` |
| *false* | `Bool.false` |
| *finite* | `Finite` |
| *finitely enumerated* | `Fintype` |
| *halting flag* | `OAI.Fifths.Single.halted` |
| *head direction* | `OAI.Fifths.Dir` |
| *head position* | `OAI.Fifths.Tape.pos` |
| *head position after move* | `OAI.Fifths.Mark.walk` |
| *head tag* | `OAI.Fifths.Single.Arg.tag` |
| *home positions* | `OAI.Fifths.Readers.home` |
| *initial machine configuration* | `OAI.Fifths.TM.initial` |
| *initial one-tape configuration* | `OAI.Fifths.Single.initial` |
| *initial state* | `OAI.Fifths.Single.beginState` |
| *input contents* | `OAI.Fifths.Single.sensor` |
| *input data* | `OAI.Fifths.Inputs` |
| *input head locations* | `OAI.Fifths.Single.At.ro` |
| *input head motion* | `OAI.Fifths.Advances` |
| *input head moves* | `OAI.Fifths.SingleAct.others` |
| *input head positions* | `OAI.Fifths.Readers` |
| *input heads* | `OAI.Fifths.TM.Cfg.ro` |
| *input letter* | `OAI.Fifths.Mark.sym` |
| *inputs mk* | `OAI.Fifths.Inputs.mk` |
| *inside the window* | `OAI.Fifths.TM.Window.ok` |
| *left end marker* | `OAI.Fifths.Mark.left` |
| *left extent* | `OAI.Fifths.TM.Window.l` |
| *left injection* | `Sum.inl` |
| *length* | `List.length` |
| *log* | `OAI.Fifths.Cost.Log` |
| *machine action* | `OAI.Fifths.TAction` |
| *machine configuration* | `OAI.Fifths.TM.Cfg` |
| *machine state* | `OAI.Fifths.TM.Cfg.state` |
| *machine step* | `OAI.Fifths.TM.step` |
| *magnitude* | `OAI.Fifths.Single.Arg.magnitude` |
| *marked symbol* | `OAI.Fifths.Mark` |
| *move direction* | `OAI.Fifths.WriteMove.dir` |
| *move left* | `OAI.Fifths.Dir.L` |
| *move right* | `OAI.Fifths.Dir.R` |
| *moved input heads* | `OAI.Fifths.Readers.walk` |
| *natural logarithm* | `Real.log` |
| *next one-tape configuration* | `OAI.Fifths.Single.next` |
| *next state* | `OAI.Fifths.TAction.next` |
| *no move* | `OAI.Fifths.Dir.N` |
| *none* | `Option.none` |
| *number of input heads* | `OAI.Fifths.Single.heads` |
| *number of window bits* | `OAI.Fifths.TM.Window.bits` |
| *one-tape action* | `OAI.Fifths.SingleAct` |
| *one-tape action of state* | `OAI.Fifths.Single.move` |
| *one-tape configuration* | `OAI.Fifths.Single.At` |
| *one-tape machine* | `OAI.Fifths.Single` |
| *optional head index* | `OAI.Fifths.Single.Tag` |
| *outcome at time* | `OAI.Fifths.Single.outcome` |
| *outcome of state* | `OAI.Fifths.Single.finish` |
| *polylogarithmic-space access* | `OAI.Fifths.Single.Access` |
| *primitive recursion* | `Nat.rec` |
| *program* | `OAI.Fifths.Single.program` |
| *public head move* | `OAI.Fifths.Advances.dx` |
| *public head position* | `OAI.Fifths.Readers.px` |
| *public symbol* | `OAI.Fifths.Reads.sx` |
| *public word* | `OAI.Fifths.Inputs.publicWord` |
| *readers mk* | `OAI.Fifths.Readers.mk` |
| *reads mk* | `OAI.Fifths.Reads.mk` |
| *returns* | `OAI.Fifths.TM.Within` |
| *right end marker* | `OAI.Fifths.Mark.right` |
| *right extent* | `OAI.Fifths.TM.Window.h` |
| *right injection* | `Sum.inr` |
| *runs* | `OAI.Fifths.Runs` |
| *scanned input symbols* | `OAI.Fifths.Reads` |
| *sign* | `OAI.Fifths.Single.Arg.minus` |
| *single act mk* | `OAI.Fifths.SingleAct.mk` |
| *single mk* | `OAI.Fifths.Single.mk` |
| *some* | `Option.some` |
| *space window* | `OAI.Fifths.TM.Window` |
| *start state* | `OAI.Fifths.TM.start` |
| *state set* | `OAI.Fifths.TM.Q` |
| *successor state* | `OAI.Fifths.SingleAct.out` |
| *symbol at position* | `OAI.Fifths.Mark.see` |
| *symbol under head* | `OAI.Fifths.Tape.see` |
| *symbols under input heads* | `OAI.Fifths.Readers.see` |
| *tape* | `OAI.Fifths.Tape` |
| *tape action* | `OAI.Fifths.SingleAct.write` |
| *tape after action* | `OAI.Fifths.Tape.perform` |
| *tape alphabet* | `OAI.Fifths.Single.A` |
| *tape mk* | `OAI.Fifths.Tape.mk` |
| *tape symbols* | `OAI.Fifths.Tape.sym` |
| *time cap* | `OAI.Fifths.Single.Arg.cap` |
| *transition table* | `OAI.Fifths.TM.table` |
| *true* | `Bool.true` |
| *window mk* | `OAI.Fifths.TM.Window.mk` |
| *within distance* | `OAI.Fifths.Single.Inside` |
| *work tape actions* | `OAI.Fifths.TAction.moves` |
| *work tape alphabet* | `OAI.Fifths.TM.W` |
| *work tape index set* | `OAI.Fifths.TM.K` |
| *work tapes* | `OAI.Fifths.TM.Cfg.work` |
| *work-tape machine* | `OAI.Fifths.TM` |
| *writable tape* | `OAI.Fifths.Single.At.tape` |
| *write move mk* | `OAI.Fifths.WriteMove.mk` |
| *write-move instruction* | `OAI.Fifths.WriteMove` |
| *written symbol* | `OAI.Fifths.WriteMove.sym` |
| *zero-one value* | `Bool.toNat` |
