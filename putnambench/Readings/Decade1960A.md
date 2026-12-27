# The 1960s, A problems (44 problems)

Declarations: PutnamBench/Decade1960A.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_1962_a1`

Let S be a set of pairs in ℝ × ℝ.

Suppose that S has exactly 5 elements. Suppose that for every subset s of S, if s has exactly 3 elements, then the points of s are not collinear.

Then there is a subset T of S with the following properties:
- T has exactly 4 elements.
- There is no t ∈ T such that t is in the convex hull of (T ∖ {t}).

[Lean declaration](../PutnamBench/Decade1960A.lean#L20) · `PutnamBench.putnam_1962_a1`

## `putnam_1962_a2`

For every set s of real numbers and every function f from ℝ to ℝ, let P(s, f) be the statement that 0 ≤ f and ((the average of f(t) over all t ∈ [0, x)) = √(f(0) · f(x)) for every x ∈ s).

All of the following hold:
- Let f be a function from ℝ to ℝ. All of the following hold:
  - Suppose that P((0, ∞), f). Then there is g ∈ *answer to Putnam 1962 A2* such that f and g are *equal on* [0, ∞).
  - Let e ∈ ℝ with e > 0. Suppose that P(the open interval (0, e), f). Then there is g ∈ *answer to Putnam 1962 A2* such that f and g are *equal on* [0, e).
- Let f ∈ *answer to Putnam 1962 A2*. At least one of the following holds:
  - P((0, ∞), f).
  - There is e ∈ ℝ such that e > 0 and P(the open interval (0, e), f).

[Lean declaration](../PutnamBench/Decade1960A.lean#L38) · `PutnamBench.putnam_1962_a2`

## `putnam_1962_a3`

Let A, B, C, A', B', C', P, Q and R be vectors in ℝ<sup>2</sup>. Let k ∈ ℝ with k > 0.

Suppose that the points of {A, B, C} are not collinear. Suppose that A' is in the segment from B to C and *distance*(C, A') / *distance*(A', B) = k. Suppose that B' is in the segment from C to A and *distance*(A, B') / *distance*(B', C) = k. Suppose that C' is in the segment from A to B and *distance*(B, C') / *distance*(C', A) = k. Suppose that P is in the segment from B to B' and P is in the segment from C to C'. Suppose that Q is in the segment from C to C' and Q is in the segment from A to A'. Suppose that R is in the segment from A to A' and R is in the segment from B to B'.

Then (the area of the convex hull of {P, Q, R}) / (the area of the convex hull of {A, B, C}) = (k − 1)<sup>2</sup> / (k<sup>2</sup> + k + 1).

[Lean declaration](../PutnamBench/Decade1960A.lean#L62) · `PutnamBench.putnam_1962_a3`

## `putnam_1962_a4`

Let f be a function from ℝ to ℝ. Let a and b be real numbers.

Suppose that f is differentiable and f′ is differentiable. Suppose that |f(x)| ≤ 1 for every x ∈ [a, b]. Suppose that |f<sup>(2)</sup>(x)| ≤ 1 for every x ∈ [a, b]. Suppose that b − a ≥ 2.

Let x ∈ [a, b].

Then |f<sup>(1)</sup>(x)| ≤ 2.

[Lean declaration](../PutnamBench/Decade1960A.lean#L86) · `PutnamBench.putnam_1962_a4`

## `putnam_1962_a5`

Let n ∈ ℕ with n ≥ 2.

Then *answer to Putnam 1962 A5*(n) = ∑<sub>1 ≤ k ≤ n</sub> (n choose k) · k<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade1960A.lean#L101) · `PutnamBench.putnam_1962_a5`

## `putnam_1962_a6`

Let S be a set of rational numbers.

Suppose that a + b ∈ S for all a, b ∈ S. Suppose that a · b ∈ S for all a, b ∈ S. Suppose that for every r ∈ ℚ, (r ∈ S or −r ∈ S or r = 0) and (it is not the case that (r ∈ S and −r ∈ S)) and (it is not the case that (r ∈ S and r = 0)) and it is not the case that (−r ∈ S and r = 0).

Then S = {r ∈ ℚ : r > 0}.

[Lean declaration](../PutnamBench/Decade1960A.lean#L113) · `PutnamBench.putnam_1962_a6`

## `putnam_1963_a2`

Let f be a sequence of natural numbers.

Suppose that f(n) > 0 for every n ∈ ℕ. Suppose that f is *strictly increasing on* {k ∈ ℕ : k ≥ 1}. Suppose that f(2) = 2. Suppose that for all m, n ∈ ℕ, if m > 0, if n > 0 and if m and n are *relatively prime*, then f(m · n) = f(m) · f(n).

Let n ∈ ℕ with n > 0.

Then f(n) = n.

[Lean declaration](../PutnamBench/Decade1960A.lean#L131) · `PutnamBench.putnam_1963_a2`

## `putnam_1963_a3`

Let P be a sequence of functions from (ℝ → ℝ) and ℝ to ℝ.

Suppose that P(0) = *identity function* and for every i ∈ ℕ, P(i + 1, y) = P(i, (x ↦ x · y′(x) − i · y(x))) for every function y from ℝ to ℝ.

Let n ∈ ℕ with 0 < n. Let f and y be functions from ℝ to ℝ.

Suppose that f is *continuous on* [1, ∞). Suppose that y is *continuously differentiable on* [1, ∞) of order n over ℝ. Suppose that y is *continuously differentiable at* 1 of order n over ℝ.

The following are equivalent:
- All of the following hold:
  - *iterate*(*derivative*, i, y, 1) = 0 for every i < n.
  - P(n, y) and f are *equal on* [1, ∞).
- Let x ∈ ℝ with x ≥ 1. Then y(x) = ∫<sub>1</sub><sup>x</sup> *answer to Putnam 1963 A3*(f, n, x, t) dt.

[Lean declaration](../PutnamBench/Decade1960A.lean#L155) · `PutnamBench.putnam_1963_a3`

## `putnam_1963_a4`

Let T be a function from ℝ<sup>ℕ</sup> to ℝ<sup>ℕ</sup>.

Suppose that for every sequence a of real numbers, T(a, n) = n · ((1 + a(n + 1)) / a(n) − 1) for every n ∈ ℕ.

For every sequence a of real numbers and every C ∈ ℝ, let P(a, C) be the statement that C ≤ *limsup*(T(a), *filter at infinity*) or (the *range* of T(a) is not *bounded above*).

All of the following hold:
- Let a be a sequence of real numbers. Suppose that 0 < a(n) for every n ∈ ℕ. Then P(a, 1).
- Let C ∈ ℝ with C > 1. There is a sequence a of real numbers with the following properties:
  - 0 < a(n) for every n ∈ ℕ.
  - P(a, C) does not hold.

[Lean declaration](../PutnamBench/Decade1960A.lean#L177) · `PutnamBench.putnam_1963_a4`

## `putnam_1963_a6`

Let F1, F2, U, V, A, B, C, D, P and Q be vectors in ℝ<sup>2</sup>. Let r ∈ ℝ. Let E denote {H ∈ ℝ<sup>2</sup> : *distance*(F1, H) + *distance*(F2, H) = r}. Let M ∈ ℝ<sup>2</sup> be the midpoint of U and V.

Suppose that r > *distance*(F1, F2). Suppose that U, V ∈ E and U ≠ V. Suppose that A, B ∈ E and A ≠ B. Suppose that C, D ∈ E and C ≠ D. Suppose that A ≠ C. Suppose that B ≠ D. Suppose that the segment from A to B ≠ the segment from U to V and the segment from C to D ≠ the segment from U to V and the segment from A to B ≠ the segment from C to D. Suppose that M is in the segment from A to B and M is in the segment from C to D. Suppose that the points of {P, A, C} are collinear and the points of {P, U, V} are collinear. Suppose that the points of {Q, B, D} are collinear and the points of {Q, U, V} are collinear.

Then M = the midpoint of P and Q.

[Lean declaration](../PutnamBench/Decade1960A.lean#L206) · `PutnamBench.putnam_1963_a6`

## `putnam_1964_a1`

Let A be a finite set of vectors in ℝ<sup>2</sup>.

Suppose that #A = 6.

Let dists denote {d ∈ ℝ : there are a, b ∈ ℝ<sup>2</sup> such that a, b ∈ A and a ≠ b and d = *distance*(a, b)}.

Then (the *supremum* of dists) / (the *infimum* of dists) ≥ √3.

[Lean declaration](../PutnamBench/Decade1960A.lean#L234) · `PutnamBench.putnam_1964_a1`

## `putnam_1964_a2`

Let α ∈ ℝ.

Then *answer to Putnam 1964 A2*(α) = (the set of functions f from ℝ to ℝ such that (f(x) > 0 for every x ∈ [0, 1]) and f is *continuous on* [0, 1] and ∫<sub>0</sub><sup>1</sup> f(x) dx = 1 and ∫<sub>0</sub><sup>1</sup> x · f(x) dx = α and ∫<sub>0</sub><sup>1</sup> x<sup>2</sup> · f(x) dx = α<sup>2</sup>).

[Lean declaration](../PutnamBench/Decade1960A.lean#L249) · `PutnamBench.putnam_1964_a2`

## `putnam_1964_a3`

Let x be a sequence of real numbers. Let a and b be sequences of real numbers.

Suppose that every value of x lies in the open interval (0, 1) and the open interval (0, 1) ⊆ *closure*(the *range* of x). Suppose that x is injective. Suppose that a is given by a(n) = x(n) − (the *supremum* of ({0} ∪ {p ∈ ℝ : p < x(n) and there is i < n such that p = x(i)})) for n ∈ ℕ. Suppose that b is given by b(n) = (the *infimum* of ({1} ∪ {p ∈ ℝ : p > x(n) and there is i < n such that p = x(i)})) − x(n) for n ∈ ℕ.

Then ∑<sub>n = 0</sub><sup>∞</sup> a(n) · b(n) · (a(n) + b(n)) = 1 / 3.

[Lean declaration](../PutnamBench/Decade1960A.lean#L264) · `PutnamBench.putnam_1964_a3`

## `putnam_1964_a4`

Let u be a sequence of integers.

Suppose that there are B, T ∈ ℤ such that for every n ∈ ℕ, B ≤ u(n) ≤ T. Suppose that for every n ≥ 4, (in ℝ, u(n) = (u((n − 1)₊) + u((n − 2)₊) + u((n − 3)₊) · u((n − 4)₊)) / (u((n − 1)₊) · u((n − 2)₊) + u((n − 3)₊) + u((n − 4)₊))) and u((n − 1)₊) · u((n − 2)₊) + u((n − 3)₊) + u((n − 4)₊) ≠ 0.

Then there are N, c ∈ ℕ with the following properties:
- c > 0.
- Let n ∈ ℕ with n ≥ N. Then u(n + c) = u(n).

[Lean declaration](../PutnamBench/Decade1960A.lean#L281) · `PutnamBench.putnam_1964_a4`

## `putnam_1964_a5`

For every sequence a of real numbers, let pa(a) be the statement that (a(n) > 0 for every n ∈ ℕ) and there is L ∈ ℝ such that ∑<sub>n = 0</sub><sup>N − 1</sup> 1 / a(n) → L as N → ∞.

There is k ∈ ℝ, depending only on pa, with the following property.

Let a be a sequence of real numbers.

Suppose that pa(a).

Then ∑<sub>n = 0</sub><sup>∞</sup> (n + 1) / (∑<sub>i = 0</sub><sup>n</sup> a(i)) ≤ k · (∑<sub>n = 0</sub><sup>∞</sup> 1 / a(n)).

[Lean declaration](../PutnamBench/Decade1960A.lean#L296) · `PutnamBench.putnam_1964_a5`

## `putnam_1964_a6`

Let S be a finite set of real numbers. Let pairs denote the set of pairs (a, b) in ℝ × ℝ such that a, b ∈ S and a < b. Let distance be the function from ℝ × ℝ to ℝ defined by distance(p) = (b − a, where p = (a, b)).

Suppose that for every p ∈ pairs, if (there is m ∈ pairs such that distance(m) > distance(p)), then there is q ∈ pairs such that q ≠ p and distance(p) = distance(q).

Let p and q be members of pairs.

Suppose that q ≠ p.

Then there is r ∈ ℚ such that distance(p) / distance(q) = r.

[Lean declaration](../PutnamBench/Decade1960A.lean#L314) · `PutnamBench.putnam_1964_a6`

## `putnam_1965_a1`

Let A, B, C, P and Q be vectors in ℝ<sup>2</sup>. Let K = *angle*(C, A, B).

Suppose that the points of {A, B, C} are not collinear. Suppose that K < *angle*(B, C, A) < π / 2 and π / 2 < *angle*(A, B, C). Suppose that the points of {P, B, C} are collinear and *angle*(P, A, B) = (π − K) / 2 and *distance*(A, P) = *distance*(A, B). Suppose that the points of {Q, C, A} are collinear and *angle*(Q, B, C) = (π − *angle*(A, B, C)) / 2 and *distance*(B, Q) = *distance*(A, B).

Then K = *answer to Putnam 1965 A1*.

[Lean declaration](../PutnamBench/Decade1960A.lean#L335) · `PutnamBench.putnam_1965_a1`

## `putnam_1965_a2`

Let n ∈ ℕ with n > 0.

Then in ℚ, ∑<sub>0 ≤ r ≤ ⌊(n − 1)₊ / 2⌋</sub> ((n − 2 · r) · (n choose r) / n)<sup>2</sup> = ((2 · n − 2)₊ choose (n − 1)₊) / n.

[Lean declaration](../PutnamBench/Decade1960A.lean#L349) · `PutnamBench.putnam_1965_a2`

## `putnam_1965_a3`

Let a be a sequence of real numbers. Let α ∈ ℂ.

Then (∑<sub>1 ≤ k ≤ n</sub> e<sup>i · a(k)</sup>) / n → α as n → ∞ in ℕ if and only if (∑<sub>1 ≤ k ≤ n<sup>2</sup></sub> e<sup>i · a(k)</sup>) / n<sup>2</sup> → α as n → ∞ in ℕ.

[Lean declaration](../PutnamBench/Decade1960A.lean#L361) · `PutnamBench.putnam_1965_a3`

## `putnam_1965_a4`

Let G and B be types in universes u_1 and u_2, respectively. Assume that G is *explicitly finite* and *nonempty*. Assume that B is *explicitly finite* and *nonempty*. Let dances be a relation between elements of G and elements of B.

Suppose that (there is no element b of B such that dances(g, b) for every element g of G) and for every element g of G, there is an element b of B such that dances(g, b).

Then there are an element g of G, an element h of G, an element b of B and an element c of B such that dances(g, b) and dances(h, c) and dances(h, b) does not hold and (dances(g, c) does not hold).

[Lean declaration](../PutnamBench/Decade1960A.lean#L378) · `PutnamBench.putnam_1965_a4`

## `putnam_1965_a5`

Let n ∈ ℕ with n > 0.

Then #{p ∈ *set of permutations*({1, …, n}) : for every m ∈ {2, …, n}, there is k ∈ *finite right-open interval*(1, m) such that p(m) = p(k) + 1 or p(m) = (p(k) − 1)₊} = *answer to Putnam 1965 A5*(n).

[Lean declaration](../PutnamBench/Decade1960A.lean#L393) · `PutnamBench.putnam_1965_a5`

## `putnam_1965_a6`

Let u, v and m be real numbers.

Suppose that 0 < u. Suppose that 0 < v. Suppose that 1 < m.

The following are equivalent:
- There is x ∈ ℝ with the following properties:
  - x > 0.
  - There is y ∈ ℝ such that y > 0 and u · x + v · y = 1 and x<sup>m</sup> + y<sup>m</sup> = 1 and u = x<sup>m − 1</sup> and v = y<sup>m − 1</sup>.
- There is n ∈ ℝ such that u<sup>n</sup> + v<sup>n</sup> = 1 and (m⁻¹) + (n⁻¹) = 1.

[Lean declaration](../PutnamBench/Decade1960A.lean#L411) · `PutnamBench.putnam_1965_a6`

## `putnam_1966_a1`

Let f be the function from ℤ to ℤ defined by f(n) = ∑<sub>0 ≤ m ≤ n</sub> ((m / 2 rounded down) if m is *even*, and ((m − 1) / 2 rounded down) otherwise). Let x and y be integers.

Suppose that x, y > 0 and x > y.

Then x · y = f(x + y) − f(x − y).

[Lean declaration](../PutnamBench/Decade1960A.lean#L430) · `PutnamBench.putnam_1966_a1`

## `putnam_1966_a2`

Let r ∈ ℝ. Let A, B and C be vectors in ℝ<sup>2</sup>.

Suppose that the points of {A, B, C} are not collinear.

Let a, b, c and p be real numbers.

Suppose that a = *distance*(B, C). Suppose that b = *distance*(C, A). Suppose that c = *distance*(A, B). Suppose that p = (*distance*(B, C) + *distance*(C, A) + *distance*(A, B)) / 2. Suppose that there is I ∈ ℝ<sup>2</sup> such that (there is exactly one P ∈ ℝ<sup>2</sup> such that *distance*(I, P) = r and the points of {P, B, C} are collinear) and (there is exactly one Q ∈ ℝ<sup>2</sup> such that *distance*(I, Q) = r and the points of {Q, C, A} are collinear) and (there is exactly one R ∈ ℝ<sup>2</sup> such that *distance*(I, R) = r and the points of {R, A, B} are collinear) and for every Z ∈ ℝ<sup>2</sup>, if *distance*(I, Z) ≤ r, then Z is in the convex hull of {A, B, C}.

Then 1 / (p − a)<sup>2</sup> + 1 / (p − b)<sup>2</sup> + 1 / (p − c)<sup>2</sup> ≥ 1 / r<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade1960A.lean#L453) · `PutnamBench.putnam_1966_a2`

## `putnam_1966_a3`

Let x be a sequence of real numbers.

Suppose that 0 < x(1) < 1. Suppose that for every n ≥ 1, x(n + 1) = x(n) · (1 − x(n)).

Then n · x(n) → 1 as n → ∞.

[Lean declaration](../PutnamBench/Decade1960A.lean#L478) · `PutnamBench.putnam_1966_a3`

## `putnam_1966_a5`

Let C denote the set of functions f from ℝ to ℝ such that f is *continuous*. Let T be a function from (ℝ → ℝ) to (ℝ → ℝ).

Suppose that T(f) ∈ C for every f ∈ C. Suppose that for all a, b ∈ ℝ, T((the constant function a) · f + (the constant function b) · g) = (the constant function a) · T(f) + (the constant function b) · T(g) for all f, g ∈ C. Suppose that for all r, s ∈ ℝ, if r ≤ s, then for all f, g ∈ C, if (f(x) = g(x) for every x ∈ [r, s]), then T(f, x) = T(g, x) for every x ∈ [r, s].

Then there is a function f from ℝ to ℝ with the following properties:
- f ∈ C.
- T(g) = f · g for every g ∈ C.

[Lean declaration](../PutnamBench/Decade1960A.lean#L496) · `PutnamBench.putnam_1966_a5`

## `putnam_1966_a6`

Let a be a sequence of sequences of real numbers.

Suppose that for every n ≥ 1, a(n, n) = n and for every m ≥ 1, if m < n, then a(n, m) = m · √(1 + a(n, m + 1)).

Then a(n, 1) → 3 as n → ∞.

[Lean declaration](../PutnamBench/Decade1960A.lean#L513) · `PutnamBench.putnam_1966_a6`

## `putnam_1967_a1`

Let n ∈ ℕ with n > 0. Let a be a function from {1, 2, …, n} to ℝ. Let f be the function from ℝ to ℝ defined by f(x) = ∑<sub>i : 1 ≤ i ≤ n</sub> a(i) · *sin*(i · x).

Suppose that |f(x)| ≤ |*sin*(x)| for every x ∈ ℝ.

Then |∑<sub>i : 1 ≤ i ≤ n</sub> i · a(i)| ≤ 1.

[Lean declaration](../PutnamBench/Decade1960A.lean#L529) · `PutnamBench.putnam_1967_a1`

## `putnam_1967_a2`

Let S be a sequence of integers.

Suppose that S(0) = 1. Suppose that for every n ≥ 1, S(n) = the *number of elements* of (the set of matrices A of size n × n over ℕ such that (for all i, j ∈ {0, …, n − 1}, A(i, j) = A(j, i)) and (∑<sub>0 ≤ i < n</sub> A(i, j) = 1 for every j ∈ {0, …, n − 1})).

All of the following hold:
- Let n ∈ ℕ with n ≥ 1. Then S(n + 1) = S(n) + n · S((n − 1)₊).
- ∑<sub>n = 0</sub><sup>∞</sup> S(n) · (x<sup>n</sup> / n!) = exp(x + x<sup>2</sup> / 2) for every x ∈ ℝ.

[Lean declaration](../PutnamBench/Decade1960A.lean#L547) · `PutnamBench.putnam_1967_a2`

## `putnam_1967_a3`

*answer to Putnam 1967 A3* is the least a ∈ ℤ for which there is a polynomial P over ℤ such that *degree*(P) = 2 and (there are members z1 and z2 of the open interval (0, 1) in ℝ such that z1 ≠ z2 and P((z1 : ℝ)) = 0 and P((z2 : ℝ)) = 0) and the coefficient of degree 2 in P = a and a > 0.

[Lean declaration](../PutnamBench/Decade1960A.lean#L566) · `PutnamBench.putnam_1967_a3`

## `putnam_1967_a4`

Let λ ∈ ℝ with λ > 1 / 2.

Then there is no function u from ℝ to ℝ such that u is *integrable on* [0, 1] with respect to *volume* and (u(x) = 1 + λ · ∫<sub>(x, 1)</sub> u(y) · u(y − x) dy for every x ∈ [0, 1]).

[Lean declaration](../PutnamBench/Decade1960A.lean#L582) · `PutnamBench.putnam_1967_a4`

## `putnam_1967_a5`

Let R be a set of vectors in ℝ<sup>2</sup>.

Suppose that R is a convex set and the area of R > π / 4.

Then there is P ∈ ℝ<sup>2</sup> with the following properties:
- P ∈ R.
- There is Q ∈ R such that *distance*(P, Q) = 1.

[Lean declaration](../PutnamBench/Decade1960A.lean#L595) · `PutnamBench.putnam_1967_a5`

## `putnam_1967_a6`

For all functions a and b from {0, …, 3} to ℝ, write abneq0(a, b) for the statement that a(0) · b(1) − a(1) · b(0) ≠ 0. Let numtuples be a function from ({0, …, 3} → ℝ) and ({0, …, 3} → ℝ) to ℕ.

Suppose that for all functions a and b from {0, …, 3} to ℝ, numtuples(a, b) = the *cardinality* of (the set of functions s from {0, …, 3} to ℝ such that there is a function x from {0, …, 3} to ℝ such that (x(i) ≠ 0 for every i ∈ {0, …, 3}) and ∑<sub>0 ≤ i < 4</sub> a(i) · x(i) = 0 and ∑<sub>0 ≤ i < 4</sub> b(i) · x(i) = 0 and (s(i) = *sign*(x(i)) for every i ∈ {0, …, 3})).

All of the following hold:
- There are functions a and b from {0, …, 3} to ℝ such that abneq0(a, b) and numtuples(a, b) = *answer to Putnam 1967 A6*.
- Let a and b be functions from {0, …, 3} to ℝ. Suppose that abneq0(a, b). Then numtuples(a, b) ≤ *answer to Putnam 1967 A6*.

[Lean declaration](../PutnamBench/Decade1960A.lean#L611) · `PutnamBench.putnam_1967_a6`

## `putnam_1968_a1`

22 / 7 − π = ∫<sub>0</sub><sup>1</sup> x<sup>4</sup> · (1 − x)<sup>4</sup> / (1 + x<sup>2</sup>) dx.

[Lean declaration](../PutnamBench/Decade1960A.lean#L623) · `PutnamBench.putnam_1968_a1`

## `putnam_1968_a2`

Let a, b, c, d, e and f be integers. Let ε ∈ ℝ.

Suppose that a · d ≠ b · c. Suppose that ε > 0.

Then there are r, s ∈ ℚ with the following properties:
- 0 < |(r : ℝ) · a + s · b − e| < ε.
- 0 < |(r : ℝ) · c + s · d − f| < ε.

[Lean declaration](../PutnamBench/Decade1960A.lean#L635) · `PutnamBench.putnam_1968_a2`

## `putnam_1968_a3`

Let α be a type that is *finite*.

There are n ∈ ℕ and a function s from {0, …, 2<sup>n</sup> − 1} to subsets of α with the following properties:
- s(0) = ∅.
- For every t ⊆ α, there is exactly one i ∈ {0, …, 2<sup>n</sup> − 1} such that s(i) = t.
- Let i ∈ {0, …, 2<sup>n</sup> − 1}. Suppose that (i : ℕ) + 1 < 2<sup>n</sup>. Then the *number of elements* of *symmetric difference*(s(i), s(i + 1 (mod 2<sup>n</sup>))) = 1.

[Lean declaration](../PutnamBench/Decade1960A.lean#L652) · `PutnamBench.putnam_1968_a3`

## `putnam_1968_a4`

Let n ∈ ℕ. Let S be a function from {0, …, n − 1} to ℝ<sup>3</sup>.

Suppose that *distance*(0, S(i)) = 1 for every i ∈ {0, …, n − 1}.

Then ∑<sub>0 ≤ i < n</sub> ∑<sub>0 ≤ j < n</sub> (*distance*(S(i), S(j))<sup>2</sup> if i < j, and 0 otherwise) ≤ n<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade1960A.lean#L668) · `PutnamBench.putnam_1968_a4`

## `putnam_1968_a5`

Let V denote the set of polynomials P over ℝ such that *degree*(P) = 2 and (|P(x)| ≤ 1 for every x ∈ [0, 1]).

Then *answer to Putnam 1968 A5* equals the *supremum* of {r ∈ ℝ : there is P ∈ V such that |the value of (the derivative of P) at 0| = r}.

[Lean declaration](../PutnamBench/Decade1960A.lean#L683) · `PutnamBench.putnam_1968_a5`

## `putnam_1968_a6`

*answer to Putnam 1968 A6* equals the set of polynomials P over ℂ such that the *natural degree* of P ≥ 1 and (for every k ∈ ℕ with 0 ≤ k ≤ the *natural degree* of P, the coefficient of degree k in P is 1 or the coefficient of degree k in P = −1) and for every z ∈ ℂ, if P(z) = 0, then there is r ∈ ℝ such that r = z.

[Lean declaration](../PutnamBench/Decade1960A.lean#L696) · `PutnamBench.putnam_1968_a6`

## `putnam_1969_a1`

*answer to Putnam 1969 A1* equals the set of sets s of real numbers such that there is a polynomial f in 2 variables over ℝ such that {z ∈ ℝ : there is a function x from {0, 1} to ℝ such that f(x) = z} = s.

[Lean declaration](../PutnamBench/Decade1960A.lean#L707) · `PutnamBench.putnam_1969_a1`

## `putnam_1969_a2`

Let D be a function assigning to each n ∈ ℕ a matrix of size n × n over ℝ.

Suppose that D is given by D(n, i, j) = |(i : ℝ) − j| for n ∈ ℕ and i, j ∈ {0, …, n − 1}.

Let n ∈ ℕ with n ≥ 2.

Then the *determinant* of D(n) = (−1)<sup>(n : ℤ) − 1</sup> · (n − 1) · 2<sup>(n : ℤ) − 2</sup>.

[Lean declaration](../PutnamBench/Decade1960A.lean#L718) · `PutnamBench.putnam_1969_a2`

## `putnam_1969_a4`

∑<sub>1 ≤ i ≤ n</sub> (−1)<sup>i + 1</sup> · (i : ℝ)<sup>−i</sup> → ∫<sub>(0, 1)</sub> x<sup>x</sup> dx as n → ∞ in ℤ.

[Lean declaration](../PutnamBench/Decade1960A.lean#L729) · `PutnamBench.putnam_1969_a4`

## `putnam_1969_a5`

Let x0, y0 and t be real numbers.

Suppose that 0 < t.

x0 = y0 if and only if the following holds:
- There are functions x, y and u from ℝ to ℝ with the following properties:
  - x is differentiable.
  - y is differentiable.
  - u is *continuous*.
  - x′ = ((−2) • y) + u.
  - y′ = ((−2) • x) + u.
  - x(0) = x0.
  - y(0) = y0.
  - x(t) = 0.
  - y(t) = 0.

[Lean declaration](../PutnamBench/Decade1960A.lean#L749) · `PutnamBench.putnam_1969_a5`

## `putnam_1969_a6`

Let x be a sequence of real numbers. Let y be a sequence of real numbers.

Suppose that for every n ≥ 2, y(n) = x((n − 1)₊) + 2 · x(n). Suppose that there is c ∈ ℝ such that y(m) → c as m → ∞.

Then there is C ∈ ℝ such that x(m) → C as m → ∞.

[Lean declaration](../PutnamBench/Decade1960A.lean#L773) · `PutnamBench.putnam_1969_a6`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *continuous on* Y” stands for *continuous on*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *angle* | `EuclideanGeometry.angle` |
| *answer to Putnam 1962 A2* | `PutnamBench.putnam_1962_a2_solution` |
| *answer to Putnam 1962 A5* | `PutnamBench.putnam_1962_a5_solution` |
| *answer to Putnam 1963 A3* | `PutnamBench.putnam_1963_a3_solution` |
| *answer to Putnam 1964 A2* | `PutnamBench.putnam_1964_a2_solution` |
| *answer to Putnam 1965 A1* | `PutnamBench.putnam_1965_a1_solution` |
| *answer to Putnam 1965 A5* | `PutnamBench.putnam_1965_a5_solution` |
| *answer to Putnam 1967 A3* | `PutnamBench.putnam_1967_a3_solution` |
| *answer to Putnam 1967 A6* | `PutnamBench.putnam_1967_a6_solution` |
| *answer to Putnam 1968 A5* | `PutnamBench.putnam_1968_a5_solution` |
| *answer to Putnam 1968 A6* | `PutnamBench.putnam_1968_a6_solution` |
| *answer to Putnam 1969 A1* | `PutnamBench.putnam_1969_a1_solution` |
| *bounded above* | `BddAbove` |
| *cardinality* | `Set.encard` |
| *closure* | `closure` |
| *continuous* | `Continuous` |
| *continuous on* | `ContinuousOn` |
| *continuously differentiable at* | `ContDiffAt` |
| *continuously differentiable on* | `ContDiffOn` |
| *degree* | `Polynomial.degree` |
| *derivative* | `deriv` |
| *determinant* | `Matrix.det` |
| *distance* | `Dist.dist` |
| *equal on* | `Set.EqOn` |
| *even* | `Even` |
| *explicitly finite* | `Fintype` |
| *filter at infinity* | `Filter.atTop` |
| *finite* | `Finite` |
| *finite right-open interval* | `Finset.Ico` |
| *identity function* | `id` |
| *infimum* | `InfSet.sInf` |
| *integrable on* | `MeasureTheory.IntegrableOn` |
| *iterate* | `Nat.iterate` |
| *limsup* | `Filter.limsup` |
| *natural degree* | `Polynomial.natDegree` |
| *nonempty* | `Nonempty` |
| *number of elements* | `Set.ncard` |
| *range* | `Set.range` |
| *relatively prime* | `IsRelPrime` |
| *set of permutations* | `permsOfFinset` |
| *sign* | `Real.sign` |
| *sin* | `Real.sin` |
| *strictly increasing on* | `StrictMonoOn` |
| *supremum* | `SupSet.sSup` |
| *symmetric difference* | `symmDiff` |
| *volume* | `MeasureTheory.MeasureSpace.volume` |
