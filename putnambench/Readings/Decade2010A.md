# The 2010s, A problems (55 problems)

Declarations: PutnamBench/Decade2010A.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_2010_a1`

Let n ∈ ℕ. Let kboxes be a property of natural numbers.

Suppose that n > 0. Suppose that for every k ∈ ℕ, kboxes(k) means that (there is a function boxes from {1, …, n} to {0, …, k − 1} such that for all i, j ∈ {0, …, k − 1}, (the sum of (x : ℕ) over all x ∈ {s ∈ *set of all elements* : boxes(s) = i}) = (the sum of (x : ℕ) over all x ∈ {s ∈ *set of all elements* : boxes(s) = j})).

Then *answer to Putnam 2010 A1*(n) is the greatest element with the property kboxes.

[Lean declaration](../PutnamBench/Decade2010A.lean#L24) · `PutnamBench.putnam_2010_a1`

## `putnam_2010_a2`

*answer to Putnam 2010 A2* equals the set of functions f from ℝ to ℝ such that f is differentiable and for every x ∈ ℝ, for every n ∈ ℤ with n > 0, f′(x) = (f(x + n) − f(x)) / n.

[Lean declaration](../PutnamBench/Decade2010A.lean#L41) · `PutnamBench.putnam_2010_a2`

## `putnam_2010_a3`

Let h be a function from ℝ × ℝ to ℝ. Let a, b and M be real numbers.

Suppose that h is continuously differentiable. Suppose that h(x) = a · ∇<sub>(1, 0)</sub>h(x) + b · ∇<sub>(0, 1)</sub>h(x) for every pair x in ℝ × ℝ. Suppose that |h(x)| ≤ M for every pair x in ℝ × ℝ.

Then h = 0.

[Lean declaration](../PutnamBench/Decade2010A.lean#L54) · `PutnamBench.putnam_2010_a3`

## `putnam_2010_a4`

Let n ∈ ℕ with n > 0.

Then (10<sup>10<sup>10<sup>n</sup></sup></sup> + 10<sup>10<sup>n</sup></sup> + 10<sup>n</sup> − 1)₊ is not *prime*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L66) · `PutnamBench.putnam_2010_a4`

## `putnam_2010_a5`

Let G be a type that is a *group*. Let i be an injective function from G to ({0, 1, 2} → ℝ).

Suppose that for all elements a and b of G, *cross product*(i(a), i(b)) = i(a · b) or *cross product*(i(a), i(b)) = 0.

Let a and b be elements of G.

Then *cross product*(i(a), i(b)) = 0.

[Lean declaration](../PutnamBench/Decade2010A.lean#L79) · `PutnamBench.putnam_2010_a5`

## `putnam_2010_a6`

Let f be a function from ℝ to ℝ.

Suppose that f is *strictly decreasing on* [0, ∞) and f is *continuous on* [0, ∞) and f(x) → 0 as x → ∞.

Then there is no y ∈ ℝ such that ∫<sub>x ∈ [0, z)</sub> (f(x) − f(x + 1)) / f(x) dx → y as z → ∞ in ℝ.

[Lean declaration](../PutnamBench/Decade2010A.lean#L94) · `PutnamBench.putnam_2010_a6`

## `putnam_2011_a1`

Call a list P of functions from {0, 1} to ℤ growing if the *length* of P ≥ 3 and P[0]<sub>0</sub> = 0 and there is a function l from {0, …, ((the *length* of P) − 1)₊ − 1} to ℕ such that (0 < l(i) for every i ∈ {0, …, ((the *length* of P) − 1)₊ − 1}) and l is *strictly increasing* and for every i ∈ {0, …, ((the *length* of P) − 1)₊ − 1}, (if (i : ℕ) mod 4 = 0, then P[i]\(0) + l(i) = P[i + 1]<sub>0</sub>(0) and P[i]\(1) = P[i + 1]<sub>0</sub>(1)) and (if (i : ℕ) mod 4 = 1, then P[i]\(0) = P[i + 1]<sub>0</sub>(0) and P[i]\(1) + l(i) = P[i + 1]<sub>0</sub>(1)) and (if (i : ℕ) mod 4 = 2, then P[i]\(0) − l(i) = P[i + 1]<sub>0</sub>(0) and P[i]\(1) = P[i + 1]<sub>0</sub>(1)) and (if (i : ℕ) mod 4 = 3, then P[i]\(0) = P[i + 1]<sub>0</sub>(0) and P[i]\(1) − l(i) = P[i + 1]<sub>0</sub>(1)).

Then the *cardinality* of (the set of functions p from {0, 1} to ℤ such that 0 ≤ p(0) ≤ 2011 and 0 ≤ p(1) ≤ 2011 and there is no list spiral of functions from {0, 1} to ℤ such that spiral is growing and *last entry*(spiral) = p) = *answer to Putnam 2011 A1*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L112) · `PutnamBench.putnam_2011_a1`

## `putnam_2011_a2`

Let a and b be sequences of real numbers.

Suppose that for every n ∈ ℕ, a(n) > 0 and b(n) > 0. Suppose that a(0) = 1 and b(0) = 1. Suppose that for every n ≥ 1, b(n) = b((n − 1)₊) · a(n) − 2. Suppose that there is B ∈ ℝ such that |b(n)| ≤ B for every n ∈ ℕ.

Then ∑<sub>0 ≤ i < n</sub> 1 / (∏<sub>0 ≤ j < i + 1</sub> a(j)) → *answer to Putnam 2011 A2* as n → ∞.

[Lean declaration](../PutnamBench/Decade2010A.lean#L134) · `PutnamBench.putnam_2011_a2`

## `putnam_2011_a3`

(*answer to Putnam 2011 A3*)<sub>2</sub> > 0 and r<sup>(*answer to Putnam 2011 A3*)<sub>1</sub></sup> · ∫<sub>(0, π / 2)</sub> x<sup>r</sup> · *sin*(x) dx / ∫<sub>(0, π / 2)</sub> x<sup>r</sup> · *cos*(x) dx → (*answer to Putnam 2011 A3*)<sub>2</sub> as r → ∞.

[Lean declaration](../PutnamBench/Decade2010A.lean#L149) · `PutnamBench.putnam_2011_a3`

## `putnam_2011_a4`

For every n ∈ ℕ, let nmat(n) be the statement that there is a matrix A of size n × n over ℤ such that (*dot product*(A(r), A(r)) is *even* for every r ∈ {0, …, n − 1}) and (r1 ↦ the property r2 ↦ *dot product*(A(r1), A(r2)) is *odd*) *holds pairwise*. Let n ∈ ℕ with 0 < n.

Then nmat(n) if and only if n ∈ *answer to Putnam 2011 A4*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L165) · `PutnamBench.putnam_2011_a4`

## `putnam_2011_a5`

Let F be a function from ({0, 1} → ℝ) to ℝ. Let g be a function from ℝ to ℝ. Let vec be a function from ℝ and ℝ to ({0, 1} → ℝ). Let Fgrad be a function from ({0, 1} → ℝ) to ({0, 1} → ℝ). For all functions u and v from {0, 1} to ℝ, write parallel(u, v) for the statement that there is c ∈ ℝ such that u = c • v.

Suppose that F is 2 times continuously differentiable and g is 2 times continuously differentiable. Suppose that for every function uu from {0, 1} to ℝ, if uu(0) = uu(1), then F(uu) = 0. Suppose that for every x ∈ ℝ, g(x) > 0 and x<sup>2</sup> · g(x) ≤ 1. Suppose that for all x, y ∈ ℝ, vec(x, y, 0) = x and vec(x, y, 1) = y. Suppose that for every function uv from {0, 1} to ℝ, Fgrad(uv, 0) = (x ↦ F(vec(x, uv(1))))′(uv(0)) and Fgrad(uv, 1) = (y ↦ F(vec(uv(0), y)))′(uv(1)). Suppose that for every function uv from {0, 1} to ℝ, Fgrad(uv) = 0 or parallel(Fgrad(uv), vec(g(uv(0)), −g(uv(1)))).

Then there is C ∈ ℝ, depending only on F, g, vec, Fgrad and parallel, with the following property.

Let n ∈ ℕ with n ≥ 2. Let x be a function from {0, …, n} to ℝ.

Then the *infimum* of {Fxx ∈ ℝ : there are i, j ∈ {0, …, n} such that i ≠ j and Fxx = |F(vec(x(i), x(j)))|} ≤ C / n.

[Lean declaration](../PutnamBench/Decade2010A.lean#L192) · `PutnamBench.putnam_2011_a5`

## `putnam_2011_a6`

Let G be a finite type that is an *abelian group*. Let n ∈ ℕ. Let gset ⊆ G. Let k ∈ ℕ. Let Prob be the sequence of functions from G to ℝ defined by Prob(m, x) = (the *number of elements* of (the set of functions f from {0, …, m − 1} to gset such that ∏<sub>0 ≤ i < m</sub> (f(i) : G) = x)) / k<sup>m</sup>.

Suppose that n = #*all elements*(G). Suppose that the *cardinality* of gset = k. Suppose that k < n. Suppose that 1 ∈ gset. Suppose that *subgroup generated by*(gset) = ⊤.

Then there is b ∈ ℝ with the following properties:
- 0 < b < 1.
- There is C ∈ ℝ such that C > 0 and (1 / b<sup>2 · m</sup>) · (the sum of ((Prob(m, x) − 1 / n)<sup>2</sup>) over all elements x of G) → C as m → ∞.

[Lean declaration](../PutnamBench/Decade2010A.lean#L224) · `PutnamBench.putnam_2011_a6`

## `putnam_2012_a1`

Let d be a function from {0, …, 11} to ℝ.

Suppose that for every i ∈ {0, …, 11}, 1 < d(i) < 12.

Then there are i, j, k ∈ {0, …, 11} with the following properties:
- i ≠ j.
- i ≠ k.
- j ≠ k.
- d(k) ≥ d(i).
- d(k) ≥ d(j).
- d(i)<sup>2</sup> + d(j)<sup>2</sup> > d(k)<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade2010A.lean#L246) · `PutnamBench.putnam_2012_a1`

## `putnam_2012_a2`

Let S be a type that is a *commutative semigroup*. Let a, b and c be elements of S.

Suppose that for all elements x and y of S, there is an element z of S such that x · z = y. Suppose that a · c = b · c.

Then a = b.

[Lean declaration](../PutnamBench/Decade2010A.lean#L261) · `PutnamBench.putnam_2012_a2`

## `putnam_2012_a3`

Let S be a set of real numbers equal to [−1, 1]. For every function f from ℝ to ℝ, write fsat(f) for the statement that f is *continuous on* S and (f(x) = ((2 − x<sup>2</sup>) / 2) · f(x<sup>2</sup> / (2 − x<sup>2</sup>)) for every x ∈ S) and f(0) = 1 and there is y ∈ ℝ such that *left limit with default*((x ↦ f(x) / √(1 − x)), 1) = y.

All of the following hold:
- fsat(*answer to Putnam 2012 A3*).
- Let f be a function from ℝ to ℝ. Suppose that fsat(f). Let x ∈ S. Then f(x) = *answer to Putnam 2012 A3*(x).

[Lean declaration](../PutnamBench/Decade2010A.lean#L281) · `PutnamBench.putnam_2012_a3`

## `putnam_2012_a4`

For every set s of integers, let IsFiniteAP(s) be the statement that there are n ∈ ℕ, a ∈ ℤ and d ∈ ℤ such that 0 < d and s = {x ∈ ℤ : there is i ∈ {0, …, n − 1} such that a + i · d = x}. Let q and r be integers. Let A and B be functions from {0, 1} to ℝ. Let T and S be sets of integers.

Suppose that q > 0. Suppose that A(0) < A(1) and B(0) < B(1). Suppose that T = {x ∈ ℤ : there are b, m ∈ ℤ such that (b : ℝ) ∈ [B(0), B(1)] and x = b + m · q}. Suppose that S = {a ∈ ℤ : (a : ℝ) ∈ [A(0), A(1)] and r · a ∈ T}. Suppose that (A(1) − A(0)) · (B(1) − B(0)) < q.

Then IsFiniteAP(the set of x ∈ S such that (x : ℝ) ∈ [A(0), A(1)]).

[Lean declaration](../PutnamBench/Decade2010A.lean#L308) · `PutnamBench.putnam_2012_a4`

## `putnam_2012_a5`

Let n and p be natural numbers.

Suppose that n > 0. Suppose that p is *prime*.

Let F be a finite type that is a *field*.

Suppose that (the number of elements of F) = p.

Let G be a function from matrices of size n × n over F and ({0, …, n − 1} → F) to (({0, …, n − 1} → F) → {0, …, n − 1} → F).

Suppose that for every matrix M of size n × n over F, for all functions v and x from {0, …, n − 1} to F, G(M, v, x) = v + *matrix-vector product*(M, x).

(n, p) ∈ *answer to Putnam 2012 A5* if and only if the following holds:
- There are a matrix M of size n × n over F and a function v from {0, …, n − 1} to F with the following property. There are no elements i and j of {0, 1, …, (p<sup>n</sup>) − 1} such that i ≠ j and (G(M, v) applied i + 1 times to 0) = (G(M, v) applied j + 1 times to 0).

[Lean declaration](../PutnamBench/Decade2010A.lean#L339) · `PutnamBench.putnam_2012_a5`

## `putnam_2012_a6`

For every function f from ℝ × ℝ to ℝ, let p(f) be the statement that f is *continuous* and for all x1, x2, y1, y2 ∈ ℝ, if x2 > x1, if y2 > y1 and if (x2 − x1) · (y2 − y1) = 1, then ∫<sub>x1</sub><sup>x2</sup> ∫<sub>y1</sub><sup>y2</sup> f((x, y)) dy dx = 0.

The following holds if and only if *answer to Putnam 2012 A6* is true:
- Let f be a function from ℝ × ℝ to ℝ. Let x and y be real numbers. Suppose that p(f). Then f((x, y)) = 0.

[Lean declaration](../PutnamBench/Decade2010A.lean#L363) · `PutnamBench.putnam_2012_a6`

## `putnam_2013_a2`

Let S denote {n ∈ ℤ : n > 0 and there is no m ∈ ℤ such that m<sup>2</sup> = n}. For every n ∈ ℤ and every list a of integers, let P(n, a) be the statement that the *length* of a > 0 and n < a[0]<sub>0</sub> and (there is m ∈ ℤ such that m<sup>2</sup> = n · (the *product of the entries* of a)) and (a[i] < a[i + 1] for every i ∈ {0, …, ((the *length* of a) − 1)₊ − 1}). Let T be the function from ℤ to sets of integers defined by T(n) = {m ∈ ℤ : there is a list a of integers such that P(n, a) and a[((the *length* of a) − 1)₊]<sub>0</sub> = m}. Let f be a function from ℤ to ℤ.

Suppose that for every n ∈ S, (there is r ∈ T(n) such that f(n) = r) and (f(n) ≤ r for every r ∈ T(n)).

Then f is *one-to-one on* S.

[Lean declaration](../PutnamBench/Decade2010A.lean#L388) · `PutnamBench.putnam_2013_a2`

## `putnam_2013_a3`

Let n ∈ ℕ. Let a be a function from {0, 1, 2, …, n} to ℝ. Let x ∈ ℝ with 0 < x < 1.

Suppose that ∑<sub>i : 0 ≤ i ≤ n</sub> a(i) / (1 − x<sup>(i : ℕ) + 1</sup>) = 0.

Then there is y ∈ ℝ such that 0 < y < 1 and ∑<sub>i : 0 ≤ i ≤ n</sub> a(i) · y<sup>(i : ℕ)</sup> = 0.

[Lean declaration](../PutnamBench/Decade2010A.lean#L413) · `PutnamBench.putnam_2013_a3`

## `putnam_2013_a5`

Let m ∈ ℕ. Let area2 be a function from ℝ<sup>2</sup>, ℝ<sup>2</sup> and ℝ<sup>2</sup> to ℝ. Let area3 be a function from ℝ<sup>3</sup>, ℝ<sup>3</sup> and ℝ<sup>3</sup> to ℝ. Let areadef2 and areadef3 be properties of functions from {0, …, m − 1}, {0, …, m − 1} and {0, …, m − 1} to ℝ.

Suppose that m ≥ 3. Suppose that for all a, b, c ∈ ℝ<sup>2</sup>, area2(a, b, c) = the area of the convex hull of {a, b, c}. Suppose that for all a, b, c ∈ ℝ<sup>3</sup>, area3(a, b, c) = the *real value* of *unnormalized Hausdorff measure*(2)(the convex hull of {a, b, c}). Suppose that for every function a from {0, …, m − 1}, {0, …, m − 1} and {0, …, m − 1} to ℝ, areadef2(a) if and only if (∑<sub>0 ≤ i < m</sub> ∑<sub>0 ≤ j < m</sub> ∑<sub>0 ≤ k < m</sub> (a(i, j, k) · area2(A(i), A(j), A(k)) if i < j < k, and 0 otherwise) ≥ 0 for every function A from {0, …, m − 1} to ℝ<sup>2</sup>). Suppose that for every function a from {0, …, m − 1}, {0, …, m − 1} and {0, …, m − 1} to ℝ, areadef3(a) if and only if (∑<sub>0 ≤ i < m</sub> ∑<sub>0 ≤ j < m</sub> ∑<sub>0 ≤ k < m</sub> (a(i, j, k) · area3(A(i), A(j), A(k)) if i < j < k, and 0 otherwise) ≥ 0 for every function A from {0, …, m − 1} to ℝ<sup>3</sup>).

Let a be a function from {0, …, m − 1}, {0, …, m − 1} and {0, …, m − 1} to ℝ.

Suppose that areadef2(a).

Then areadef3(a).

[Lean declaration](../PutnamBench/Decade2010A.lean#L468) · `PutnamBench.putnam_2013_a5`

## `putnam_2013_a6`

Let w be a function from ℤ and ℤ to ℤ. Let A be a function from finite sets of pairs in ℤ × ℤ to ℤ.

Suppose that w(−2, −2) = −1 and w(2, −2) = −1 and w(−2, 2) = −1 and w(2, 2) = −1. Suppose that w(−1, −2) = −2 and w(1, −2) = −2 and w(−2, −1) = −2 and w(2, −1) = −2 and w(−2, 1) = −2 and w(2, 1) = −2 and w(−1, 2) = −2 and w(1, 2) = −2. Suppose that w(0, −2) = 2 and w(−2, 0) = 2 and w(2, 0) = 2 and w(0, 2) = 2. Suppose that w(−1, −1) = 4 and w(1, −1) = 4 and w(−1, 1) = 4 and w(1, 1) = 4. Suppose that w(0, −1) = −4 and w(−1, 0) = −4 and w(1, 0) = −4 and w(0, 1) = −4. Suppose that w(0, 0) = 12. Suppose that for all a, b ∈ ℤ, if (|a| > 2 or |b| > 2), then w(a, b) = 0. Suppose that A(S) = (the sum of (the sum of w((the first component of (s − s')), the second component of (s − s')) over all s' ∈ S) over all s ∈ S) for every finite set S of pairs in ℤ × ℤ.

Let S be a finite set of pairs in ℤ × ℤ.

Suppose that S is nonempty.

Then A(S) > 0.

[Lean declaration](../PutnamBench/Decade2010A.lean#L497) · `PutnamBench.putnam_2013_a6`

## `putnam_2014_a1`

Let f be a function from ℝ to ℝ.

Suppose that f(x) = (1 − x + x<sup>2</sup>) · exp(x) for every x ∈ ℝ. Suppose that f is real analytic.

Let c be a sequence of real numbers.

Suppose that c(k) = *Taylor coefficient within*(f, k, all of ℝ, 0) for every k ∈ ℕ.

Let k ∈ ℕ.

Suppose that c(k) ≠ 0.

Then there is q ∈ ℚ with the following properties:
- c(k) = q.
- *numerator*(q) = 1 or *absolute value as a natural number*(*numerator*(q)) is *a prime element*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L521) · `PutnamBench.putnam_2014_a1`

## `putnam_2014_a2`

Let n ∈ ℕ. Let A be a matrix of size n × n over ℝ.

Suppose that n > 0. Suppose that for all i, j ∈ {0, …, n − 1}, A(i, j) = 1 / (min(i + 1, j + 1) : ℝ).

Then *answer to Putnam 2014 A2*(n) equals the *determinant* of A.

[Lean declaration](../PutnamBench/Decade2010A.lean#L540) · `PutnamBench.putnam_2014_a2`

## `putnam_2014_a3`

Let a be a sequence of real numbers.

Suppose that a(0) = 5 / 2. Suppose that for every k ≥ 1, a(k) = a((k − 1)₊)<sup>2</sup> − 2.

Then ∏<sub>k = 0</sub><sup>n − 1</sup> (1 − 1 / a(k)) → *answer to Putnam 2014 A3* as n → ∞.

[Lean declaration](../PutnamBench/Decade2010A.lean#L557) · `PutnamBench.putnam_2014_a3`

## `putnam_2014_a4`

For every sequence X of real numbers, write Xrandvar(X) for the statement that (X(n) ∈ [0, 1] for every n ∈ ℕ) and ∑<sub>n = 0</sub><sup>∞</sup> X(n) = 1. Let E be the function from ℝ<sup>ℕ</sup> and ℝ<sup>ℕ</sup> to ℝ defined by E(X, f) = ∑<sub>n = 0</sub><sup>∞</sup> f(n) · X(n).

Then *answer to Putnam 2014 A4* equals the *infimum* of {X0 ∈ ℝ : there is a sequence X of real numbers such that Xrandvar(X) and E(X, (x ∈ ℕ ↦ x)) = 1 and E(X, (x ∈ ℕ ↦ x<sup>2</sup>)) = 2 and E(X, (x ∈ ℕ ↦ x<sup>3</sup>)) = 5 and X0 = X(0)}.

[Lean declaration](../PutnamBench/Decade2010A.lean#L574) · `PutnamBench.putnam_2014_a4`

## `putnam_2014_a5`

Let P be a sequence of polynomials over ℂ.

Suppose that P(n) = ∑<sub>1 ≤ i ≤ n</sub> i · X<sup>(i − 1)₊</sup> for every n ∈ ℕ.

Let j and k be natural numbers.

Suppose that j, k > 0. Suppose that j ≠ k.

Then P(j) and P(k) are *coprime*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L589) · `PutnamBench.putnam_2014_a5`

## `putnam_2014_a6`

Let n ∈ ℕ. Let kex be a property of natural numbers.

Suppose that n > 0. Suppose that for every k ≥ 1, kex(k) means that (there are functions M and N from {0, …, k − 1} to matrices of size n × n over ℝ such that for all i, j ∈ {0, …, k − 1}, (there is p ∈ {0, …, n − 1} such that (M(i) · N(j))(p, p) = 0) if and only if i ≠ j).

All of the following hold:
- *answer to Putnam 2014 A6*(n) ≥ 1 and kex(*answer to Putnam 2014 A6*(n)).
- Let k ∈ ℕ with k ≥ 1. Suppose that kex(k). Then k ≤ *answer to Putnam 2014 A6*(n).

[Lean declaration](../PutnamBench/Decade2010A.lean#L605) · `PutnamBench.putnam_2014_a6`

## `putnam_2015_a1`

Let hyperbola denote the set of functions p from {0, 1} to ℝ such that p(1) = 1 / p(0) and p(0) > 0. Let A, B and P be functions from {0, 1} to ℝ. Let chord be a function from ({0, 1} → ℝ) and ({0, 1} → ℝ) to (ℝ → ℝ).

Suppose that A, B ∈ hyperbola and A(0) < B(0). Suppose that P ∈ hyperbola and A(0) < P(0) < B(0) and for every function P' from {0, 1} to ℝ, if (P' ∈ hyperbola and A(0) < P'(0) < B(0)), then vol(the convex hull of {A, P', B}) ≤ vol(the convex hull of {A, P, B}). Suppose that for all functions P1 and P2 from {0, 1} to ℝ, if P1(0) ≠ P2(0), then chord(P1, P2) = (x ↦ ((P2(1) − P1(1)) / (P2(0) − P1(0))) · (x − P1(0)) + P1(1)).

Then ∫<sub>(A(0), P(0))</sub> (chord(A, P, x) − 1 / x) dx = ∫<sub>(P(0), B(0))</sub> (chord(P, B, x) − 1 / x) dx.

[Lean declaration](../PutnamBench/Decade2010A.lean#L624) · `PutnamBench.putnam_2015_a1`

## `putnam_2015_a2`

Let a be a sequence of integers.

Suppose that a(0) = 1 and a(1) = 2. Suppose that for every n ≥ 2, a(n) = 4 · a((n − 1)₊) − a((n − 2)₊).

Then *answer to Putnam 2015 A2* is *odd*, *answer to Putnam 2015 A2* is *prime* and (*answer to Putnam 2015 A2* : ℤ) ∣ a(2015).

[Lean declaration](../PutnamBench/Decade2010A.lean#L643) · `PutnamBench.putnam_2015_a2`

## `putnam_2015_a3`

*log*(∏<sub>0 ≤ a < 2015</sub> ∏<sub>0 ≤ b < 2015</sub> (1 + e<sup>2 · π · i · (a + 1) · (b + 1) / 2015</sup>)) / *log*(2) = *answer to Putnam 2015 A3*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L655) · `PutnamBench.putnam_2015_a3`

## `putnam_2015_a4`

Let S be a function from ℝ to sets of integers. Let f be a function from ℝ to ℝ. Let p be a property of real numbers.

Suppose that S is given by S(x) = {n ∈ ℤ : n > 0 and ⌊n · x⌋ is *even*} for x ∈ ℝ. Suppose that f is given by f(x) = ∑<sub>n ∈ S(x)</sub> 1 / 2<sup>(n : ℤ)</sup> for x ∈ ℝ. Suppose that for every l ∈ ℝ, p(l) if and only if (f(x) ≥ l for every x ∈ [0, 1)).

Then *answer to Putnam 2015 A4* is the greatest element with the property p.

[Lean declaration](../PutnamBench/Decade2010A.lean#L670) · `PutnamBench.putnam_2015_a4`

## `putnam_2015_a5`

Let q and Nq be natural numbers.

Suppose that q is *odd*. Suppose that q > 0. Suppose that Nq = the *cardinality* of {a ∈ ℕ : 0 < a and (in ℝ, a < q / 4) and *gcd*(a, q) = 1}.

Nq is *odd* if and only if the following holds:
- There are p, k ∈ ℕ with the following properties:
  - q = p<sup>k</sup>.
  - k > 0.
  - p is *prime*.
  - p mod 8 = 5 or p mod 8 = 7.

[Lean declaration](../PutnamBench/Decade2010A.lean#L689) · `PutnamBench.putnam_2015_a5`

## `putnam_2015_a6`

Let n ∈ ℕ. Let A, B and M be matrices of size n × n over ℝ.

Suppose that n > 0. Suppose that A · M = M · B. Suppose that the *characteristic polynomial* of A = the *characteristic polynomial* of B.

Let X be a matrix of size n × n over ℝ.

Then the *determinant* of (A − M · X) = the *determinant* of (B − X · M).

[Lean declaration](../PutnamBench/Decade2010A.lean#L707) · `PutnamBench.putnam_2015_a6`

## `putnam_2016_a1`

*answer to Putnam 2016 A1* is the least j ∈ ℕ such that 0 < j and for every polynomial P over ℤ, 2016 ∣ (the value of (*formal derivative* applied j times to P) at k) for every k ∈ ℤ.

[Lean declaration](../PutnamBench/Decade2010A.lean#L722) · `PutnamBench.putnam_2016_a1`

## `putnam_2016_a2`

Let M be a sequence of natural numbers.

Suppose that for every n ∈ ℕ with n > 0, M(n) is the greatest m ∈ ℕ such that 0 < m and ((m − 1)₊ choose n) < (m choose (n − 1)₊).

Then M(n) / n → *answer to Putnam 2016 A2* as n → ∞.

[Lean declaration](../PutnamBench/Decade2010A.lean#L734) · `PutnamBench.putnam_2016_a2`

## `putnam_2016_a3`

Let f be a function from ℝ to ℝ.

Suppose that for every x ∈ ℝ with x ≠ 0, f(x) + f(1 − 1 / x) = *arctan*(x).

Then ∫<sub>0</sub><sup>1</sup> f(x) dx = *answer to Putnam 2016 A3*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L748) · `PutnamBench.putnam_2016_a3`

## `putnam_2016_a5`

Let G be a finite type that is a *group*. Let g and h be elements of G.

Suppose that *subgroup generated by*({g, h}) = ⊤ and *subgroup generated by*({g}) ≠ ⊤ and *subgroup generated by*({h}) ≠ ⊤. Suppose that the *order* of g is *odd*.

Let S ⊆ G be {g · h, (g⁻¹) · h, g · (h⁻¹), (g⁻¹) · (h⁻¹)}. Let x be an element of G.

There is a word mn over G with the following properties:
- mn has length at least 1.
- the *length* of mn ≤ (the number of elements of G).
- Let i ∈ {0, …, (the *length* of mn) − 1}. Then mn[i] ∈ S and x = the *product of the entries* of mn.

[Lean declaration](../PutnamBench/Decade2010A.lean#L766) · `PutnamBench.putnam_2016_a5`

## `putnam_2016_a6`

For every c ∈ ℝ, let p(c) be the statement that for every polynomial P over ℝ, if *degree*(P) = 3 and if (there is x ∈ [0, 1] such that P(x) = 0), then ∫<sub>0</sub><sup>1</sup> |P(x)| dx ≤ c · (the *supremum* of {y ∈ ℝ : there is x ∈ [0, 1] such that y = |P(x)|}).

Then *answer to Putnam 2016 A6* is the least element with the property p.

[Lean declaration](../PutnamBench/Decade2010A.lean#L788) · `PutnamBench.putnam_2016_a6`

## `putnam_2017_a1`

Call a set S of integers qualifying if (0 < n for every n ∈ S) and 2 ∈ S and (for every n ∈ ℤ with n > 0, if n<sup>2</sup> ∈ S, then n ∈ S) and ((n + 5)<sup>2</sup> ∈ S for every n ∈ S). Let S be a set of integers.

Suppose that S is the least element with the property qualifying.

Then (the complement of S) ∩ {n ∈ ℤ : 0 < n} = *answer to Putnam 2017 A1*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L810) · `PutnamBench.putnam_2017_a1`

## `putnam_2017_a2`

Let Q be a sequence of *rational functions* over ℚ.

Suppose that Q(0) = 1 and Q(1) = *polynomial as a rational function*(X). Suppose that Q(n + 2) = (Q(n + 1)<sup>2</sup> − 1) / Q(n) for every n ∈ ℕ.

Let n ∈ ℕ with 0 < n.

Then there is a polynomial P over ℤ such that Q(n) = *polynomial as a rational function*(*coefficientwise image*(*homomorphism from the integers*(ℚ), P)).

[Lean declaration](../PutnamBench/Decade2010A.lean#L831) · `PutnamBench.putnam_2017_a2`

## `putnam_2017_a3`

Let a and b be real numbers. Let f and g be functions from ℝ to ℝ. Let I be a sequence of real numbers.

Suppose that a < b. Suppose that f is *continuous on* [a, b] and g is *continuous on* [a, b]. Suppose that (the image of [a, b] under f) ⊆ (0, ∞) and (the image of [a, b] under g) ⊆ (0, ∞). Suppose that ∫<sub>(a, b)</sub> f(x) dx = ∫<sub>(a, b)</sub> g(x) dx. Suppose that there is an element x of [a, b] such that f(x) ≠ g(x). Suppose that for every n ∈ ℕ with n > 0, I(n) = ∫<sub>(a, b)</sub> f(x)<sup>n + 1</sup> / g(x)<sup>n</sup> dx.

All of the following hold:
- Let n ∈ ℕ with n > 0. Then I(n + 1) > I(n).
- I(m) → ∞ as m → ∞.

[Lean declaration](../PutnamBench/Decade2010A.lean#L853) · `PutnamBench.putnam_2017_a3`

## `putnam_2017_a4`

Let N ∈ ℕ. Let score be a function from {0, …, 2 · N − 1} to {0, …, 10}.

Suppose that for every k ∈ {0, …, 10}, there is i ∈ {0, …, 2 · N − 1} such that score(i) = k. Suppose that (∑<sub>0 ≤ i < 2 · N</sub> (score(i) : ℝ)) / (2 · N) = 7.4.

Then there is a finite set s of elements of {0, …, 2 · N − 1} such that #s = N and (the sum of (score(i) : ℝ) over all i ∈ s) / N = 7.4 and (the sum of (score(i) : ℝ) over all i ∈ (the complement of s)) / N = 7.4.

[Lean declaration](../PutnamBench/Decade2010A.lean#L875) · `PutnamBench.putnam_2017_a4`

## `putnam_2018_a1`

Let a and b be integers.

Suppose that a, b > 0.

Then (in ℚ, 1 / a + 1 / b = 3 / 2018) if and only if (a, b) ∈ *answer to Putnam 2018 A1*.

[Lean declaration](../PutnamBench/Decade2010A.lean#L890) · `PutnamBench.putnam_2018_a1`

## `putnam_2018_a2`

Let n ∈ ℕ. Let S be a function from {0, …, (2<sup>n</sup> − 1)₊ − 1} to subsets of ℕ. Let M be a matrix of size (2<sup>n</sup> − 1)₊ × (2<sup>n</sup> − 1)₊ over ℝ.

Suppose that n ≥ 1. Suppose that the set of values of S is exactly (the *power set* of {1, 2, …, n}) ∖ {∅}. Suppose that for all i, j ∈ {0, …, (2<sup>n</sup> − 1)₊ − 1}, M(i, j) = (0 if *equal to*(S(i) ∩ S(j), ∅) = *true*, and 1 otherwise).

Then *answer to Putnam 2018 A2*(n) equals the *determinant* of M.

[Lean declaration](../PutnamBench/Decade2010A.lean#L907) · `PutnamBench.putnam_2018_a2`

## `putnam_2018_a3`

*answer to Putnam 2018 A3* is the greatest r ∈ ℝ for which there is a function x from {0, …, 9} to ℝ with ∑<sub>0 ≤ i < 10</sub> *cos*(x(i)) = 0 such that ∑<sub>0 ≤ i < 10</sub> *cos*(3 · x(i)) = r.

[Lean declaration](../PutnamBench/Decade2010A.lean#L924) · `PutnamBench.putnam_2018_a3`

## `putnam_2018_a4`

Let m and n be natural numbers. Let a be a sequence of integers. Let G be a type that is a *group*. Let g and h be elements of G.

Suppose that m, n > 0. Suppose that *gcd*(m, n) = 1. Suppose that a(k) = ⌊((m : ℝ) · k / n)⌋ − ⌊((m : ℝ) · (k − 1) / n)⌋ for every element k of {1, 2, …, n}. Suppose that the *product of the entries* of (the list of (g · h<sup>a(k)</sup>) for the entries k of *list of numbers from the first up to and excluding the second*(1, n + 1)) = 1.

Then g · h = h · g.

[Lean declaration](../PutnamBench/Decade2010A.lean#L942) · `PutnamBench.putnam_2018_a4`

## `putnam_2018_a5`

Let f be a function from ℝ to ℝ.

Suppose that f(0) = 0. Suppose that f(1) = 1. Suppose that f(x) ≥ 0 for every x ∈ ℝ. Suppose that f is real analytic.

Then there is n ∈ ℕ with the following properties:
- n > 0.
- There is x ∈ ℝ such that f<sup>(n)</sup>(x) < 0.

[Lean declaration](../PutnamBench/Decade2010A.lean#L963) · `PutnamBench.putnam_2018_a5`

## `putnam_2018_a6`

Let A, B, C and D be vectors in ℝ<sup>2</sup>. For all P1, P2 ∈ ℝ<sup>2</sup>, let PPprops(P1, P2) be the statement that P1 ≠ P2 and there is q ∈ ℚ such that *distance*(P1, P2)<sup>2</sup> = q.

Suppose that the points of {A, B, C} are not collinear and the points of {A, B, D} are not collinear and the points of {A, C, D} are not collinear and (the points of {B, C, D} are not collinear). Suppose that PPprops(A, B) and PPprops(A, C) and PPprops(A, D) and PPprops(B, C) and PPprops(B, D) and PPprops(C, D).

Then there is q ∈ ℚ such that the *real value* of (vol(the convex hull of {A, B, C}) / vol(the convex hull of {A, B, D})) = q.

[Lean declaration](../PutnamBench/Decade2010A.lean#L981) · `PutnamBench.putnam_2018_a6`

## `putnam_2019_a1`

*answer to Putnam 2019 A1* equals {n ∈ ℤ : there are A, B, C ∈ ℤ such that A, B, C ≥ 0 and A<sup>3</sup> + B<sup>3</sup> + C<sup>3</sup> − 3 · A · B · C = n}.

[Lean declaration](../PutnamBench/Decade2010A.lean#L996) · `PutnamBench.putnam_2019_a1`

## `putnam_2019_a3`

For every polynomial b over ℂ, write v(b) for the statement that *degree*(b) = 2019 and 1 ≤ Re(the coefficient of degree 0 in b) and Re(the coefficient of degree 2019 in b) ≤ 2019 and (Im(the coefficient of degree i in b) = 0 for every i ∈ {0, …, 2019}) and (Re(the coefficient of degree i in b) < Re(the coefficient of degree (i + 1) in b) for every i ∈ {0, …, 2018}). Let μ be the function from ℂ[X] to ℝ defined by μ(b) = *sum of the elements*(*multiset of values*((ω ↦ ‖ω‖), the *multiset of roots* of b)) / 2019.

Then *answer to Putnam 2019 A3* is the greatest M ∈ ℝ such that for every polynomial b over ℂ, if v(b), then μ(b) ≥ M.

[Lean declaration](../PutnamBench/Decade2010A.lean#L1011) · `PutnamBench.putnam_2019_a3`

## `putnam_2019_a4`

For every function f from ℝ<sup>3</sup> to ℝ, let P(f) be the statement that *integral*(*restriction*(*unnormalized Hausdorff measure*(2), *sphere*(C, 1)), (x ↦ f(x))) = 0 for every C ∈ ℝ<sup>3</sup>.

The following holds if and only if *answer to Putnam 2019 A4* is true:
- Let f be a function from ℝ<sup>3</sup> to ℝ. Suppose that f is *continuous*. Suppose that P(f). Then f = 0.

[Lean declaration](../PutnamBench/Decade2010A.lean#L1028) · `PutnamBench.putnam_2019_a4`

## `putnam_2019_a5`

Let p ∈ ℕ. Let q be a polynomial over ℤ/p. Let a be a sequence of elements of ℤ/p. Let npoly be a sequence of polynomials over ℤ/p.

Suppose that p is *odd*. Suppose that p is *prime*. Suppose that the coefficient of degree k in q = a(k) for every k ∈ ℕ. Suppose that a(0) = 0 and for every k ∈ ℕ with k > (p − 1)₊, a(k) = 0. Suppose that a(k) = ((k : ℕ)<sup>⌊(p − 1)₊ / 2⌋</sup>) mod p for every element k of {1, 2, …, (p − 1)₊}. Suppose that npoly(n) = (X − 1)<sup>n</sup> for every n ∈ ℕ.

Then *answer to Putnam 2019 A5*(p) is the greatest n ∈ ℕ such that npoly(n) ∣ q.

[Lean declaration](../PutnamBench/Decade2010A.lean#L1050) · `PutnamBench.putnam_2019_a5`

## `putnam_2019_a6`

Let g be a function from ℝ to ℝ. Let r ∈ ℝ.

Suppose that g is *continuous on* [0, 1]. Suppose that g is continuously differentiable on the open interval (0, 1) and g′ is differentiable on the open interval (0, 1). Suppose that r > 1. Suppose that g(x) / x<sup>r</sup> → 0 as x → 0 with x > 0.

Then (g′(x) → 0 as x → 0 with x > 0) or (x ↦ the *supremum* of (the set of elements w of *with plus infinity*(ℝ) such that there is x' ∈ (0, x] such that *finite value*(x'<sup>r</sup> · |g<sup>(2)</sup>(x')|) = w)) *tends to* (*filter at infinity*) along *neighborhood filter within*(0, (0, ∞)).

[Lean declaration](../PutnamBench/Decade2010A.lean#L1075) · `PutnamBench.putnam_2019_a6`

## Declarations without a checked reading

- `PutnamBench.putnam_2013_a4`: no checked reading yet (Lean: elaboration error: Application type mismatch: The argument)

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *continuous on* Y” stands for *continuous on*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Taylor coefficient within* | `taylorCoeffWithin` |
| *a prime element* | `Prime` |
| *abelian group* | `CommGroup` |
| *absolute value as a natural number* | `Int.natAbs` |
| *all elements* | `Fintype.elems` |
| *answer to Putnam 2010 A1* | `PutnamBench.putnam_2010_a1_solution` |
| *answer to Putnam 2010 A2* | `PutnamBench.putnam_2010_a2_solution` |
| *answer to Putnam 2011 A1* | `PutnamBench.putnam_2011_a1_solution` |
| *answer to Putnam 2011 A2* | `PutnamBench.putnam_2011_a2_solution` |
| *answer to Putnam 2011 A3* | `PutnamBench.putnam_2011_a3_solution` |
| *answer to Putnam 2011 A4* | `PutnamBench.putnam_2011_a4_solution` |
| *answer to Putnam 2012 A3* | `PutnamBench.putnam_2012_a3_solution` |
| *answer to Putnam 2012 A5* | `PutnamBench.putnam_2012_a5_solution` |
| *answer to Putnam 2012 A6* | `PutnamBench.putnam_2012_a6_solution` |
| *answer to Putnam 2014 A2* | `PutnamBench.putnam_2014_a2_solution` |
| *answer to Putnam 2014 A3* | `PutnamBench.putnam_2014_a3_solution` |
| *answer to Putnam 2014 A4* | `PutnamBench.putnam_2014_a4_solution` |
| *answer to Putnam 2014 A6* | `PutnamBench.putnam_2014_a6_solution` |
| *answer to Putnam 2015 A2* | `PutnamBench.putnam_2015_a2_solution` |
| *answer to Putnam 2015 A3* | `PutnamBench.putnam_2015_a3_solution` |
| *answer to Putnam 2015 A4* | `PutnamBench.putnam_2015_a4_solution` |
| *answer to Putnam 2016 A1* | `PutnamBench.putnam_2016_a1_solution` |
| *answer to Putnam 2016 A2* | `PutnamBench.putnam_2016_a2_solution` |
| *answer to Putnam 2016 A3* | `PutnamBench.putnam_2016_a3_solution` |
| *answer to Putnam 2016 A6* | `PutnamBench.putnam_2016_a6_solution` |
| *answer to Putnam 2017 A1* | `PutnamBench.putnam_2017_a1_solution` |
| *answer to Putnam 2018 A1* | `PutnamBench.putnam_2018_a1_solution` |
| *answer to Putnam 2018 A2* | `PutnamBench.putnam_2018_a2_solution` |
| *answer to Putnam 2018 A3* | `PutnamBench.putnam_2018_a3_solution` |
| *answer to Putnam 2019 A1* | `PutnamBench.putnam_2019_a1_solution` |
| *answer to Putnam 2019 A3* | `PutnamBench.putnam_2019_a3_solution` |
| *answer to Putnam 2019 A4* | `PutnamBench.putnam_2019_a4_solution` |
| *answer to Putnam 2019 A5* | `PutnamBench.putnam_2019_a5_solution` |
| *arctan* | `Real.arctan` |
| *cardinality* | `Set.encard` |
| *characteristic polynomial* | `Matrix.charpoly` |
| *coefficientwise image* | `Polynomial.map` |
| *commutative semigroup* | `CommSemigroup` |
| *continuous* | `Continuous` |
| *continuous on* | `ContinuousOn` |
| *coprime* | `IsCoprime` |
| *cos* | `Real.cos` |
| *cross product* | `crossProduct` |
| *degree* | `Polynomial.degree` |
| *determinant* | `Matrix.det` |
| *distance* | `Dist.dist` |
| *dot product* | `dotProduct` |
| *equal to* | `Eq` |
| *even* | `Even` |
| *field* | `Field` |
| *filter at infinity* | `Filter.atTop` |
| *finite value* | `WithTop.some` |
| *formal derivative* | `Polynomial.derivative` |
| *gcd* | `Nat.gcd` |
| *group* | `Group` |
| *holds pairwise* | `Pairwise` |
| *homomorphism from the integers* | `Int.castRingHom` |
| *infimum* | `InfSet.sInf` |
| *integral* | `MeasureTheory.integral` |
| *last entry* | `List.getLast!` |
| *left limit with default* | `Function.leftLim` |
| *length* | `List.length` |
| *list of numbers from the first up to and excluding the second* | `List.Ico` |
| *log* | `Complex.log` |
| *matrix-vector product* | `Matrix.mulVec` |
| *multiset of roots* | `Polynomial.roots` |
| *multiset of values* | `Multiset.map` |
| *neighborhood filter within* | `nhdsWithin` |
| *number of elements* | `Set.ncard` |
| *numerator* | `Rat.num` |
| *odd* | `Odd` |
| *one-to-one on* | `Set.InjOn` |
| *order* | `orderOf` |
| *polynomial as a rational function* | `RatFunc.coePolynomial` |
| *power set* | `Set.powerset` |
| *prime* | `Nat.Prime` |
| *product of the entries* | `List.prod` |
| *rational function* | `RatFunc` |
| *real value* | `ENNReal.toReal` |
| *restriction* | `MeasureTheory.Measure.restrict` |
| *set of all elements* | `Finset.univ` |
| *sin* | `Real.sin` |
| *sphere* | `Metric.sphere` |
| *strictly decreasing on* | `StrictAntiOn` |
| *strictly increasing* | `StrictMono` |
| *subgroup generated by* | `Subgroup.closure` |
| *sum of the elements* | `Multiset.sum` |
| *supremum* | `SupSet.sSup` |
| *tends to* | `Filter.Tendsto` |
| *true* | `True` |
| *unnormalized Hausdorff measure* | `MeasureTheory.Measure.hausdorffMeasure` |
| *with plus infinity* | `WithTop` |
