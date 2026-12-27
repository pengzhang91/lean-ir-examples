# Glossary · Rapid mixing of graph switches for every degree sequence (result 131)

Definitions of the labels in [the SwitchChain readings](../SwitchChain.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let n ∈ ℕ. Let d be a function from {0, …, n − 1} to ℕ.

### Setting B

Let n ∈ ℕ. Let G be an element of *simple graph*({0, …, n − 1}).

## *graphical*

*Setting A.*

By definition, d is *graphical* on n vertices if and only if *realization*(n, d) is *nonempty*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L21) · `OAI.Problem315.Graphical`

## *mixing time*

*Setting A.*

Suppose that there is t ∈ ℕ such that the switch chain of d on n vertices is *mixed at* time t.

By definition, *mixing time*(n, d) = *least witness*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L145) · `OAI.Problem315.mixingTime`

## *realization*

*Setting A.*

By definition, elements of *realization*(n, d) are members of (the set of elements G of *simple graph*({0, …, n − 1}) such that G *has degree sequence* d on n vertices).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L18) · `OAI.Problem315.GraphState`

## *spectral gap at least*

*Setting A.* Let γ ∈ ℝ.

By definition, the switch chain of d on n vertices has *spectral gap at least* γ if and only if the following holds.

Let f be a function from *realization*(n, d) to ℝ.

Then γ · *uniform variance*(n, d, f) ≤ *Dirichlet energy*(n, d, f).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L131) · `OAI.Problem315.hasSpectralGapAtLeast`

## *switch step*

*Setting A.* Let G and H be elements of *realization*(n, d).

By definition, H is obtained from G by a *switch step* for d on n vertices if and only if the following holds.

There is an element p of *switch proposal*(n) such that p is a *valid switch* for G and *switch result*(G, p) = H.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L150) · `OAI.Problem315.SwitchStep`

## *total variation distance to uniform*

*Setting A.* Let t ∈ ℕ. Let G be an element of *realization*(n, d).

By definition, *total variation distance to uniform*(n, d, t, G) = (1 / 2) · (the sum of |*transition kernel power*(n, d, t, G, H) − 1 / *number of realizations*(n, d)| over all H ∈ *realization set*(n, d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L135) · `OAI.Problem315.tvDistanceFrom`

## *mixed at*

*Setting A.* Let t ∈ ℕ.

By definition, the switch chain of d on n vertices is *mixed at* time t if and only if the following holds.

Let G be an element of *realization*(n, d).

Then *total variation distance to uniform*(n, d, t, G) ≤ 1 / 4.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L142) · `OAI.Problem315.MixedAt`

## *has degree sequence*

*Setting A.* Let G be an element of *simple graph*({0, …, n − 1}).

By definition, G *has degree sequence* d on n vertices if and only if the following holds.

Let v ∈ {0, …, n − 1}.

Then *vertex degree*(G, v) = d(v).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L15) · `OAI.Problem315.Realizes`

## *switch proposal*

Let n ∈ ℕ.

By definition, elements of *switch proposal*(n) are elements of *dependent pair*((S ∈ *four-vertex set*(n) ↦ the type ↥(the set of pairs p in *perfect matching*(S) × *perfect matching*(S) such that (the first component of p) ≠ (the second component of p)))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L34) · `OAI.Problem315.SwitchProposal`

## *realization set*

*Setting A.*

By definition, *realization set*(n, d) = *full set*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L75) · `OAI.Problem315.allGraphStates`

## *Dirichlet energy*

*Setting A.* Let f be a function from *realization*(n, d) to ℝ.

By definition, *Dirichlet energy*(n, d, f) = *uniform inner product*(n, d, f, (G ↦ f(G) − *Markov operator*(n, d, f, G))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L127) · `OAI.Problem315.dirichletEnergy`

## *transition kernel power*

*Setting A.* Let t ∈ ℕ.

By definition, *transition kernel power*(n, d, t) = *natural recursion*((G ↦ (H ↦ (1 if G = H, and 0 otherwise))), (the constant function (previous ↦ (G ↦ (H ↦ the sum of (previous(G, K) · *switch chain kernel*(n, d, K, H)) over all K ∈ *realization set*(n, d))))), t).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L96) · `OAI.Problem315.kernelPow`

## *switch result*

*Setting B.* Let p be an element of *switch proposal*(n).

By definition, *switch result*(G, p) = (*edge replacement*(G, *removed matching*(p), *added matching*(p)) if p is a *valid switch* for G, and G otherwise).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L67) · `OAI.Problem315.proposalResult`

## *number of realizations*

*Setting A.*

By definition, *number of realizations*(n, d) = #*realization set*(n, d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L84) · `OAI.Problem315.stateCount`

## *uniform variance*

*Setting A.* Let f be a function from *realization*(n, d) to ℝ.

By definition, *uniform variance*(n, d, f) = *uniform average*(n, d, (G ↦ (f(G) − *uniform average*(n, d, f))<sup>2</sup>)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L117) · `OAI.Problem315.uniformVariance`

## *valid switch*

*Setting B.* Let p be an element of *switch proposal*(n).

By definition, p is a *valid switch* for G if and only if the following holds.

All of the following hold:
- Let u and v be elements of {0, …, n − 1}. Suppose that u and v are *adjacent* in *removed matching*(p). Then u and v are *adjacent* in G.
- Let u and v be elements of {0, …, n − 1}. Suppose that u and v are *adjacent* in *added matching*(p). Then u and v are not *adjacent* in G.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L44) · `OAI.Problem315.validSwitch`

## *four-vertex set*

Let n ∈ ℕ.

By definition, elements of *four-vertex set*(n) are members of (the set of finite sets S of elements of {0, …, n − 1} such that #S = 4).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L24) · `OAI.Problem315.FourSet`

## *perfect matching*

Let n ∈ ℕ. Let S be an element of *four-vertex set*(n).

By definition, elements of *perfect matching*(S) are members of (the set of elements M of *simple graph*({0, …, n − 1}) such that M is a *perfect matching on* S).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L31) · `OAI.Problem315.PerfectMatching`

## *added matching*

Let n ∈ ℕ. Let p be an element of *switch proposal*(n).

By definition, *added matching*(p) = (↑(the second component of (↑(the *second component* of p) : (*perfect matching*(the *first component* of p) × *perfect matching*(the *first component* of p)))) : *simple graph*({0, …, n − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L41) · `OAI.Problem315.addedMatching`

## *vertex degree*

*Setting B.* Let v ∈ {0, …, n − 1}.

By definition, *vertex degree*(G, v) = (the number of w ∈ {0, …, n − 1} such that v and w are *adjacent* in G).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L11) · `OAI.Problem315.graphDegree`

## *Markov operator*

*Setting A.* Let f be a function from *realization*(n, d) to ℝ. Let G be an element of *realization*(n, d).

By definition, *Markov operator*(n, d, f, G) = (the sum of (*switch chain kernel*(n, d, G, H) · f(H)) over all H ∈ *realization set*(n, d)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L122) · `OAI.Problem315.markovApply`

## *removed matching*

Let n ∈ ℕ. Let p be an element of *switch proposal*(n).

By definition, *removed matching*(p) = (↑(the first component of (↑(the *second component* of p) : (*perfect matching*(the *first component* of p) × *perfect matching*(the *first component* of p)))) : *simple graph*({0, …, n − 1})).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L38) · `OAI.Problem315.removedMatching`

## *edge replacement*

Let n ∈ ℕ. Let G, M and N be elements of *simple graph*({0, …, n − 1}).

By definition, *edge replacement*(G, M, N) = *simple graph with adjacency*((u ↦ the property v ↦ (u and v are *adjacent* in G and (u and v are not *adjacent* in M)) or u and v are *adjacent* in N), *symmetry proof*(G, M, N), *looplessness proof*(G, M, N)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L49) · `OAI.Problem315.replaceEdges`

## *switch chain kernel*

*Setting A.* Let G and H be elements of *realization*(n, d).

By definition, *switch chain kernel*(n, d, G, H) = (1 / 2 if G = H, and 0 otherwise) + #{p ∈ *proposal set*(n) : *switch result*(G, p) = H} / (12 · (n choose 4)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L87) · `OAI.Problem315.switchKernel`

## *uniform average*

*Setting A.* Let f be a function from *realization*(n, d) to ℝ.

By definition, *uniform average*(n, d, f) = (the sum of f(G) over all G ∈ *realization set*(n, d)) / *number of realizations*(n, d).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L108) · `OAI.Problem315.uniformAverage`

## *uniform inner product*

*Setting A.* Let f and g be functions from *realization*(n, d) to ℝ.

By definition, *uniform inner product*(n, d, f, g) = *uniform average*(n, d, (G ↦ f(G) · g(G))).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L113) · `OAI.Problem315.uniformInner`

## *perfect matching on*

Let n ∈ ℕ. Let S be a finite set of elements of {0, …, n − 1}. Let M be an element of *simple graph*({0, …, n − 1}).

By definition, M is a *perfect matching on* S if and only if the following holds.

Let v ∈ {0, …, n − 1}.

All of the following hold:
- Suppose that v ∈ S. Then (the property w ↦ v and w are *adjacent* in M) is *satisfied by exactly one element*.
- Suppose that v ∉ S. Let w ∈ {0, …, n − 1}. Then v and w are not *adjacent* in M.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L26) · `OAI.Problem315.IsPerfectMatchingOn`

## *proposal set*

Let n ∈ ℕ.

By definition, *proposal set*(n) = *full set*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/SwitchChain.lean#L80) · `OAI.Problem315.allProposals`

## Labels

| Label | Lean constant |
|---|---|
| *Dirichlet energy* | `OAI.Problem315.dirichletEnergy` |
| *Markov operator* | `OAI.Problem315.markovApply` |
| *added matching* | `OAI.Problem315.addedMatching` |
| *adjacent* | `SimpleGraph.Adj` |
| *dependent pair* | `Sigma` |
| *edge replacement* | `OAI.Problem315.replaceEdges` |
| *first component* | `Sigma.fst` |
| *four-vertex set* | `OAI.Problem315.FourSet` |
| *full set* | `Finset.univ` |
| *graphical* | `OAI.Problem315.Graphical` |
| *has degree sequence* | `OAI.Problem315.Realizes` |
| *least witness* | `Nat.find` |
| *looplessness proof* | `OAI.Problem315.replaceEdges._proof_2` |
| *mixed at* | `OAI.Problem315.MixedAt` |
| *mixing time* | `OAI.Problem315.mixingTime` |
| *natural recursion* | `Nat.recAux` |
| *nonempty* | `Nonempty` |
| *number of realizations* | `OAI.Problem315.stateCount` |
| *perfect matching* | `OAI.Problem315.PerfectMatching` |
| *perfect matching on* | `OAI.Problem315.IsPerfectMatchingOn` |
| *proposal set* | `OAI.Problem315.allProposals` |
| *realization* | `OAI.Problem315.GraphState` |
| *realization set* | `OAI.Problem315.allGraphStates` |
| *removed matching* | `OAI.Problem315.removedMatching` |
| *satisfied by exactly one element* | `ExistsUnique` |
| *second component* | `Sigma.snd` |
| *simple graph* | `SimpleGraph` |
| *simple graph with adjacency* | `SimpleGraph.mk` |
| *spectral gap at least* | `OAI.Problem315.hasSpectralGapAtLeast` |
| *switch chain kernel* | `OAI.Problem315.switchKernel` |
| *switch proposal* | `OAI.Problem315.SwitchProposal` |
| *switch result* | `OAI.Problem315.proposalResult` |
| *switch step* | `OAI.Problem315.SwitchStep` |
| *symmetry proof* | `OAI.Problem315.replaceEdges._proof_1` |
| *total variation distance to uniform* | `OAI.Problem315.tvDistanceFrom` |
| *transition kernel power* | `OAI.Problem315.kernelPow` |
| *uniform average* | `OAI.Problem315.uniformAverage` |
| *uniform inner product* | `OAI.Problem315.uniformInner` |
| *uniform variance* | `OAI.Problem315.uniformVariance` |
| *valid switch* | `OAI.Problem315.validSwitch` |
| *vertex degree* | `OAI.Problem315.graphDegree` |
