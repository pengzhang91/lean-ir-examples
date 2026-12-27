# The Exponential Time Hypothesis is False (result 378)

Declarations: ComparatorChallenges/SubexponentialSAT.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `exact_count_and_sat`

Let k ≥ 2.

There are a *deterministic machine* M, countTape ∈ {0, …, *number of tapes*(M) − 1}, answerTape ∈ {0, …, *number of tapes*(M) − 1}, C ∈ ℝ, A ∈ ℝ, S ∈ ℝ, d ∈ ℕ and e ∈ ℕ with the following properties:
- 0 < C.
- 0 < A.
- 0 < S.
- 0 < d.
- 0 < e.
- Let n ∈ ℕ. Let F be an element of *CNF*({0, …, n − 1}). Let L = *initial located configuration*(M, *canonical encoding*(F)). Let N = *encoding bit length*(F). Let R = *number of satisfying assignments*(F). Let K = ([*false*] if R = 0, and the *binary digits* of R otherwise). Suppose that F has *clause width at most* k. Then there are time ∈ ℕ and an element final of *located configuration*(M) with the following property. Let Q = *underlying configuration*(final). All of the following hold:
  - final is *reached* from L in exactly time steps of *monitored step*(M).
  - *configuration tape*(Q, countTape) = *tape holding*((the list of *some*(x) for the entries x of K)).
  - *configuration tape*(Q, answerTape) = *tape holding*([*some*((*true* if 0 < R, and *false* otherwise))]).
  - *control state*(Q) = *left injection*((*true* if 0 < R, and *false* otherwise)).
  - *little-endian binary value*(K) = R.
  - *length*(K) ≤ n + 1.
  - time ≤ *running-time bound*(C, A, d, N, n).
  - Let prefixSteps ∈ ℕ. Let intermediate be an element of *located configuration*(M). Suppose that prefixSteps ≤ time. Suppose that intermediate is *reached* from L in exactly prefixSteps steps of *monitored step*(M). Then *visited cell count*(intermediate) ≤ S · (N + 1)<sup>e</sup>.

[Lean declaration](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SubexponentialSAT.lean#L194) · `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.exact_count_and_sat`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y has *clause width at most* X” stands for *clause width at most*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *binary digits* of X” stands for *binary digits*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *CNF* | `OAI.Algorithms.SubexponentialSAT.SAT.CNF` |
| *binary digits* | `Nat.bits` |
| *canonical encoding* | `OAI.Algorithms.SubexponentialSAT.Encoding.encodeCNF` |
| *clause width at most* | `OAI.Algorithms.SubexponentialSAT.SAT.WidthAtMost` |
| *configuration tape* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg.tapes` |
| *control state* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.Cfg.state` |
| *deterministic machine* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine` |
| *encoding bit length* | `OAI.Algorithms.SubexponentialSAT.Encoding.formulaBitLength` |
| *false* | `Bool.false` |
| *initial located configuration* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.locatedInit` |
| *left injection* | `Sum.inl` |
| *length* | `List.length` |
| *little-endian binary value* | `OAI.Algorithms.SubexponentialSAT.BinaryArithmetic.toNat` |
| *located configuration* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg` |
| *monitored step* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.locatedStep` |
| *number of satisfying assignments* | `OAI.Algorithms.SubexponentialSAT.SAT.count` |
| *number of tapes* | `OAI.Algorithms.SubexponentialSAT.Computation.PrimitiveMachine.tapeCount` |
| *reached* | `OAI.Algorithms.SubexponentialSAT.Computation.Trace` |
| *running-time bound* | `OAI.Algorithms.SubexponentialSAT.SqrtLog.Statement.runtimeBound` |
| *some* | `Option.some` |
| *tape holding* | `Turing.Tape.mk₁` |
| *true* | `Bool.true` |
| *underlying configuration* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.LocatedCfg.config` |
| *visited cell count* | `OAI.Algorithms.SubexponentialSAT.SqrtLogSpace.visitedSpace` |
