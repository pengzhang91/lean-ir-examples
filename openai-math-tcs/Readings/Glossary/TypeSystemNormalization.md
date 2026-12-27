# Glossary · Weak normalization implies strong normalization in pure type systems (result 245)

Definitions of the labels in [the TypeSystemNormalization readings](../TypeSystemNormalization.md), read from Lean. Each body is checked like a reading against what Lean says the constant `c` is: for a definition, `IRGlossary.c`, a theorem that states the definition unfolded once and is proved by `Iff.rfl` or `rfl`, compared with `c` opaque (the kernel does not unfold `c` itself, so a body that restates `c` does not pass); for a structure of propositions, the theorem that it holds exactly when its fields do; for a structure of data (or a class), `IRGlossary.S : ∀ ps fs, IsElement (S ps) (mk ps fs)`, proved by `IsElement.intro`, its constructor applied to its fields by name, which the entries of its constructor and data fields point to; for another structure without data fields or another inductive type with one constructor, the type of its constructor (what makes an element); for a field that is a proof, the field's statement; for another field, `IRGlossary.c`, its value on the constructor, proved by `rfl`; for a constructor `k` of a type `T`, `IRGlossary.k : ∀ xs, IsElement T (k xs)`, what it takes and what it makes. An inductive type with several constructors: the theorem `IRGlossary.T`, its constructors' statements (that they are the only ways to make an element is what an inductive type is, as the conventions say); a mutual or nested one is described by its constructors, from Lean's list of them. [Glossary log](RUN-LOG.md)

## Throughout

Each setting below begins several definitions on this page. A definition that begins with “*Setting A.*” begins with the text of Setting A: the checker puts the text in place of the mark and checks the full definition.

### Setting A

Let S be a type. Let P be an element of *specification*(S).

### Setting B

Let S be a type. Let M be an element of *expression*(S).

### Setting C

Let Sorts be a type. Let e and e_1 be elements of *expression*(Sorts).

## *specification*

Let S be a type. Let axioms be a function from S and S to Prop. Let rule be a function from S, S and S to Prop.

Together, these make the element of *specification*(S) whose *axioms* are axioms and whose *rule* is rule.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L57) · `OAI.PureTypeSystem.Specification`

## *strongly normalizing on legal expressions*

*Setting A.*

By definition, P is *strongly normalizing on legal expressions* if and only if the following holds.

Let Γ be a list of elements of *expression*(S).

Suppose that Γ is a *valid context* for P.

Let M be an element of *expression*(S).

Suppose that M is *legal* in Γ for P.

Then M is *strongly normalizing*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L111) · `OAI.PureTypeSystem.SystemStronglyNormalizing`

## *weakly normalizing on legal expressions*

*Setting A.*

By definition, P is *weakly normalizing on legal expressions* if and only if the following holds.

Let Γ be a list of elements of *expression*(S).

Suppose that Γ is a *valid context* for P.

Let M be an element of *expression*(S).

Suppose that M is *legal* in Γ for P.

Then M is *weakly normalizing*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L108) · `OAI.PureTypeSystem.SystemWeaklyNormalizing`

## *expression*

Let Sorts be a type. Let E = *expression*(Sorts).

All of the following hold:
- *variable*(Sorts, x) is an element of E for every x ∈ ℕ.
- *sort*(s) is an element of E for every element s of Sorts.
- For all elements e and e_1 of E, *application*(e, e_1) is an element of E.
- For all elements e and e_1 of E, *lambda abstraction*(e, e_1) is an element of E.
- For all elements e and e_1 of E, *Pi type*(e, e_1) is an element of E.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L15) · `OAI.PureTypeSystem.Expr`

## *legal*

*Setting A.* Let Γ be a list of elements of *expression*(S). Let M be an element of *expression*(S).

By definition, M is *legal* in Γ for P if and only if the following holds.

There is an element A of *expression*(S) with the following property. M *has type* A in context Γ for P or A *has type* M in context Γ for P.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L105) · `OAI.PureTypeSystem.Legal`

## *axioms*

*axioms* is a field of *specification*: the entry of *specification* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L58) · `OAI.PureTypeSystem.Specification.axioms` · field of `OAI.PureTypeSystem.Specification`

## *mk*

*mk* is the constructor of *specification*: the entry of *specification* states what it takes and what it makes.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L57) · `OAI.PureTypeSystem.Specification.mk` · constructor of `OAI.PureTypeSystem.Specification`

## *rule*

*rule* is a field of *specification*: the entry of *specification* states its value on each element.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L59) · `OAI.PureTypeSystem.Specification.rule` · field of `OAI.PureTypeSystem.Specification`

## *strongly normalizing*

*Setting B.*

By definition, M is *strongly normalizing* if and only if M is *accessible* for (N ↦ the property M_1 ↦ M_1 reduces to N by a *beta step*).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L77) · `OAI.PureTypeSystem.StronglyNormalizing`

## *valid context*

*Setting A.*

All of the following hold:
- [] is a *valid context* for P.
- Let Γ be a list of elements of *expression*(S). Let A be an element of *expression*(S). Let s be an element of S. Suppose that Γ is a *valid context* for P. Suppose that A *has type* *sort*(s) in context Γ for P. Then *list with head*(A, Γ) is a *valid context* for P.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L100) · `OAI.PureTypeSystem.ValidContext`

## *weakly normalizing*

*Setting B.*

By definition, M is *weakly normalizing* if and only if the following holds.

There is an element N of *expression*(S) such that M is related to N by the *reflexive transitive closure* of *beta step* and N is *normal*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L74) · `OAI.PureTypeSystem.WeaklyNormalizing`

## *beta step*

Let S be a type.

All of the following hold:
- `head`: For all elements A, b and a of *expression*(S), *application*(*lambda abstraction*(A, b), a) reduces to *instantiation*(b, a) by a *beta step*.
- `app_left`: Let f, f' and a be elements of *expression*(S). Suppose that f reduces to f' by a *beta step*. Then *application*(f, a) reduces to *application*(f', a) by a *beta step*.
- `app_right`: Let f, a and a' be elements of *expression*(S). Suppose that a reduces to a' by a *beta step*. Then *application*(f, a) reduces to *application*(f, a') by a *beta step*.
- `lam_domain`: Let A, A' and b be elements of *expression*(S). Suppose that A reduces to A' by a *beta step*. Then *lambda abstraction*(A, b) reduces to *lambda abstraction*(A', b) by a *beta step*.
- `lam_body`: Let A, b and b' be elements of *expression*(S). Suppose that b reduces to b' by a *beta step*. Then *lambda abstraction*(A, b) reduces to *lambda abstraction*(A, b') by a *beta step*.
- `pi_domain`: Let A, A' and B be elements of *expression*(S). Suppose that A reduces to A' by a *beta step*. Then *Pi type*(A, B) reduces to *Pi type*(A', B) by a *beta step*.
- `pi_body`: Let A, B and B' be elements of *expression*(S). Suppose that B reduces to B' by a *beta step*. Then *Pi type*(A, B) reduces to *Pi type*(A, B') by a *beta step*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L61) · `OAI.PureTypeSystem.Beta`

## *application*

*Setting C.*

Then *application*(e, e_1) is an element of *expression*(Sorts).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L18) · `OAI.PureTypeSystem.Expr.app` · constructor of `OAI.PureTypeSystem.Expr`

## *lambda abstraction*

*Setting C.*

Then *lambda abstraction*(e, e_1) is an element of *expression*(Sorts).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L19) · `OAI.PureTypeSystem.Expr.lam` · constructor of `OAI.PureTypeSystem.Expr`

## *Pi type*

*Setting C.*

Then *Pi type*(e, e_1) is an element of *expression*(Sorts).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L20) · `OAI.PureTypeSystem.Expr.pi` · constructor of `OAI.PureTypeSystem.Expr`

## *sort*

Let Sorts be a type. Let s be an element of Sorts.

Then *sort*(s) is an element of *expression*(Sorts).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L17) · `OAI.PureTypeSystem.Expr.sort` · constructor of `OAI.PureTypeSystem.Expr`

## *variable*

Let Sorts be a type. Let x ∈ ℕ.

Then *variable*(Sorts, x) is an element of *expression*(Sorts).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L16) · `OAI.PureTypeSystem.Expr.var` · constructor of `OAI.PureTypeSystem.Expr`

## *has type*

*Setting A.*

All of the following hold:
- Let s and t be elements of S. Suppose that (s, t) is an *axioms* of P. Then *sort*(s) *has type* *sort*(t) in context [] for P.
- Let Γ be a list of elements of *expression*(S). Let A be an element of *expression*(S). Let s be an element of S. Suppose that A *has type* *sort*(s) in context Γ for P. Then *variable*(S, 0) *has type* *renaming*(*next number*, A) in context *list with head*(A, Γ) for P.
- Let Γ be a list of elements of *expression*(S). Let M, B and A be elements of *expression*(S). Let s be an element of S. Suppose that M *has type* B in context Γ for P. Suppose that A *has type* *sort*(s) in context Γ for P. Then *renaming*(*next number*, M) *has type* *renaming*(*next number*, B) in context *list with head*(A, Γ) for P.
- Let Γ be a list of elements of *expression*(S). Let A and B be elements of *expression*(S). Let s₁, s₂ and s₃ be elements of S. Suppose that A *has type* *sort*(s₁) in context Γ for P. Suppose that B *has type* *sort*(s₂) in context *list with head*(A, Γ) for P. Suppose that (s₁, s₂, s₃) is a *rule* of P. Then *Pi type*(A, B) *has type* *sort*(s₃) in context Γ for P.
- Let Γ be a list of elements of *expression*(S). Let A, b and B be elements of *expression*(S). Let s be an element of S. Suppose that b *has type* B in context *list with head*(A, Γ) for P. Suppose that *Pi type*(A, B) *has type* *sort*(s) in context Γ for P. Then *lambda abstraction*(A, b) *has type* *Pi type*(A, B) in context Γ for P.
- Let Γ be a list of elements of *expression*(S). Let f, a, A and B be elements of *expression*(S). Suppose that f *has type* *Pi type*(A, B) in context Γ for P. Suppose that a *has type* A in context Γ for P. Then *application*(f, a) *has type* *instantiation*(B, a) in context Γ for P.
- Let Γ be a list of elements of *expression*(S). Let M, A and B be elements of *expression*(S). Let s be an element of S. Suppose that M *has type* A in context Γ for P. Suppose that B *has type* *sort*(s) in context Γ for P. Suppose that A and B are *beta-convertible*. Then M *has type* B in context Γ for P.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L82) · `OAI.PureTypeSystem.HasType`

## *normal*

*Setting B.*

By definition, M is *normal* if and only if the following holds.

Let N be an element of *expression*(S).

Then it is not the case that M reduces to N by a *beta step*.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L72) · `OAI.PureTypeSystem.Normal`

## *instantiation*

Let S be a type. Let b and a be elements of *expression*(S).

By definition, *instantiation*(b, a) = *substitution*(*single substitution*(a), b).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L53) · `OAI.PureTypeSystem.Expr.instantiate`

## *renaming*

Let S be a type. Let ρ be a sequence of natural numbers.

All of the following hold:
- *renaming*(ρ, *variable*(S, n)) = *variable*(S, ρ(n)) for every n ∈ ℕ.
- *renaming*(ρ, *sort*(s)) = *sort*(s) for every element s of S.
- For all elements f and a of *expression*(S), *renaming*(ρ, *application*(f, a)) = *application*(*renaming*(ρ, f), *renaming*(ρ, a)).
- For all elements A and b of *expression*(S), *renaming*(ρ, *lambda abstraction*(A, b)) = *lambda abstraction*(*renaming*(ρ, A), *renaming*(*lifted renaming*(ρ), b)).
- For all elements A and B of *expression*(S), *renaming*(ρ, *Pi type*(A, B)) = *Pi type*(*renaming*(ρ, A), *renaming*(*lifted renaming*(ρ), B)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L31) · `OAI.PureTypeSystem.Expr.rename`

## *lifted renaming*

Let ρ be a sequence of natural numbers.

All of the following hold:
- *lifted renaming*(ρ, 0) = 0.
- *lifted renaming*(ρ, n + 1) = ρ(n) + 1 for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L27) · `OAI.PureTypeSystem.Expr.liftRen`

## *single substitution*

Let S be a type. Let a be an element of *expression*(S).

All of the following hold:
- *single substitution*(a, 0) = a.
- *single substitution*(a, n + 1) = *variable*(S, n) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L49) · `OAI.PureTypeSystem.Expr.single`

## *substitution*

Let S be a type. Let σ be a sequence of elements of *expression*(S).

All of the following hold:
- *substitution*(σ, *variable*(S, n)) = σ(n) for every n ∈ ℕ.
- *substitution*(σ, *sort*(s)) = *sort*(s) for every element s of S.
- For all elements f and a of *expression*(S), *substitution*(σ, *application*(f, a)) = *application*(*substitution*(σ, f), *substitution*(σ, a)).
- For all elements A and b of *expression*(S), *substitution*(σ, *lambda abstraction*(A, b)) = *lambda abstraction*(*substitution*(σ, A), *substitution*(*lifted substitution*(σ), b)).
- For all elements A and B of *expression*(S), *substitution*(σ, *Pi type*(A, B)) = *Pi type*(*substitution*(σ, A), *substitution*(*lifted substitution*(σ), B)).

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L42) · `OAI.PureTypeSystem.Expr.subst`

## *lifted substitution*

Let S be a type. Let σ be a sequence of elements of *expression*(S).

All of the following hold:
- *lifted substitution*(σ, 0) = *variable*(S, 0).
- *lifted substitution*(σ, n + 1) = *renaming*(*next number*, σ(n)) for every n ∈ ℕ.

[Lean definition](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/lean/ComparatorChallenges/TypeSystemNormalization.lean#L38) · `OAI.PureTypeSystem.Expr.liftSub`

## Labels without a checked definition

- *beta-convertible* `OAI.PureTypeSystem.Converts`: no checked reading yet (Lean: elaboration error: the statement must be closed and contain no holes or sorry)

## Labels

| Label | Lean constant |
|---|---|
| *Pi type* | `OAI.PureTypeSystem.Expr.pi` |
| *accessible* | `Acc` |
| *application* | `OAI.PureTypeSystem.Expr.app` |
| *axioms* | `OAI.PureTypeSystem.Specification.axioms` |
| *beta step* | `OAI.PureTypeSystem.Beta` |
| *beta-convertible* | `OAI.PureTypeSystem.Converts` |
| *expression* | `OAI.PureTypeSystem.Expr` |
| *has type* | `OAI.PureTypeSystem.HasType` |
| *instantiation* | `OAI.PureTypeSystem.Expr.instantiate` |
| *lambda abstraction* | `OAI.PureTypeSystem.Expr.lam` |
| *legal* | `OAI.PureTypeSystem.Legal` |
| *lifted renaming* | `OAI.PureTypeSystem.Expr.liftRen` |
| *lifted substitution* | `OAI.PureTypeSystem.Expr.liftSub` |
| *list with head* | `List.cons` |
| *mk* | `OAI.PureTypeSystem.Specification.mk` |
| *next number* | `Nat.succ` |
| *normal* | `OAI.PureTypeSystem.Normal` |
| *reflexive transitive closure* | `Relation.ReflTransGen` |
| *renaming* | `OAI.PureTypeSystem.Expr.rename` |
| *rule* | `OAI.PureTypeSystem.Specification.rule` |
| *single substitution* | `OAI.PureTypeSystem.Expr.single` |
| *sort* | `OAI.PureTypeSystem.Expr.sort` |
| *specification* | `OAI.PureTypeSystem.Specification` |
| *strongly normalizing* | `OAI.PureTypeSystem.StronglyNormalizing` |
| *strongly normalizing on legal expressions* | `OAI.PureTypeSystem.SystemStronglyNormalizing` |
| *substitution* | `OAI.PureTypeSystem.Expr.subst` |
| *valid context* | `OAI.PureTypeSystem.ValidContext` |
| *variable* | `OAI.PureTypeSystem.Expr.var` |
| *weakly normalizing* | `OAI.PureTypeSystem.WeaklyNormalizing` |
| *weakly normalizing on legal expressions* | `OAI.PureTypeSystem.SystemWeaklyNormalizing` |
