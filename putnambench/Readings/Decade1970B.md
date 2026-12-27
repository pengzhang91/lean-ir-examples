# The 1970s, B problems (50 problems)

Declarations: PutnamBench/Decade1970B.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_1970_b1`

(1 / n<sup>4</sup>) · (∏<sub>1 ≤ i ≤ 2 · n</sub> ((n : ℝ)<sup>2</sup> + i<sup>2</sup>)<sup>1 / (n : ℝ)</sup>) → *answer to Putnam 1970 B1* as n → ∞ in ℤ.

[Lean declaration](../PutnamBench/Decade1970B.lean#L18) · `PutnamBench.putnam_1970_b1`

## `putnam_1970_b2`

Let T ∈ ℝ. Let H be a polynomial over ℝ.

Suppose that T > 0. Suppose that *degree*(H) ≤ 3.

Then (H(−T / √3) + H(T / √3)) / 2 = (the average of H(t) over all t ∈ [−T, T]).

[Lean declaration](../PutnamBench/Decade1970B.lean#L31) · `PutnamBench.putnam_1970_b2`

## `putnam_1970_b3`

Let S be a set of pairs in ℝ × ℝ. Let a and b be real numbers.

Suppose that a < b. Suppose that for every s ∈ S, a < s<sub>1</sub> < b. Suppose that S *is closed*.

Then {y ∈ ℝ : there is x ∈ ℝ such that (x, y) ∈ S} *is closed*.

[Lean declaration](../PutnamBench/Decade1970B.lean#L49) · `PutnamBench.putnam_1970_b3`

## `putnam_1970_b4`

Let x be a function from ℝ to ℝ.

Suppose that x is differentiable on [0, 1] and x′ is differentiable on [0, 1]. Suppose that x(1) − x(0) = 1. Suppose that x′(0) = 0 and x′(1) = 0. Suppose that for every t ∈ ℝ with 0 < t < 1, |x′(t)| ≤ 3 / 2.

Then there is t ∈ [0, 1] such that |(x′)′(t)| ≥ 9 / 2.

[Lean declaration](../PutnamBench/Decade1970B.lean#L68) · `PutnamBench.putnam_1970_b4`

## `putnam_1970_b5`

Let u be the function from ℤ to (ℝ → ℝ) defined by u(n, x) = (−n if x ≤ −n, and otherwise (x if −n < x ≤ n, and n otherwise)). Let F be a function from ℝ to ℝ.

F is *continuous* if and only if the following holds:
- Let n ∈ ℕ. Then u(n) ∘ F is *continuous*.

[Lean declaration](../PutnamBench/Decade1970B.lean#L85) · `PutnamBench.putnam_1970_b5`

## `putnam_1970_b6`

Let L be a function from ℤ/4 to ℝ<sup>2</sup>. Let S denote {w ∈ ℝ<sup>2</sup> : there is i ∈ ℤ/4 such that L(i) = w}.

Suppose that S has exactly 4 elements and for every subset s of S, if s has exactly 3 elements, then the points of s are not collinear. Suppose that *distance*(L(0), L(1)) > 0 and *distance*(L(1), L(2)) > 0 and *distance*(L(2), L(3)) > 0 and *distance*(L(3), L(0)) > 0. Suppose that (the segment from L(i) to L(i + 1)) ∩ *interior*(the convex hull of S) = ∅ for every i ∈ ℤ/4. Suppose that there are O ∈ ℝ<sup>2</sup> and r ∈ ℝ such that O is in the convex hull of S and r > 0 and for every i ∈ ℤ/4, there is exactly one I ∈ ℝ<sup>2</sup> such that the points of {I, L(i), L(i + 1)} are collinear and *distance*(O, I) = r. Suppose that the area of the convex hull of S = √(*distance*(L(0), L(1)) · *distance*(L(1), L(2)) · *distance*(L(2), L(3)) · *distance*(L(3), L(0))).

Then S is *cospherical*.

[Lean declaration](../PutnamBench/Decade1970B.lean#L107) · `PutnamBench.putnam_1970_b6`

## `putnam_1971_b1`

Let S be a type. Let ∗ be a binary operation on S.

Suppose that x ∗ x = x for every element x of S. Suppose that for all elements x, y and z of S, (x ∗ y) ∗ z = (y ∗ z) ∗ x.

All of the following hold:
- For all elements x, y and z of S, (x ∗ y) ∗ z = x ∗ (y ∗ z).
- For all elements x and y of S, x ∗ y = y ∗ x.

[Lean declaration](../PutnamBench/Decade1970B.lean#L129) · `PutnamBench.putnam_1971_b1`

## `putnam_1971_b2`

Let S be a set of real numbers equal to (all of ℝ) ∖ {0, 1}. For every function F from ℝ to ℝ, write P(F) for the statement that F(x) + F((x − 1) / x) = 1 + x for every x ∈ S.

All of the following hold:
- P(F) for every F ∈ *answer to Putnam 1971 B2*.
- Let f be a function from ℝ to ℝ. Suppose that P(f). Then there is a function F from ℝ to ℝ with the following properties:
  - F ∈ *answer to Putnam 1971 B2*.
  - f(x) = F(x) for every x ∈ S.

[Lean declaration](../PutnamBench/Decade1970B.lean#L146) · `PutnamBench.putnam_1971_b2`

## `putnam_1971_b3`

Let T ∈ ℝ with T > 0.

Then vol({t ∈ ℝ : t ≥ T and *floor*(t) = 2 · *floor*(t − T)}) = 1.

[Lean declaration](../PutnamBench/Decade1970B.lean#L161) · `PutnamBench.putnam_1971_b3`

## `putnam_1971_b6`

Let δ be the function from ℤ to ℤ defined by δ(n) = the *supremum* of {t ∈ ℤ : t is *odd* and t ∣ n}. Let x ∈ ℤ with x > 0.

Then |(∑<sub>1 ≤ i ≤ x</sub> (δ(i) : ℚ) / i) − 2 · x / 3| < 1.

[Lean declaration](../PutnamBench/Decade1970B.lean#L174) · `PutnamBench.putnam_1971_b6`

## `putnam_1972_b1`

Let S be the function from ℝ to ℝ defined by S(x) = ∑<sub>n = 0</sub><sup>∞</sup> x<sup>n</sup> · (x − 1)<sup>2 · n</sup> / n!. Let p be a sequence of real numbers.

Suppose that there is a ∈ ℝ such that a > 0 and (∑<sub>n = 0</sub><sup>∞</sup> p(n) · x<sup>n</sup> = S(x) for every x ∈ *open ball*(0, a)).

Then there is no n ∈ ℕ such that p(n) = 0 and p(n + 1) = 0 and p(n + 2) = 0.

[Lean declaration](../PutnamBench/Decade1970B.lean#L189) · `PutnamBench.putnam_1972_b1`

## `putnam_1972_b2`

Let s and v be real numbers.

Suppose that s > 0. Suppose that v > 0.

For every t ∈ ℝ and every function x from ℝ to ℝ, let valid(t, x) be the statement that x is differentiable on [0, t] and x′ is differentiable on [0, t] and (x′)′ is *nonstrictly decreasing on* [0, t] and x′(0) = 0 and x′(t) = v and x(t) − x(0) = s.

Then *answer to Putnam 1972 B2*(s, v) is the greatest t ∈ ℝ for which there is a function x from ℝ to ℝ such that valid(t, x).

[Lean declaration](../PutnamBench/Decade1970B.lean#L211) · `PutnamBench.putnam_1972_b2`

## `putnam_1972_b3`

Let G be a type that is a *group*. Let A and B be elements of G.

Suppose that A · B · A = B · A<sup>2</sup> · B and A<sup>3</sup> = 1 and there is n ∈ ℤ such that n > 0 and B<sup>2 · n − 1</sup> = 1.

Then B = 1.

[Lean declaration](../PutnamBench/Decade1970B.lean#L231) · `PutnamBench.putnam_1972_b3`

## `putnam_1972_b4`

Let n ∈ ℕ with n > 1. Let vars be the function from ℤ, ℤ and ℤ to ({0, 1, 2} → ℤ) defined by vars(a, b, c, i) = (a if i = 0, and otherwise (b if i = 1, and c otherwise)).

There is a polynomial P in 3 variables over ℤ, depending only on n and vars, with the following property.

Let x ∈ ℤ.

Then x = P(vars(x<sup>n</sup>, x<sup>n + 1</sup>, x + x<sup>n + 2</sup>)).

[Lean declaration](../PutnamBench/Decade1970B.lean#L247) · `PutnamBench.putnam_1972_b4`

## `putnam_1972_b5`

Let A, B, C and D be vectors in ℝ<sup>3</sup>.

Suppose that {A, B, C, D} is not *coplanar* over ℝ. Suppose that *angle*(A, B, C) = *angle*(C, D, A) and *angle*(B, C, D) = *angle*(D, A, B).

Then *distance*(A, B) = *distance*(C, D) and *distance*(B, C) = *distance*(D, A).

[Lean declaration](../PutnamBench/Decade1970B.lean#L263) · `PutnamBench.putnam_1972_b5`

## `putnam_1972_b6`

Let k ∈ ℕ with k ≥ 1. Let n be a function from {0, …, k − 1} to ℤ.

Suppose that n(i) > 0 for every i ∈ {0, …, k − 1}. Suppose that for all i, j ∈ {0, …, k − 1}, if i < j, then n(i) < n(j).

Let zpoly be the function from ℂ to ℂ defined by zpoly(z) = 1 + (∑<sub>0 ≤ i < k</sub> z<sup>n(i)</sup>). Let z ∈ *open ball*(0, (√5 − 1) / 2).

Then zpoly(z) ≠ 0.

[Lean declaration](../PutnamBench/Decade1970B.lean#L282) · `PutnamBench.putnam_1972_b6`

## `putnam_1973_b1`

Let n ∈ ℕ. Let a be a function from {1, …, 2 · n + 1} to ℤ.

Suppose that for every finite set S of elements of {1, …, 2 · n + 1}, if #S = 2 · n, then there is a finite set T of elements of {1, …, 2 · n + 1} such that T ⊆ S and #T = n and (the sum of a(i) over all i ∈ T) = (the sum of a(i) over all i ∈ S ∖ T).

Let i and j be elements of {1, …, 2 · n + 1}.

Then a(i) = a(j).

[Lean declaration](../PutnamBench/Decade1970B.lean#L301) · `PutnamBench.putnam_1973_b1`

## `putnam_1973_b2`

Let z ∈ ℂ.

Suppose that there are q1, q2 ∈ ℚ such that Re(z) = q1 and Im(z) = q2. Suppose that ‖z‖ = 1.

Let n ∈ ℤ.

Then there is q ∈ ℚ such that ‖z<sup>2 · n</sup> − 1‖ = q.

[Lean declaration](../PutnamBench/Decade1970B.lean#L316) · `PutnamBench.putnam_1973_b2`

## `putnam_1973_b3`

Let p ∈ ℕ with p > 1.

Suppose that for every x ∈ ℕ with 0 ≤ x < p, (x<sup>2</sup> − x)₊ + p is *prime*.

Then there is exactly one tuple (a, b, c) in ℤ × ℤ × ℤ such that b<sup>2</sup> − 4 · a · c = 1 − 4 · p and 0 < a ≤ c and −a ≤ b < a.

[Lean declaration](../PutnamBench/Decade1970B.lean#L331) · `PutnamBench.putnam_1973_b3`

## `putnam_1973_b4`

Let f be a function from ℝ to ℝ. For every function g from ℝ to ℝ, write hprop(g) for the statement that g is continuously differentiable and (for every x ∈ ℝ, 0 < g′(x) ≤ 1) and g(0) = 0.

Suppose that hprop(f).

Then (∫<sub>x ∈ [0, 1]</sub> f(x) dx)<sup>2</sup> ≥ ∫<sub>x ∈ [0, 1]</sub> f(x)<sup>3</sup> dx, hprop(*answer to Putnam 1973 B4*) and (∫<sub>x ∈ [0, 1]</sub> *answer to Putnam 1973 B4*(x) dx)<sup>2</sup> = ∫<sub>x ∈ [0, 1]</sub> *answer to Putnam 1973 B4*(x)<sup>3</sup> dx.

[Lean declaration](../PutnamBench/Decade1970B.lean#L348) · `PutnamBench.putnam_1973_b4`

## `putnam_1974_b1`

Let d be a function from ({0, …, 4} → ℝ<sup>2</sup>) to ℝ.

Suppose that d(p) = (the sum of ((*distance*(p(i), p(j)) if i < j, and 0 otherwise), where s = (i, j)) over all pairs s in {0, …, 4} × {0, …, 4}) for every function p from {0, …, 4} to ℝ<sup>2</sup>.

Let p be a function from {0, …, 4} to ℝ<sup>2</sup>.

Suppose that ‖p(i)‖ = 1 for every i ∈ {0, …, 4}.

Then d(p) = the *supremum* of {r ∈ ℝ : there is a function q from {0, …, 4} to ℝ<sup>2</sup> with (‖q(i)‖ = 1 for every i ∈ {0, …, 4}) such that d(q) = r} if and only if p is *an answer to Putnam 1974 B1*.

[Lean declaration](../PutnamBench/Decade1970B.lean#L366) · `PutnamBench.putnam_1974_b1`

## `putnam_1974_b2`

Let y be a function from ℝ to ℝ.

Suppose that y is continuously differentiable. Suppose that y′(x)<sup>2</sup> + y(x)<sup>3</sup> → 0 as x → ∞.

Then y(x) → 0 as x → ∞ and y′(x) → 0 as x → ∞.

[Lean declaration](../PutnamBench/Decade1970B.lean#L382) · `PutnamBench.putnam_1974_b2`

## `putnam_1974_b3`

Let α ∈ ℝ.

Suppose that *cos*(π · α) = 1 / 3.

Then α is *irrational*.

[Lean declaration](../PutnamBench/Decade1970B.lean#L396) · `PutnamBench.putnam_1974_b3`

## `putnam_1974_b4`

Let f be a function from ℝ × ℝ to ℝ.

Suppose that (x ↦ f((x, y))) is *continuous* for every y ∈ ℝ. Suppose that (y ↦ f((x, y))) is *continuous* for every x ∈ ℝ.

Then there is a sequence g of functions from ℝ × ℝ to ℝ with the following properties:
- g(n) is *continuous* for every n ∈ ℕ.
- For all x, y ∈ ℝ, g(n, (x, y)) → f((x, y)) as n → ∞.

[Lean declaration](../PutnamBench/Decade1970B.lean#L410) · `PutnamBench.putnam_1974_b4`

## `putnam_1974_b5`

Let n ∈ ℕ with n ≥ 0.

Then ∑<sub>0 ≤ i ≤ n</sub> (n : ℝ)<sup>i</sup> / i! > exp(n) / 2.

[Lean declaration](../PutnamBench/Decade1970B.lean#L422) · `PutnamBench.putnam_1974_b5`

## `putnam_1974_b6`

Let n ∈ ℤ be 1000. Let count0, count1 and count2 be natural numbers.

Suppose that count0 = the *number of elements* of (the set of finite sets S of integers such that S ⊆ {1, …, n} and #S ≡ 0 (mod 3)). Suppose that count1 = the *number of elements* of (the set of finite sets S of integers such that S ⊆ {1, …, n} and #S ≡ 1 (mod 3)). Suppose that count2 = the *number of elements* of (the set of finite sets S of integers such that S ⊆ {1, …, n} and #S ≡ 2 (mod 3)).

Then (count0, count1, count2) = *answer to Putnam 1974 B6*.

[Lean declaration](../PutnamBench/Decade1970B.lean#L438) · `PutnamBench.putnam_1974_b6`

## `putnam_1975_b1`

Let H denote the set of pairs (x, y) in ℤ × ℤ such that there are u, v, w ∈ ℤ such that (x, y) = (u · 3 + v · 4 + w · 5, u · 8 + v · (−1) + w · 4).

All of the following hold:
- There is b ∈ ℤ such that H = (the set of pairs (x, y) in ℤ × ℤ such that there are u, v ∈ ℤ such that (x, y) = (u, u · b + v · *answer to Putnam 1975 B1*)).
- *answer to Putnam 1975 B1* > 0.

[Lean declaration](../PutnamBench/Decade1970B.lean#L456) · `PutnamBench.putnam_1975_b1`

## `putnam_1975_b2`

Let slab be the function from ({0, 1, 2} → ℝ), ℝ and ℝ to (sets of functions from {0, 1, 2} to ℝ) defined by slab(normal, offset, thickness) = (the set of functions x from {0, 1, 2} to ℝ such that offset < *dot product*(normal, x) < offset + thickness). Let normals be a sequence of functions from {0, 1, 2} to ℝ. Let offsets and d be sequences of real numbers.

Suppose that ‖normals(i)‖ = 1 for every i ∈ ℕ. Suppose that d(i) > 0 for every i ∈ ℕ. Suppose that there is C ∈ ℝ such that ∑<sub>j = 0</sub><sup>i − 1</sup> d(j) → C as i → ∞.

Then all of ({0, 1, 2} → ℝ) ≠ (the union of slab(normals(i), offsets(i), d(i)) over all i ∈ ℕ).

[Lean declaration](../PutnamBench/Decade1970B.lean#L475) · `PutnamBench.putnam_1975_b2`

## `putnam_1975_b3`

Let k ∈ ℕ with k > 0. Let K = *answer to Putnam 1975 B3*(k).

All of the following hold:
- Let a be a *finite multiset* over ℝ. Suppose that (i > 0 for every i ∈ a) and *number of elements with multiplicity*(a) ≥ k. Then *elementary symmetric function*(a, k) / *elementary symmetric function*(a, 1)<sup>k</sup> ≤ K.
- Let M ∈ ℝ with M < K. There is a *finite multiset* a over ℝ with the following properties:
  - i > 0 for every i ∈ a.
  - *number of elements with multiplicity*(a) ≥ k.
  - *elementary symmetric function*(a, k) / *elementary symmetric function*(a, 1)<sup>k</sup> > M.

[Lean declaration](../PutnamBench/Decade1970B.lean#L496) · `PutnamBench.putnam_1975_b3`

## `putnam_1975_b4`

For every pair (x, y) in ℝ × ℝ, write P((x, y)) for the statement that x<sup>2</sup> + y<sup>2</sup> = 1.

The following holds if and only if *answer to Putnam 1975 B4* is true:
- There is a set B of pairs in ℝ × ℝ with the following properties:
  - B ⊆ *set of elements satisfying*(P).
  - B *is closed*.
  - Let x and y be real numbers. Suppose that P((x, y)). Then either (x, y) ∈ B or (−x, −y) ∈ B, but not both.

[Lean declaration](../PutnamBench/Decade1970B.lean#L511) · `PutnamBench.putnam_1975_b4`

## `putnam_1975_b5`

Let e ∈ ℝ be exp(1). Let f be a sequence of functions from ℝ to ℝ.

Suppose that f(0, x) = e<sup>x</sup> for every x ∈ ℝ. Suppose that for every n ∈ ℕ, f(n + 1, x) = x · f(n)′(x) for every x ∈ ℝ.

Then ∑<sub>n = 0</sub><sup>∞</sup> f(n, 1) / n! = e<sup>e</sup>.

[Lean declaration](../PutnamBench/Decade1970B.lean#L527) · `PutnamBench.putnam_1975_b5`

## `putnam_1975_b6`

Let s be the sequence of real numbers defined by s(n) = ∑<sub>1 ≤ i ≤ n</sub> 1 / i.

All of the following hold:
- Let n ∈ ℕ with n > 1. Then n · (n + 1)<sup>1 / (n : ℝ)</sup> < n + s(n).
- Let n ∈ ℕ with n > 2. Then (n − 1) · n<sup>−1 / ((n : ℝ) − 1)</sup> < n − s(n).

[Lean declaration](../PutnamBench/Decade1970B.lean#L543) · `PutnamBench.putnam_1975_b6`

## `putnam_1976_b2`

Let G be a type that is a *group*. Let A and B be elements of G. Let word be the function from lists of pairs in ℤ × ℤ to G defined by word(w) = the *product of the entries* of (the list of (A<sup>t<sub>1</sub></sup> · B<sup>t<sub>2</sub></sup>) for the entries t of w).

Suppose that for every element g of G, there is a list w of pairs in ℤ × ℤ such that g = word(w). Suppose that A<sup>4</sup> = 1 and A<sup>2</sup> ≠ 1. Suppose that B<sup>7</sup> = 1 and B ≠ 1. Suppose that A · B · A<sup>−(1 : ℤ)</sup> · B = 1.

Let S denote the set of elements g of G such that there is an element C of G such that C<sup>2</sup> = g.

Then the *number of elements* of S = (*answer to Putnam 1976 B2*)<sub>1</sub> and S = (the set of elements g of G such that there is w ∈ (*answer to Putnam 1976 B2*)<sub>2</sub> such that word(w) = g).

[Lean declaration](../PutnamBench/Decade1970B.lean#L577) · `PutnamBench.putnam_1976_b2`

## `putnam_1976_b3`

Let Ω be a type that is a *measurable space*. Let μ be a *measure* on Ω. Assume that μ is *a probability measure*. Let n ∈ ℕ with n ≥ 1. Let a ∈ ℝ with 0 ≤ a < 1 / 4. Let u be a sequence of real numbers.

Suppose that u(0) = 1 and u(1) = 1 − a. Suppose that for every k ≥ 1, u(k + 1) = u(k) − a · u((k − 1)₊). Suppose that u(k) > 0 for every k ∈ ℕ.

Let A be a function from {0, …, n − 1} to subsets of Ω.

Suppose that A(i) is *a measurable set* for every i ∈ {0, …, n − 1}. Suppose that μ(A(i)) ≥ *positive part*(1 − a) for every i ∈ {0, …, n − 1}. Suppose that *sigma-algebra generated by*({A(i)}) and *sigma-algebra generated by*(the image of {j ∈ {0, …, n − 1} : in ℤ, j < i − 1} under A) are *independent* with respect to μ for every i ∈ {0, …, n − 1}.

Then μ(the intersection of A(i) over all i ∈ {0, …, n − 1}) ≥ *positive part*(u(n)).

[Lean declaration](../PutnamBench/Decade1970B.lean#L614) · `PutnamBench.putnam_1976_b3`

## `putnam_1976_b5`

Let n ∈ ℕ.

Then ∑<sub>k = 0</sub><sup>n</sup> ((−1)<sup>k</sup> · (n choose k) : ℤ[X]) · (X − k)<sup>n</sup> = *sequence of polynomials answering Putnam 1976 B5*(n).

[Lean declaration](../PutnamBench/Decade1970B.lean#L642) · `PutnamBench.putnam_1976_b5`

## `putnam_1976_b6`

Let σ be the sequence of integers defined by σ(N) = (the sum of d over all d ∈ *divisors*(N)). Call N ∈ ℕ quasiperfect if σ(N) = 2 · N + 1. Let N ∈ ℕ.

Suppose that N is quasiperfect.

Then there is m ∈ ℤ such that m is *odd* and m<sup>2</sup> = N.

[Lean declaration](../PutnamBench/Decade1970B.lean#L655) · `PutnamBench.putnam_1976_b6`

## `putnam_1977_b1`

∏<sub>2 ≤ n ≤ N</sub> (((n : ℝ)<sup>3</sup> − 1) / (n<sup>3</sup> + 1)) → *answer to Putnam 1977 B1* as N → ∞ in ℤ.

[Lean declaration](../PutnamBench/Decade1970B.lean#L669) · `PutnamBench.putnam_1977_b1`

## `putnam_1977_b3`

Let P and balanced be properties of tuples in ℝ × ℝ × ℝ. Let B be a function from ℝ × ℝ × ℝ to ℝ × ℝ × ℝ.

Suppose that for every tuple (a, b, c) in ℝ × ℝ × ℝ, P((a, b, c)) is the statement that a is *irrational* and b is *irrational* and c is *irrational* and a, b, c > 0 and a + b + c = 1. Suppose that for every tuple (a, b, c) in ℝ × ℝ × ℝ, balanced((a, b, c)) is the statement that a, b, c < 1 / 2. Suppose that B is given by B((a, b, c)) = ((2 · a − 1 if a > 1 / 2, and 2 · a otherwise), (2 · b − 1 if b > 1 / 2, and 2 · b otherwise), (2 · c − 1 if c > 1 / 2, and 2 · c otherwise)) for a tuple (a, b, c) in ℝ × ℝ × ℝ.

The following holds if and only if *answer to Putnam 1977 B3* is true:
- Let t be a tuple in ℝ × ℝ × ℝ. Suppose that P(t). Then there is n ∈ ℕ such that balanced((B applied n times to t)).

[Lean declaration](../PutnamBench/Decade1970B.lean#L684) · `PutnamBench.putnam_1977_b3`

## `putnam_1977_b5`

Let n ∈ ℕ with n > 1. Let a be a function from {0, …, n − 1} to ℝ. Let A ∈ ℝ.

Suppose that A + (∑<sub>0 ≤ i < n</sub> a(i)<sup>2</sup>) < (1 / (n − 1)) · (∑<sub>0 ≤ i < n</sub> a(i))<sup>2</sup>.

Let i and j be elements of {0, …, n − 1}.

Suppose that i < j.

Then A < 2 · a(i) · a(j).

[Lean declaration](../PutnamBench/Decade1970B.lean#L703) · `PutnamBench.putnam_1977_b5`

## `putnam_1977_b6`

Let G be a type that is a *group*. Let H be a *subgroup* of G. Assume that (the type ↥H) is *finite*. Let h ∈ ℕ be *number of elements of type*(the type H). Let a be an element of G.

Suppose that (x · a)<sup>3</sup> = 1 for every member x of H.

Let P denote the set of elements g of G such that there is a list xs of members of H such that the *length* of xs ≥ 1 and g = the *product of the entries* of (the list of (↑k · a) for the entries k of xs).

Then P is *a finite set* and the *number of elements* of P ≤ 3 · h<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade1970B.lean#L727) · `PutnamBench.putnam_1977_b6`

## `putnam_1978_b2`

*infinite sum*((i ∈ ℕ<sup>+</sup> ↦ *infinite sum*((j ∈ ℕ<sup>+</sup> ↦ 1 / ((i : ℚ)<sup>2</sup> · j + 2 · i · j + i · j<sup>2</sup>)), *unconditional summation*(ℕ<sup>+</sup>))), *unconditional summation*(ℕ<sup>+</sup>)) = *answer to Putnam 1978 B2*.

[Lean declaration](../PutnamBench/Decade1970B.lean#L747) · `PutnamBench.putnam_1978_b2`

## `putnam_1978_b4`

Let N ∈ ℝ.

Then there are a, b, c, d ∈ ℤ such that a > N and b > N and c > N and d > N and a<sup>2</sup> + b<sup>2</sup> + c<sup>2</sup> + d<sup>2</sup> = a · b · c + a · b · d + a · c · d + b · c · d.

[Lean declaration](../PutnamBench/Decade1970B.lean#L784) · `PutnamBench.putnam_1978_b4`

## `putnam_1978_b5`

Let S denote the set of polynomials p over ℝ such that *degree*(p) = 4 and (p(x) ∈ [0, 1] for every x ∈ [−1, 1]).

All of the following hold:
- *polynomial answer to Putnam 1978 B5* ∈ S.
- the coefficient of degree 4 in p ≤ the coefficient of degree 4 in *polynomial answer to Putnam 1978 B5* for every p ∈ S.

[Lean declaration](../PutnamBench/Decade1970B.lean#L799) · `PutnamBench.putnam_1978_b5`

## `putnam_1978_b6`

Let a be a sequence of sequences of real numbers.

Suppose that for all i, j ∈ ℕ, a(i, j) ∈ [0, 1].

Let m and n be natural numbers.

Suppose that m, n > 0.

Then (∑<sub>1 ≤ i ≤ n</sub> ∑<sub>1 ≤ j ≤ m · i</sub> a(i, j) / i)<sup>2</sup> ≤ 2 · m · (∑<sub>1 ≤ i ≤ n</sub> ∑<sub>1 ≤ j ≤ m · i</sub> a(i, j)).

[Lean declaration](../PutnamBench/Decade1970B.lean#L814) · `PutnamBench.putnam_1978_b6`

## `putnam_1979_b2`

Let a and b be real numbers.

Suppose that 0 < a < b.

Then (∫<sub>x ∈ [0, 1]</sub> (b · x + a · (1 − x))<sup>t</sup> dx)<sup>1 / t</sup> → *answer to Putnam 1979 B2*((a, b)) as t → 0 with t ≠ 0.

[Lean declaration](../PutnamBench/Decade1970B.lean#L828) · `PutnamBench.putnam_1979_b2`

## `putnam_1979_b3`

Let F be a finite type that is a *field*. Let n ∈ ℕ be the number of elements of F.

Suppose that n is *odd*.

Let b and c be elements of F. Let p be a polynomial over F.

Suppose that p = X<sup>2</sup> + b · X + c and p is *irreducible*.

Then *answer to Putnam 1979 B3*(n) equals the *number of elements* of (the set of elements d of F such that p + d is *irreducible*).

[Lean declaration](../PutnamBench/Decade1970B.lean#L845) · `PutnamBench.putnam_1979_b3`

## `putnam_1979_b5`

Let C be a set of pairs in ℝ × ℝ.

Suppose that C *is closed* and C is a convex set and (0, 0) ∈ C. Suppose that for all a, b ∈ ℤ, if (a ≠ 0 or b ≠ 0), then ((a : ℝ), (b : ℝ)) ∉ C. Suppose that vol(C ∩ (the set of pairs p in ℝ × ℝ such that p<sub>1</sub> ≥ 0 and p<sub>2</sub> ≥ 0)) = vol(C ∩ (the set of pairs p in ℝ × ℝ such that p<sub>1</sub> ≥ 0 and p<sub>2</sub> ≤ 0)) and vol(C ∩ (the set of pairs p in ℝ × ℝ such that p<sub>1</sub> ≥ 0 and p<sub>2</sub> ≤ 0)) = vol(C ∩ (the set of pairs p in ℝ × ℝ such that p<sub>1</sub> ≤ 0 and p<sub>2</sub> ≥ 0)) and vol(C ∩ (the set of pairs p in ℝ × ℝ such that p<sub>1</sub> ≤ 0 and p<sub>2</sub> ≥ 0)) = vol(C ∩ (the set of pairs p in ℝ × ℝ such that p<sub>1</sub> ≤ 0 and p<sub>2</sub> ≤ 0)).

Then vol(C) ≤ 4.

[Lean declaration](../PutnamBench/Decade1970B.lean#L865) · `PutnamBench.putnam_1979_b5`

## `putnam_1979_b6`

Let n ∈ ℕ. Let z be a function from {0, …, n − 1} to ℂ.

Then |Re((∑<sub>0 ≤ i < n</sub> z(i)<sup>2</sup>)<sup>(1 : ℂ) / 2</sup>)| ≤ ∑<sub>0 ≤ i < n</sub> |Re(z(i))|.

[Lean declaration](../PutnamBench/Decade1970B.lean#L880) · `PutnamBench.putnam_1979_b6`

## Declarations without a checked reading

- `PutnamBench.putnam_1976_b1`: no reading yet (ValueError: / on Int is not known to be exact arithmetic, which a reading does not write yet)
- `PutnamBench.putnam_1978_b3`: no reading yet (ValueError: − on PNat is not known to be exact arithmetic, which a reading does not write yet)

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is *coplanar* over X” stands for *coplanar*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *length* of X” stands for *length*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *a finite set* | `Set.Finite` |
| *a measurable set* | `MeasurableSet` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *an answer to Putnam 1974 B1* | `PutnamBench.putnam_1974_b1_solution` |
| *angle* | `EuclideanGeometry.angle` |
| *answer to Putnam 1970 B1* | `PutnamBench.putnam_1970_b1_solution` |
| *answer to Putnam 1971 B2* | `PutnamBench.putnam_1971_b2_solution` |
| *answer to Putnam 1972 B2* | `PutnamBench.putnam_1972_b2_solution` |
| *answer to Putnam 1973 B4* | `PutnamBench.putnam_1973_b4_solution` |
| *answer to Putnam 1974 B6* | `PutnamBench.putnam_1974_b6_solution` |
| *answer to Putnam 1975 B1* | `PutnamBench.putnam_1975_b1_solution` |
| *answer to Putnam 1975 B3* | `PutnamBench.putnam_1975_b3_solution` |
| *answer to Putnam 1975 B4* | `PutnamBench.putnam_1975_b4_solution` |
| *answer to Putnam 1976 B2* | `PutnamBench.putnam_1976_b2_solution` |
| *answer to Putnam 1977 B1* | `PutnamBench.putnam_1977_b1_solution` |
| *answer to Putnam 1977 B3* | `PutnamBench.putnam_1977_b3_solution` |
| *answer to Putnam 1978 B2* | `PutnamBench.putnam_1978_b2_solution` |
| *answer to Putnam 1979 B2* | `PutnamBench.putnam_1979_b2_solution` |
| *answer to Putnam 1979 B3* | `PutnamBench.putnam_1979_b3_solution` |
| *continuous* | `Continuous` |
| *coplanar* | `Coplanar` |
| *cos* | `Real.cos` |
| *cospherical* | `EuclideanGeometry.Cospherical` |
| *degree* | `Polynomial.degree` |
| *distance* | `Dist.dist` |
| *divisors* | `Nat.divisors` |
| *dot product* | `dotProduct` |
| *elementary symmetric function* | `Multiset.esymm` |
| *field* | `Field` |
| *finite* | `Finite` |
| *finite multiset* | `Multiset` |
| *floor* | `Nat.floor` |
| *group* | `Group` |
| *independent* | `ProbabilityTheory.Indep` |
| *infinite sum* | `tsum` |
| *interior* | `interior` |
| *irrational* | `Irrational` |
| *irreducible* | `Irreducible` |
| *is closed* | `IsClosed` |
| *length* | `List.length` |
| *measurable space* | `MeasurableSpace` |
| *measure* | `MeasureTheory.Measure` |
| *nonstrictly decreasing on* | `AntitoneOn` |
| *number of elements* | `Set.ncard` |
| *number of elements of type* | `Nat.card` |
| *number of elements with multiplicity* | `Multiset.card` |
| *odd* | `Odd` |
| *open ball* | `Metric.ball` |
| *polynomial answer to Putnam 1978 B5* | `PutnamBench.putnam_1978_b5_solution` |
| *positive part* | `ENNReal.ofReal` |
| *prime* | `Nat.Prime` |
| *product of the entries* | `List.prod` |
| *sequence of polynomials answering Putnam 1976 B5* | `PutnamBench.putnam_1976_b5_solution` |
| *set of elements satisfying* | `setOf` |
| *sigma-algebra generated by* | `MeasurableSpace.generateFrom` |
| *subgroup* | `Subgroup` |
| *supremum* | `SupSet.sSup` |
| *unconditional summation* | `SummationFilter.unconditional` |
