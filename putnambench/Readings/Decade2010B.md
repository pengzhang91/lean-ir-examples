# The 2010s, B problems (56 problems)

Declarations: PutnamBench/Decade2010B.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_2010_b1`

The following holds if and only if *answer to Putnam 2010 B1* is true:
- There is a sequence a of real numbers with the following property. Let m ∈ ℕ with m > 0. Then ∑<sub>i = 0</sub><sup>∞</sup> a(i)<sup>m</sup> = m.

[Lean declaration](../PutnamBench/Decade2010B.lean#L18) · `PutnamBench.putnam_2010_b1`

## `putnam_2010_b2`

Let ABCintcoords, ABCintdists and ABCall be functions from ℝ<sup>2</sup>, ℝ<sup>2</sup> and ℝ<sup>2</sup> to Prop.

Suppose that for all A, B, C ∈ ℝ<sup>2</sup>, ABCintcoords(A, B, C) if and only if (for every element i of {0, 1}, A(i) = *nearest integer*(A(i)) and B(i) = *nearest integer*(B(i)) and C(i) = *nearest integer*(C(i))). Suppose that for all A, B, C ∈ ℝ<sup>2</sup>, ABCintdists(A, B, C) if and only if (*distance*(A, B) = *nearest integer*(*distance*(A, B)) and *distance*(A, C) = *nearest integer*(*distance*(A, C)) and *distance*(B, C) = *nearest integer*(*distance*(B, C))). Suppose that for all A, B, C ∈ ℝ<sup>2</sup>, ABCall(A, B, C) if and only if (the points of {A, B, C} are not collinear and ABCintcoords(A, B, C) and ABCintdists(A, B, C)).

Then *answer to Putnam 2010 B2* is the least y ∈ ℝ for which there are A, B, C ∈ ℝ<sup>2</sup> such that ABCall(A, B, C) and y = *distance*(A, B).

[Lean declaration](../PutnamBench/Decade2010B.lean#L32) · `PutnamBench.putnam_2010_b2`

## `putnam_2010_b3`

Let n ∈ ℕ with n > 0. For every sequence P of functions from {0, …, 2009} to ℕ and every T ∈ ℕ, let trans(P, T) be the statement that for every t < T, there are i, j ∈ {0, …, 2009} such that i ≠ j and P(t, i) ≥ i + 1 and P(t + 1, i) = (P(t, i) − (i + 1))₊ and P(t + 1, j) = P(t, j) + (i + 1) and for every k ∈ {0, …, 2009} with k ≠ i and k ≠ j, P(t + 1, k) = P(t, k).

The following holds if and only if n ∈ *answer to Putnam 2010 B3*:
- Let B be a function from {0, …, 2009} to ℕ. Suppose that ∑<sub>0 ≤ i < 2010</sub> B(i) = 2010 · n. Then there are a sequence P of functions from {0, …, 2009} to ℕ and T ∈ ℕ with the following properties:
  - P(0) = B.
  - trans(P, T).
  - P(T, i) = n for every i ∈ {0, …, 2009}.

[Lean declaration](../PutnamBench/Decade2010B.lean#L53) · `PutnamBench.putnam_2010_b3`

## `putnam_2010_b4`

Let p and q be polynomials over ℝ.

The following holds if and only if (p, q) ∈ *answer to Putnam 2010 B4*:
- Let x ∈ ℝ. Then p(x) · q(x + 1) − p(x + 1) · q(x) = 1.

[Lean declaration](../PutnamBench/Decade2010B.lean#L71) · `PutnamBench.putnam_2010_b4`

## `putnam_2010_b5`

The following holds if and only if *answer to Putnam 2010 B5* is true:
- There is a function f from ℝ to ℝ with the following properties:
  - f is *strictly increasing*.
  - f is differentiable.
  - f′(x) = f(f(x)) for every x ∈ ℝ.

[Lean declaration](../PutnamBench/Decade2010B.lean#L82) · `PutnamBench.putnam_2010_b5`

## `putnam_2010_b6`

Let n ∈ ℕ with n ≥ 1. Let A be a matrix of size n × n over ℝ. Let Apow be a sequence of matrices of size n × n over ℝ.

Suppose that for every k ∈ ℕ with k > 0, Apow(k) = (i ↦ (j ↦ A(i, j)<sup>k</sup>)). Suppose that for every k ∈ ℕ with 1 ≤ k ≤ n + 1, A<sup>k</sup> = Apow(k).

Let k ∈ ℕ with k ≥ 1.

Then A<sup>k</sup> = Apow(k).

[Lean declaration](../PutnamBench/Decade2010B.lean#L96) · `PutnamBench.putnam_2010_b6`

## `putnam_2011_b1`

Let h and k be integers.

Suppose that h, k > 0.

Let ε ∈ ℝ with ε > 0.

Then there are m, n ∈ ℤ such that m, n > 0 and ε < |h · √m − k · √n| < 2 · ε.

[Lean declaration](../PutnamBench/Decade2010B.lean#L112) · `PutnamBench.putnam_2011_b1`

## `putnam_2011_b2`

Let S be a set of functions from {0, 1, 2} to ℕ. Let t ∈ ℕ.

Suppose that S = (the set of functions s from {0, 1, 2} to ℕ such that s(0) is *prime* and s(1) is *prime* and s(2) is *prime* and there is x ∈ ℚ such that s(0) · x<sup>2</sup> + s(1) · x + s(2) = 0).

The following holds if and only if t ∈ *answer to Putnam 2011 B2*:
- t is *prime* and the *cardinality* of (the set of s ∈ S such that there is an element i of {0, 1, 2} such that s(i) = t) ≥ 7.

[Lean declaration](../PutnamBench/Decade2010B.lean#L128) · `PutnamBench.putnam_2011_b2`

## `putnam_2011_b3`

The following holds if and only if *answer to Putnam 2011 B3* is true:
- Let f and g be functions from ℝ to ℝ. Suppose that g(0) ≠ 0. Suppose that g is *continuous at* 0. Suppose that (x ↦ f(x) · g(x)) is differentiable at 0. Suppose that (x ↦ f(x) / g(x)) is differentiable at 0. Then f is differentiable at 0.

[Lean declaration](../PutnamBench/Decade2010B.lean#L147) · `PutnamBench.putnam_2011_b3`

## `putnam_2011_b4`

Let games be a function from {0, …, 2010} and {0, …, 2010} to Bool. Let T and W be matrices of size 2011 × 2011 over ℂ.

Suppose that T is given by T(p1, p2) = (the *number of elements* of {g ∈ {0, …, 2010} : games(g, p1) = games(g, p2)} : ℂ) for p1, p2 ∈ {0, …, 2010}. Suppose that W is given by W(p1, p2) = (the *number of elements* of {g ∈ {0, …, 2010} : games(g, p1) = *true* and ¬games(g, p2) = *true*} : ℂ) − (the *number of elements* of {g ∈ {0, …, 2010} : ¬games(g, p1) = *true* and games(g, p2) = *true*}) for p1, p2 ∈ {0, …, 2010}.

Then there is n ∈ ℕ such that the *determinant* of (T + (i • W)) = n and 2<sup>2010</sup> ∣ n.

[Lean declaration](../PutnamBench/Decade2010B.lean#L165) · `PutnamBench.putnam_2011_b4`

## `putnam_2011_b5`

Let a be a sequence of real numbers.

Suppose that there is A ∈ ℝ such that ∫<sub>ℝ</sub> (∑<sub>i : i ∈ {0, 1, …, n − 1}</sub> 1 / (1 + (x − a(i))<sup>2</sup>))<sup>2</sup> dx ≤ A · n for every n ∈ ℕ.

Then there is B ∈ ℝ with the following properties:
- B > 0.
- ∑<sub>i ∈ {0, 1, …, n − 1}</sub> ∑<sub>j ∈ {0, 1, …, n − 1}</sub> (1 + (a(i) − a(j))<sup>2</sup>) ≥ B · n<sup>3</sup> for every n ∈ ℕ.

[Lean declaration](../PutnamBench/Decade2010B.lean#L181) · `PutnamBench.putnam_2011_b5`

## `putnam_2011_b6`

Let p ∈ ℕ.

Suppose that p is *odd* and *prime*.

Then #{n ∈ {0, 1, …, p − 1} : p ∤ ∑<sub>k : k ∈ {0, 1, …, p − 1}</sub> k! · n<sup>(k : ℕ)</sup>} ≥ ⌊(p + 1) / 2⌋.

[Lean declaration](../PutnamBench/Decade2010B.lean#L195) · `PutnamBench.putnam_2011_b6`

## `putnam_2012_b1`

Let S be a set of functions from [0, ∞) to ℝ.

Suppose that for every f ∈ S, f(x) ∈ [0, ∞) for every element x of [0, ∞).

Let f₁ be the function from [0, ∞) to ℝ defined by f₁(x) = exp(x) − 1. Let f₂ be the function from [0, ∞) to ℝ defined by f₂(x) = *ln*(x + 1).

Suppose that f₁ ∈ S. Suppose that f₂ ∈ S. Suppose that (x ↦ f(x) + g(x)) ∈ S for all f, g ∈ S. Suppose that for all f, g ∈ S, for every function gnneg from [0, ∞) to [0, ∞), if (g(x) = gnneg(x) for every element x of [0, ∞)), then (x ↦ f(gnneg(x))) ∈ S. Suppose that for all f, g ∈ S, if (f(x) ≥ g(x) for every element x of [0, ∞)), then (x ↦ f(x) − g(x)) ∈ S.

Let f ∈ S. Let g ∈ S.

Then (x ↦ f(x) · g(x)) ∈ S.

[Lean declaration](../PutnamBench/Decade2010B.lean#L217) · `PutnamBench.putnam_2012_b1`

## `putnam_2012_b3`

Let nmatchupsgames and nmatchupsall be functions assigning to each n ∈ ℕ a property of functions from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to {0, …, 2 · n − 1}. Let nmatchupswins and nmatchupswinschoices be functions assigning to each n ∈ ℕ a relation between functions from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to {0, …, 2 · n − 1} and functions from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to Bool.

Suppose that for every n ∈ ℕ, for every function matchups from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to {0, …, 2 · n − 1}, nmatchupsall(n, matchups) if and only if (for all t1, t2 ∈ {0, …, 2 · n − 1}, if t1 ≠ t2, then there is d ∈ {0, …, (2 · n − 1)₊ − 1} such that matchups(d, t1) = t2). Suppose that for every n ∈ ℕ, for every function matchups from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to {0, …, 2 · n − 1}, nmatchupsgames(n, matchups) if and only if (for every d ∈ {0, …, (2 · n − 1)₊ − 1}, for every t ∈ {0, …, 2 · n − 1}, matchups(d, t) ≠ t and matchups(d, matchups(d, t)) = t). Suppose that for every n ∈ ℕ, for every function matchups from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to {0, …, 2 · n − 1}, for every function wins from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to Bool, nmatchupswins(n, matchups, wins) if and only if (for every d ∈ {0, …, (2 · n − 1)₊ − 1}, wins(d, t) = ¬wins(d, matchups(d, t)) for every t ∈ {0, …, 2 · n − 1}). Suppose that for every n ∈ ℕ, for every function matchups from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to {0, …, 2 · n − 1}, for every function wins from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to Bool, nmatchupswinschoices(n, matchups, wins) if and only if (there is a function choices from {0, …, (2 · n − 1)₊ − 1} to {0, …, 2 · n − 1} such that (wins(d, choices(d)) = *true* for every d ∈ {0, …, (2 · n − 1)₊ − 1}) and choices is injective).

The following holds if and only if *answer to Putnam 2012 B3* is true:
- Let n ∈ ℕ with n ≥ 1. Let matchups be a function from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to {0, …, 2 · n − 1}. Let wins be a function from {0, …, (2 · n − 1)₊ − 1} and {0, …, 2 · n − 1} to Bool. Suppose that nmatchupsgames(n, matchups) and nmatchupsall(n, matchups) and nmatchupswins(n, matchups, wins). Then nmatchupswinschoices(n, matchups, wins).

[Lean declaration](../PutnamBench/Decade2010B.lean#L247) · `PutnamBench.putnam_2012_b3`

## `putnam_2012_b4`

Let a be a sequence of real numbers.

Suppose that a(0) = 1. Suppose that a(n + 1) = a(n) + exp(−a(n)) for every n ∈ ℕ.

The following holds if and only if *answer to Putnam 2012 B4* is true:
- There is L ∈ ℝ such that a(n) − *ln*(n) → L as n → ∞.

[Lean declaration](../PutnamBench/Decade2010B.lean#L269) · `PutnamBench.putnam_2012_b4`

## `putnam_2012_b5`

Let g₁ and g₂ be functions from ℝ to ℝ.

Suppose that for every x ∈ ℝ, g₁(x) ≥ 1 and g₂(x) ≥ 1. Suppose that there are B1, B2 ∈ ℝ such that for every x ∈ ℝ, g₁(x) ≤ B1 and g₂(x) ≤ B2.

Then there are functions h₁ and h₂ from ℝ to ℝ, depending only on g₁ and g₂, with the following property.

Let x ∈ ℝ.

Then the *supremum* of {r ∈ ℝ : there is s ∈ ℝ such that g₁(s)<sup>x</sup> · g₂(s) = r} = the *supremum* of {r ∈ ℝ : there is t ∈ ℝ such that x · h₁(t) + h₂(t) = r}.

[Lean declaration](../PutnamBench/Decade2010B.lean#L284) · `PutnamBench.putnam_2012_b5`

## `putnam_2012_b6`

Let p ∈ ℕ.

Suppose that p is *odd*. Suppose that p is *prime*. Suppose that p ≡ 2 (mod 3).

Let P be a permutation of {0, …, p − 1}.

Suppose that P(i) = (i · i (mod p)) · i (mod p) for every i ∈ {0, …, p − 1}.

Then *permutation sign*(P) = 1 if and only if p ≡ 3 (mod 4).

[Lean declaration](../PutnamBench/Decade2010B.lean#L302) · `PutnamBench.putnam_2012_b6`

## `putnam_2013_b1`

Let c be a sequence of integers.

Suppose that c(1) = 1. Suppose that for every n ∈ ℕ with n > 0, c(2 · n) = c(n). Suppose that for every n ∈ ℕ with n > 0, c(2 · n + 1) = (−1)<sup>n</sup> · c(n).

Then ∑<sub>n : n ∈ {1, 2, …, 2013}</sub> c(n) · c(n + 2) = *answer to Putnam 2013 B1*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L322) · `PutnamBench.putnam_2013_b1`

## `putnam_2013_b2`

Let C be a sequence of sets of functions from ℝ to ℝ.

Suppose that C(N) = (the set of functions f from ℝ to ℝ such that (f(x) ≥ 0 for every x ∈ ℝ) and there is a list a of real numbers such that a has length N + 1 and (for every n ∈ {0, …, N}, if 3 ∣ (n : ℕ), then a[n]<sub>0</sub> = 0) and (f(x) = 1 + (∑<sub>1 ≤ n ≤ N</sub> a[n]<sub>0</sub> · *cos*(2 · π · n · x)) for every x ∈ ℝ)) for every N ∈ ℕ.

Then *answer to Putnam 2013 B2* is the greatest r ∈ ℝ for which there is f ∈ (the union of C(N) over all N ∈ {m ∈ ℕ : m ≥ 1}) such that f(0) = r.

[Lean declaration](../PutnamBench/Decade2010B.lean#L342) · `PutnamBench.putnam_2013_b2`

## `putnam_2013_b3`

The following holds if and only if *answer to Putnam 2013 B3* is true:
- Let n ∈ ℕ. Let P be a finite set of finite sets of elements of {0, …, n − 1}. Let f be a function from finite sets of elements of {0, …, n − 1} to ℝ. Suppose that P ≠ ∅. Suppose that for all S, S' ∈ P, S ∪ S' ∈ P and S ∩ S' ∈ P. Suppose that for every S ∈ P, if S ≠ ∅, then there is T ∈ P such that T ⊊ S and #T + 1 = #S. Suppose that f(∅) = 0. Suppose that f(S ∪ S') = f(S) + f(S') − f(S ∩ S') for all S, S' ∈ P. Then there is a function r from {0, …, n − 1} to ℝ, depending only on n, P and f, with the following property. Let S ∈ P. Then f(S) = (the sum of r(i) over all i ∈ S).

[Lean declaration](../PutnamBench/Decade2010B.lean#L363) · `PutnamBench.putnam_2013_b3`

## `putnam_2013_b4`

Let μ, Var and M be functions from (*continuous functions* from [0, 1] to ℝ) to ℝ.

Suppose that μ(f) = ∫<sub>[0, 1]</sub> f(x) dx for every *continuous function* f from [0, 1] to ℝ. Suppose that Var(f) = ∫<sub>[0, 1]</sub> (f(x) − μ(f))<sup>2</sup> dx for every *continuous function* f from [0, 1] to ℝ. Suppose that M(f) is the *greatest* element of the *range* of (*absolute value* ∘ f) for every *continuous function* f from [0, 1] to ℝ.

Let f and g be *continuous functions* from [0, 1] to ℝ.

Then Var(f · g) ≤ 2 · Var(f) · M(g)<sup>2</sup> + 2 · Var(g) · M(f)<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade2010B.lean#L382) · `PutnamBench.putnam_2013_b4`

## `putnam_2013_b5`

Let n ∈ ℕ with n ≥ 1. Let k be an element of {1, 2, …, n}. For every function f from {1, 2, …, n} to {1, 2, …, n}, let fiter(f) be the statement that for every element x of {1, 2, …, n}, there is j ∈ ℕ such that (f applied j times to x) ≤ k.

Then the *cardinality* of (the set of functions f from {1, 2, …, n} to {1, 2, …, n} such that fiter(f)) = k · n<sup>(n − 1)₊</sup>.

[Lean declaration](../PutnamBench/Decade2010B.lean#L400) · `PutnamBench.putnam_2013_b5`

## `putnam_2014_b1`

For every N ∈ ℕ and every list d of natural numbers, write overexpansion(N, d) for the statement that N = ∑<sub>0 ≤ i < the *length* of d</sub> d[i] · 10<sup>(i : ℕ)</sup> and *last entry with default*(d) ≠ 0 and (a ∈ {0, 1, …, 10} for every a ∈ d). Let S ⊆ ℕ.

Suppose that for every N ∈ ℕ, N ∈ S if and only if (N > 0 and there is exactly one list d of natural numbers such that overexpansion(N, d)).

Then S = *answer to Putnam 2014 B1*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L418) · `PutnamBench.putnam_2014_b1`

## `putnam_2014_b2`

*answer to Putnam 2014 B2* is the greatest t ∈ ℝ for which there is a function f from ℝ to ℝ such that (for every element x of [1, 3], −1 ≤ f(x) ≤ 1) and ∫<sub>(1, 3)</sub> f(x) dx = 0 and ∫<sub>(1, 3)</sub> f(x) / x dx = t.

[Lean declaration](../PutnamBench/Decade2010B.lean#L436) · `PutnamBench.putnam_2014_b2`

## `putnam_2014_b3`

Let m and n be natural numbers. Let A be a matrix of size m × n over ℚ.

Suppose that m, n > 0. Suppose that the *cardinality* of {p ∈ ℕ : p is *prime* and there are i ∈ {0, …, m − 1} and j ∈ {0, …, n − 1} such that |A(i, j)| = p} ≥ m + n.

Then the *rank* of A ≥ 2.

[Lean declaration](../PutnamBench/Decade2010B.lean#L453) · `PutnamBench.putnam_2014_b3`

## `putnam_2014_b4`

Let n ∈ ℕ. Let P be a polynomial over ℂ.

Suppose that n > 0. Suppose that *degree*(P) = n and for every k ∈ ℕ with 0 ≤ k ≤ n, the coefficient of degree k in P = 2<sup>k · (n − k)₊</sup>.

Let r ∈ the *multiset of roots* of P.

Then Im(r) = 0.

[Lean declaration](../PutnamBench/Decade2010B.lean#L470) · `PutnamBench.putnam_2014_b4`

## `putnam_2014_b6`

Let f be a function from ℝ to ℝ.

Suppose that there is K ∈ ℝ such that K > 0 and (|f(x) − f(y)| ≤ K · |x − y| for all x, y ∈ [0, 1]). Suppose that for every r ∈ ℚ with 0 ≤ r ≤ 1, there are a, b ∈ ℤ such that f(r) = a + b · r.

Then there is a finite set I of *possibly empty bounded closed intervals* of real numbers with the following properties:
- Let Iᵢ ∈ I. There are m, c ∈ ℝ, depending only on f, I and Iᵢ, with the following property. Let x ∈ *set of points*(Iᵢ). Then f(x) = c + m · x.
- [0, 1] = (the union of *set of points*(Iᵢ) over all Iᵢ ∈ I).

[Lean declaration](../PutnamBench/Decade2010B.lean#L486) · `PutnamBench.putnam_2014_b6`

## `putnam_2015_b1`

Let f be a function from ℝ to ℝ. Let nzeros be a relation between functions from ℝ to ℝ and natural numbers.

Suppose that f is 2 times continuously differentiable and f<sup>(2)</sup> is differentiable. Suppose that for every function g from ℝ to ℝ, for every n ∈ ℕ, nzeros(g, n) means that the *cardinality* of {x ∈ ℝ : g(x) = 0} ≥ n. Suppose that nzeros(f, 5).

Then nzeros(f + 6 · f′ + 12 · f<sup>(2)</sup> + 8 · f<sup>(3)</sup>, 2).

[Lean declaration](../PutnamBench/Decade2010B.lean#L502) · `PutnamBench.putnam_2015_b1`

## `putnam_2015_b2`

Let sets be a sequence of subsets of ℕ. Let Smin3 be a function from subsets of ℕ and {0, 1, 2} to ℕ. Let sums be a sequence of natural numbers.

Suppose that sets(0) = {m ∈ ℕ : m ≥ 1}. Suppose that for every S ⊆ ℕ, if the *cardinality* of S ≥ 3, then Smin3(S, 0) = the *infimum* of S and Smin3(S, 1) = the *infimum* of (S ∖ {Smin3(S, 0)}) and Smin3(S, 2) = the *infimum* of (S ∖ {Smin3(S, 0), Smin3(S, 1)}). Suppose that sums(n) = Smin3(sets(n), 0) + Smin3(sets(n), 1) + Smin3(sets(n), 2) for every n ∈ ℕ. Suppose that sets(n + 1) = sets(n) ∖ {Smin3(sets(n), 0), Smin3(sets(n), 1), Smin3(sets(n), 2), sums(n)} for every n ∈ ℕ.

The following holds if and only if *answer to Putnam 2015 B2* is true:
- There is n ∈ ℕ such that the list [5, 1, 0, 2] is a prefix of the digits of sums(n) in base 10 from right to left.

[Lean declaration](../PutnamBench/Decade2010B.lean#L523) · `PutnamBench.putnam_2015_b2`

## `putnam_2015_b3`

Let M be a matrix of size 2 × 2 over ℝ. Let S denote the set of matrices M' of size 2 × 2 over ℝ such that M'(0, 1) − M'(0, 0) = M'(1, 0) − M'(0, 1) and M'(1, 0) − M'(0, 1) = M'(1, 1) − M'(1, 0).

All of the following hold if and only if M ∈ *answer to Putnam 2015 B3*:
- M ∈ S.
- There is k ∈ ℕ such that k > 1 and M<sup>k</sup> ∈ S.

[Lean declaration](../PutnamBench/Decade2010B.lean#L542) · `PutnamBench.putnam_2015_b3`

## `putnam_2015_b4`

Let quotientof be a function from ℚ to ℤ × ℕ.

Suppose that quotientof(q) = (*numerator*(q), the *denominator* of q) for every q ∈ ℚ.

Then quotientof(*infinite sum*((t ↦ (2<sup>t(0)</sup> / (3<sup>t(1)</sup> · 5<sup>t(2)</sup>) if (t(n) > 0 for every element n of {0, 1, 2}) and t(0) < t(1) + t(2) and t(1) < t(2) + t(0) and t(2) < t(0) + t(1), and 0 otherwise)), *unconditional summation*(the type ({0, 1, 2} → ℤ)))) = *answer to Putnam 2015 B4*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L557) · `PutnamBench.putnam_2015_b4`

## `putnam_2015_b5`

Let P be the sequence of natural numbers defined by P(n) = the *number of elements* of (the set of functions pi from {1, …, n} to {1, …, n} such that pi is *bijective* and for all elements i and j of {1, …, n}, if *absolute difference*(i, j) = 1, then *absolute difference*(pi(i), pi(j)) ≤ 2). Let n ∈ ℕ with n ≥ 2.

Then in ℤ, P(n + 5) − P(n + 4) − P(n + 3) + P(n) = *answer to Putnam 2015 B5*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L573) · `PutnamBench.putnam_2015_b5`

## `putnam_2015_b6`

Let A be a sequence of natural numbers.

Suppose that for every k ∈ ℕ with k > 0, A(k) = the *cardinality* of {j ∈ ℕ : j is *odd* and j ∣ k and j < √(2 · k)}.

Then ∑<sub>1 ≤ k ≤ K</sub> (−1)<sup>(k : ℝ) − 1</sup> · (A(k) / k) → *answer to Putnam 2015 B6* as K → ∞.

[Lean declaration](../PutnamBench/Decade2010B.lean#L589) · `PutnamBench.putnam_2015_b6`

## `putnam_2016_b1`

Let x be a sequence of real numbers.

Suppose that x(0) = 1. Suppose that x(n + 1) = *ln*(exp(x(n)) − x(n)) for every n ∈ ℕ.

Then ∑<sub>n = 0</sub><sup>∞</sup> x(n) = *answer to Putnam 2016 B1*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L605) · `PutnamBench.putnam_2016_b1`

## `putnam_2016_b2`

Call n ∈ ℤ squarish if n is *a square* or there is w ∈ ℤ such that |n − w<sup>2</sup>| is *a square* and (|n − w<sup>2</sup>| ≤ |n − v<sup>2</sup>| for every v ∈ ℕ). Let S be the function from ℤ to ℕ defined by S(n) = #{i ∈ {1, …, n} : i is squarish}. For all α, β ∈ ℝ, let p(α, β) be the statement that α, β > 0 and (S(N) : ℝ) / N<sup>α</sup> → β as N → ∞ in ℤ.

At least one of the following holds:
- Let α and β be real numbers. Then (α, β) = *answer to Putnam 2016 B2* if and only if p(α, β).
- There are no α, β ∈ ℝ such that p(α, β).

[Lean declaration](../PutnamBench/Decade2010B.lean#L624) · `PutnamBench.putnam_2016_b2`

## `putnam_2016_b3`

Let S be a finite set of functions from {0, 1} to ℝ.

Suppose that vol(the convex hull of {A, B, C}) ≤ 1 for all A, B, C ∈ S.

Then there are functions A', B' and C' from {0, 1} to ℝ such that vol(the convex hull of {A', B', C'}) = 4 and the *underlying set* of S ⊆ the convex hull of {A', B', C'}.

[Lean declaration](../PutnamBench/Decade2010B.lean#L641) · `PutnamBench.putnam_2016_b3`

## `putnam_2016_b4`

Let n ∈ ℕ with n ≥ 1. Let mats01 denote the set of matrices A of size (2 · n) × (2 · n) over ℝ such that for all i, j ∈ {0, …, 2 · n − 1}, A(i, j) = 0 or A(i, j) = 1.

Then (∑<sub>A ∈ mats01</sub> the *determinant* of ((A : ℝ<sup>(2 · n) × (2 · n)</sup>) − *transpose*(A))) / (the *number of elements* of mats01) = *answer to Putnam 2016 B4*(n).

[Lean declaration](../PutnamBench/Decade2010B.lean#L656) · `PutnamBench.putnam_2016_b4`

## `putnam_2016_b5`

Let f be a function from (1, ∞) to (1, ∞).

f ∈ *answer to Putnam 2016 B5* if and only if the following holds:
- Let x and y be elements of (1, ∞). Suppose that x<sup>2</sup> ≤ (y : ℝ) ≤ x<sup>3</sup>. Then f(x)<sup>2</sup> ≤ (f(y) : ℝ) ≤ f(x)<sup>3</sup>.

[Lean declaration](../PutnamBench/Decade2010B.lean#L671) · `PutnamBench.putnam_2016_b5`

## `putnam_2016_b6`

∑<sub>k = 0</sub><sup>∞</sup> ((−1)<sup>(k : ℤ) + 1 − 1</sup> / (k + 1)) · (∑<sub>n = 0</sub><sup>∞</sup> 1 / ((k + 1) · 2<sup>n</sup> + 1)) = *answer to Putnam 2016 B6*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L683) · `PutnamBench.putnam_2016_b6`

## `putnam_2017_b1`

Let lines be a set of sets of functions from {0, 1} to ℝ. Let L₁ and L₂ be sets of functions from {0, 1} to ℝ.

Suppose that L₁, L₂ ∈ lines. Suppose that L₁ ≠ L₂. Suppose that lines = (the set of sets L of functions from {0, 1} to ℝ such that there are functions v and w from {0, 1} to ℝ such that w ≠ 0 and L = (the set of functions p from {0, 1} to ℝ such that there is t ∈ ℝ such that p = v + (t • w))).

L₁ ∩ L₂ ≠ ∅ if and only if the following holds:
- Let λ ∈ ℝ. Suppose that λ ≠ 0. Let P be a function from {0, 1} to ℝ. Suppose that P ∉ L₁ and P ∉ L₂. Then there are functions A₁ and A₂ from {0, 1} to ℝ such that A₁ ∈ L₁ and A₂ ∈ L₂ and A₂ − P = λ • (A₁ − P).

[Lean declaration](../PutnamBench/Decade2010B.lean#L698) · `PutnamBench.putnam_2017_b1`

## `putnam_2017_b2`

Let S be a function from ℤ and ℕ to ℤ. Let p be a relation between integers and natural numbers. Let q be a property of integers.

Suppose that S is given by S(a, k) = ∑<sub>i = 0</sub><sup>k − 1</sup> (a + i) for a ∈ ℤ and k ∈ ℕ. Suppose that for every N ∈ ℤ, for every k ∈ ℕ, p(N, k) if and only if (there is a ∈ ℤ such that a > 0 and S(a, k) = N). Suppose that for every N ∈ ℤ, q(N) if and only if (p(N, 2017) and for every k ∈ ℕ with k > 1 and k ≠ 2017, p(N, k) does not hold).

Then *answer to Putnam 2017 B2* is the least a ∈ ℤ such that q(S(a, 2017)).

[Lean declaration](../PutnamBench/Decade2010B.lean#L720) · `PutnamBench.putnam_2017_b2`

## `putnam_2017_b3`

Let f be a function from ℝ to ℝ. Let c be a sequence of real numbers.

Suppose that for every n ∈ ℕ, c(n) = 0 or c(n) = 1. Suppose that f(x) = ∑<sub>n = 0</sub><sup>∞</sup> c(n) · x<sup>n</sup> for every x ∈ ℝ. Suppose that f(2 / 3) = 3 / 2.

Then f(1 / 2) is *irrational*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L739) · `PutnamBench.putnam_2017_b3`

## `putnam_2017_b4`

∑<sub>k = 0</sub><sup>∞</sup> (3 · *ln*(4 · k + 2) / (4 · k + 2) − *ln*(4 · k + 3) / (4 · k + 3) − *ln*(4 · k + 4) / (4 · k + 4) − *ln*(4 · k + 5) / (4 · k + 5)) = *answer to Putnam 2017 B4*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L753) · `PutnamBench.putnam_2017_b4`

## `putnam_2017_b6`

Let S be a finite set of functions from {0, 1, …, 63} to {1, …, 2017}.

Suppose that for every function x from {0, 1, …, 63} to {1, …, 2017}, x ∈ S if and only if (x is injective and 2017 ∣ ∑<sub>i : i ∈ {0, 1, …, 63}</sub> ((x(i) : ℤ) if i ≤ ⟨1⟩, and i · (x(i) : ℤ) otherwise)).

Then #S = *answer to Putnam 2017 B6*.

[Lean declaration](../PutnamBench/Decade2010B.lean#L765) · `PutnamBench.putnam_2017_b6`

## `putnam_2018_b1`

Let P and Pvdiff be finite sets of functions from {0, 1} to ℤ. Let v be a function from {0, 1} to ℤ.

Suppose that P = (the set of functions v' from {0, 1} to ℤ such that 0 ≤ v'(0) ≤ 2 and 0 ≤ v'(1) ≤ 100). Suppose that Pvdiff = P ∖ {v}.

All of the following hold if and only if v ∈ *answer to Putnam 2018 B1*:
- v ∈ P.
- There are finite sets Q and R of functions from {0, 1} to ℤ such that Q ∪ R = Pvdiff and Q ∩ R = ∅ and #Q = #R and (the sum of q(0) over all q ∈ Q) = (the sum of r(0) over all r ∈ R) and (the sum of q(1) over all q ∈ Q) = (the sum of r(1) over all r ∈ R).

[Lean declaration](../PutnamBench/Decade2010B.lean#L783) · `PutnamBench.putnam_2018_b1`

## `putnam_2018_b2`

Let n ∈ ℕ with n > 0. Let f be a sequence of functions from ℂ to ℂ.

Suppose that f(n, z) = ∑<sub>i = 0</sub><sup>n − 1</sup> (n − i) · z<sup>i</sup> for every z ∈ ℂ.

Let z ∈ ℂ with ‖z‖ ≤ 1.

Then f(n, z) ≠ 0.

[Lean declaration](../PutnamBench/Decade2010B.lean#L802) · `PutnamBench.putnam_2018_b2`

## `putnam_2018_b3`

Let n ∈ ℕ with 0 < n.

The following holds if and only if n ∈ *answer to Putnam 2018 B3*:
- n < 10<sup>100</sup> and n ∣ 2<sup>n</sup> and (n : ℤ) − 1 ∣ 2<sup>n</sup> − 1 and (n : ℤ) − 2 ∣ 2<sup>n</sup> − 2.

[Lean declaration](../PutnamBench/Decade2010B.lean#L816) · `PutnamBench.putnam_2018_b3`

## `putnam_2018_b4`

Let a ∈ ℝ. Let x be a sequence of real numbers.

Suppose that x(0) = 1. Suppose that x(1) = a and x(2) = a. Suppose that x(n + 3) = 2 · x(n + 2) · x(n + 1) − x(n) for every n ∈ ℕ. Suppose that there is n ∈ ℕ such that x(n) = 0.

Then there is c ∈ ℕ such that c > 0 and x is *periodic* with period c.

[Lean declaration](../PutnamBench/Decade2010B.lean#L830) · `PutnamBench.putnam_2018_b4`

## `putnam_2018_b5`

Let f be a function from ({0, 1} → ℝ) to ({0, 1} → ℝ).

Suppose that f is continuously differentiable. Suppose that for every function x from {0, 1} to ℝ, for all elements i and j of {0, 1}, 0 < ∂<sub>i</sub>f(x, j). Suppose that 0 < ∇<sub>the vector (1, 0)</sub>f(x, 0) · ∇<sub>the vector (0, 1)</sub>f(x, 1) − (1 / 4) · (∇<sub>the vector (1, 0)</sub>f(x, 1) + ∇<sub>the vector (0, 1)</sub>f(x, 0))<sup>2</sup> for every function x from {0, 1} to ℝ.

Then f is injective.

[Lean declaration](../PutnamBench/Decade2010B.lean#L849) · `PutnamBench.putnam_2018_b5`

## `putnam_2018_b6`

Let S be a finite set of functions from {0, …, 2017} to ℤ.

Suppose that the *underlying set* of S = (the set of functions s from {0, …, 2017} to ℤ such that (s(i) ∈ {1, 2, 3, 4, 5, 6, 10} for every i ∈ {0, …, 2017}) and ∑<sub>0 ≤ i < 2018</sub> s(i) = 3860).

Then in ℝ, #S ≤ 2<sup>3860</sup> · (2018 / 2048)<sup>2018</sup>.

[Lean declaration](../PutnamBench/Decade2010B.lean#L864) · `PutnamBench.putnam_2018_b6`

## `putnam_2019_b1`

Let n ∈ ℕ. Let Pn be a set of functions from {0, 1} to ℤ. Let pZtoR be a function from ({0, 1} → ℤ) to ℝ<sup>2</sup>. Let sPnsquare be a property of finite sets of functions from {0, 1} to ℤ.

Suppose that Pn = (the set of functions p from {0, 1} to ℤ such that (p(0) = 0 and p(1) = 0) or there is k ∈ ℕ such that k ≤ n and p(0)<sup>2</sup> + p(1)<sup>2</sup> = 2<sup>k</sup>). Suppose that for every function p from {0, 1} to ℤ, pZtoR(p)(i) = p(i) for every element i of {0, 1}. Suppose that for every finite set sPn of functions from {0, 1} to ℤ, sPnsquare(sPn) if and only if (#sPn = 4 and there is a function p4 from {0, …, 3} to ({0, 1} → ℤ) such that the set of values of p4 is exactly the *underlying set* of sPn and (there is s ∈ ℝ such that s > 0 and (*distance*(pZtoR(p4(i)), pZtoR(p4(i + 1 (mod 4)))) = s for every i ∈ {0, …, 3})) and *distance*(pZtoR(p4(0)), pZtoR(p4(2))) = *distance*(pZtoR(p4(1)), pZtoR(p4(3)))).

Then the *cardinality* of (the set of finite sets sPn of functions from {0, 1} to ℤ such that the *underlying set* of sPn ⊆ Pn and sPnsquare(sPn)) = *answer to Putnam 2019 B1*(n).

[Lean declaration](../PutnamBench/Decade2010B.lean#L883) · `PutnamBench.putnam_2019_b1`

## `putnam_2019_b2`

Let a be the sequence of real numbers defined by a(n) = ∑<sub>k : 1 ≤ k ≤ (n : ℤ) − 1</sub> *sin*((2 · k − 1) · π / (2 · n)) / (*cos*((k − 1) · π / (2 · n))<sup>2</sup> · *cos*(k · π / (2 · n))<sup>2</sup>).

Then a(n) / n<sup>3</sup> → *answer to Putnam 2019 B2* as n → ∞.

[Lean declaration](../PutnamBench/Decade2010B.lean#L903) · `PutnamBench.putnam_2019_b2`

## `putnam_2019_b3`

Let n ∈ ℕ with n > 0. Let Q be a matrix of size n × n over ℝ.

Suppose that for all i, j ∈ {0, …, n − 1}, if i ≠ j, then *dot product*(Q(i), Q(j)) = 0 and *dot product*(*transpose*(Q, i), *transpose*(Q, j)) = 0. Suppose that for every i ∈ {0, …, n − 1}, *dot product*(Q(i), Q(i)) = 1 and *dot product*(*transpose*(Q, i), *transpose*(Q, i)) = 1.

Let u be a matrix of size n × 1 over ℝ.

Suppose that *transpose*(u) · u = 1.

Let P be a matrix of size n × n over ℝ equal to 1 − 2 · (u · *transpose*(u)).

Suppose that the *determinant* of (Q − 1) ≠ 0.

Then the *determinant* of (P · Q − 1) is 0.

[Lean declaration](../PutnamBench/Decade2010B.lean#L924) · `PutnamBench.putnam_2019_b3`

## `putnam_2019_b4`

Let f be a function from ({0, 1} → ℝ) to ℝ. Let vec be a function from ℝ and ℝ to ({0, 1} → ℝ).

Suppose that f is 2 times continuously differentiable. Suppose that for all x, y ∈ ℝ, vec(x, y, 0) = x and vec(x, y, 1) = y. Suppose that for every x ∈ ℝ with x ≥ 1, for every y ∈ ℝ with y ≥ 1, x · (x' ↦ f(vec(x', y)))′(x) + y · (y' ↦ f(vec(x, y')))′(y) = x · y · *ln*(x · y). Suppose that for every x ∈ ℝ with x ≥ 1, for every y ∈ ℝ with y ≥ 1, x<sup>2</sup> · (x' ↦ f(vec(x', y)))<sup>(2)</sup>(x) + y<sup>2</sup> · (y' ↦ f(vec(x, y')))<sup>(2)</sup>(y) = x · y.

Then *answer to Putnam 2019 B4* equals the *infimum* of {r ∈ ℝ : there is s ∈ ℝ such that s ≥ 1 and f(vec(s + 1, s + 1)) − f(vec(s + 1, s)) − f(vec(s, s + 1)) + f(vec(s, s)) = r}.

[Lean declaration](../PutnamBench/Decade2010B.lean#L949) · `PutnamBench.putnam_2019_b4`

## `putnam_2019_b5`

Let F be a sequence of integers. Let P be a polynomial over ℝ.

Suppose that for every x ≥ 1, F(x + 2) = F(x + 1) + F(x). Suppose that F(1) = 1 and F(2) = 1. Suppose that *degree*(P) = 1008. Suppose that for every n ∈ ℕ with n ≤ 1008, in ℝ, P(2 · n + 1) = F(2 · n + 1).

Let j and k be natural numbers.

The following holds if and only if (j, k) = *answer to Putnam 2019 B5*:
- (in ℝ, P(2019) = F(j) − F(k)) and j, k ≥ 1.

[Lean declaration](../PutnamBench/Decade2010B.lean#L971) · `PutnamBench.putnam_2019_b5`

## `putnam_2019_b6`

Let n ∈ ℕ. For all functions p and q from {0, …, n − 1} to ℤ, let neighbors(p, q) be the statement that there is i ∈ {0, …, n − 1} such that |p(i) − q(i)| = 1 and for every j ∈ {0, …, n − 1} with j ≠ i, p(j) = q(j).

All of the following hold if and only if n ∈ *answer to Putnam 2019 B6*:
- 1 ≤ n.
- There is a set S of functions from {0, …, n − 1} to ℤ with the following properties:
  - Let p ∈ S. Let q be a function from {0, …, n − 1} to ℤ. Suppose that neighbors(p, q). Then q ∉ S.
  - Let p be a function from {0, …, n − 1} to ℤ. Suppose that p ∉ S. Then the *cardinality* of (the set of q ∈ S such that neighbors(p, q)) is 1.

[Lean declaration](../PutnamBench/Decade2010B.lean#L992) · `PutnamBench.putnam_2019_b6`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *continuous at* Y” stands for *continuous at*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *a square* | `IsSquare` |
| *absolute difference* | `Nat.dist` |
| *absolute value* | `abs` |
| *answer to Putnam 2010 B1* | `PutnamBench.putnam_2010_b1_solution` |
| *answer to Putnam 2010 B2* | `PutnamBench.putnam_2010_b2_solution` |
| *answer to Putnam 2010 B3* | `PutnamBench.putnam_2010_b3_solution` |
| *answer to Putnam 2010 B4* | `PutnamBench.putnam_2010_b4_solution` |
| *answer to Putnam 2010 B5* | `PutnamBench.putnam_2010_b5_solution` |
| *answer to Putnam 2011 B2* | `PutnamBench.putnam_2011_b2_solution` |
| *answer to Putnam 2011 B3* | `PutnamBench.putnam_2011_b3_solution` |
| *answer to Putnam 2012 B3* | `PutnamBench.putnam_2012_b3_solution` |
| *answer to Putnam 2012 B4* | `PutnamBench.putnam_2012_b4_solution` |
| *answer to Putnam 2013 B1* | `PutnamBench.putnam_2013_b1_solution` |
| *answer to Putnam 2013 B2* | `PutnamBench.putnam_2013_b2_solution` |
| *answer to Putnam 2013 B3* | `PutnamBench.putnam_2013_b3_solution` |
| *answer to Putnam 2014 B1* | `PutnamBench.putnam_2014_b1_solution` |
| *answer to Putnam 2014 B2* | `PutnamBench.putnam_2014_b2_solution` |
| *answer to Putnam 2015 B2* | `PutnamBench.putnam_2015_b2_solution` |
| *answer to Putnam 2015 B3* | `PutnamBench.putnam_2015_b3_solution` |
| *answer to Putnam 2015 B4* | `PutnamBench.putnam_2015_b4_solution` |
| *answer to Putnam 2015 B5* | `PutnamBench.putnam_2015_b5_solution` |
| *answer to Putnam 2015 B6* | `PutnamBench.putnam_2015_b6_solution` |
| *answer to Putnam 2016 B1* | `PutnamBench.putnam_2016_b1_solution` |
| *answer to Putnam 2016 B2* | `PutnamBench.putnam_2016_b2_solution` |
| *answer to Putnam 2016 B4* | `PutnamBench.putnam_2016_b4_solution` |
| *answer to Putnam 2016 B5* | `PutnamBench.putnam_2016_b5_solution` |
| *answer to Putnam 2016 B6* | `PutnamBench.putnam_2016_b6_solution` |
| *answer to Putnam 2017 B2* | `PutnamBench.putnam_2017_b2_solution` |
| *answer to Putnam 2017 B4* | `PutnamBench.putnam_2017_b4_solution` |
| *answer to Putnam 2017 B6* | `PutnamBench.putnam_2017_b6_solution` |
| *answer to Putnam 2018 B1* | `PutnamBench.putnam_2018_b1_solution` |
| *answer to Putnam 2018 B3* | `PutnamBench.putnam_2018_b3_solution` |
| *answer to Putnam 2019 B1* | `PutnamBench.putnam_2019_b1_solution` |
| *answer to Putnam 2019 B2* | `PutnamBench.putnam_2019_b2_solution` |
| *answer to Putnam 2019 B4* | `PutnamBench.putnam_2019_b4_solution` |
| *answer to Putnam 2019 B5* | `PutnamBench.putnam_2019_b5_solution` |
| *answer to Putnam 2019 B6* | `PutnamBench.putnam_2019_b6_solution` |
| *bijective* | `Function.Bijective` |
| *cardinality* | `Set.encard` |
| *continuous at* | `ContinuousAt` |
| *continuous function* | `ContinuousMap` |
| *cos* | `Real.cos` |
| *degree* | `Polynomial.degree` |
| *denominator* | `Rat.den` |
| *determinant* | `Matrix.det` |
| *distance* | `Dist.dist` |
| *dot product* | `dotProduct` |
| *greatest* | `IsGreatest` |
| *infimum* | `InfSet.sInf` |
| *infinite sum* | `tsum` |
| *irrational* | `Irrational` |
| *last entry with default* | `List.getLastI` |
| *length* | `List.length` |
| *ln* | `Real.log` |
| *multiset of roots* | `Polynomial.roots` |
| *nearest integer* | `round` |
| *number of elements* | `Set.ncard` |
| *numerator* | `Rat.num` |
| *odd* | `Odd` |
| *periodic* | `Function.Periodic` |
| *permutation sign* | `Equiv.Perm.signAux` |
| *possibly empty bounded closed interval* | `Interval` |
| *prime* | `Nat.Prime` |
| *range* | `Set.range` |
| *rank* | `Matrix.rank` |
| *set of points* | `Interval.coeHom` |
| *sin* | `Real.sin` |
| *strictly increasing* | `StrictMono` |
| *supremum* | `SupSet.sSup` |
| *transpose* | `Matrix.transpose` |
| *true* | `Bool.true` |
| *unconditional summation* | `SummationFilter.unconditional` |
| *underlying set* | `SetLike.coe` |
