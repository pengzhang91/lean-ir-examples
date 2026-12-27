# The 2020s, B problems (31 problems)

Declarations: PutnamBench/Decade2020B.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_2020_b1`

Let d be a sequence of natural numbers. Let S ∈ ℤ.

Suppose that d is given by d(n) = ∑<sub>0 ≤ i < the *length* of (the digits of n in base 2 from right to left)</sub> (the digits of n in base 2 from right to left)[i]<sub>0</sub> for n ∈ ℕ. Suppose that S = ∑<sub>k : k ∈ {1, 2, …, 2020}</sub> (−1)<sup>d(k)</sup> · (k : ℤ)<sup>3</sup>.

Then S mod 2020 = *answer to Putnam 2020 B1*.

[Lean declaration](../PutnamBench/Decade2020B.lean#L22) · `PutnamBench.putnam_2020_b1`

## `putnam_2020_b4`

Let V be a sequence of sets of sequences of integers. Let q be a sequence of functions from ℤ<sup>ℕ</sup> to ℝ. Let M be a sequence of real numbers.

Suppose that V is given by V(n) = (the set of sequences s of integers such that s(0) = 0 and (for every j ≥ 2 · n, s(j) = 0) and for every j ∈ ℕ with 1 ≤ j ≤ 2 · n, |s(j) − s((j − 1)₊)| = 1) for n ∈ ℕ. Suppose that q is given by q(n, s) = 1 + (∑<sub>1 ≤ j ≤ (2 · n − 1)₊</sub> 3<sup>s(j)</sup>) for n ∈ ℕ and a sequence s of integers. Suppose that M is given by M(n) = (∑<sub>v ∈ V(n)</sub> 1 / q(n, v)) / (the *number of elements* of V(n)) for n ∈ ℕ.

Then M(2020) = *answer to Putnam 2020 B4*.

[Lean declaration](../PutnamBench/Decade2020B.lean#L42) · `PutnamBench.putnam_2020_b4`

## `putnam_2020_b5`

Let z be a function from {0, …, 3} to ℂ.

Suppose that ‖z(n)‖ = 1 for every n ∈ {0, …, 3}. Suppose that z(n) ≠ 1 for every n ∈ {0, …, 3}.

Then 3 − z(0) − z(1) − z(2) − z(3) + z(0) · z(1) · z(2) · z(3) ≠ 0.

[Lean declaration](../PutnamBench/Decade2020B.lean#L60) · `PutnamBench.putnam_2020_b5`

## `putnam_2020_b6`

Let n ∈ ℕ with n > 0.

Then in ℝ, (the sum of ((−1)<sup>⌊k · (√2 − 1)⌋</sup>) over all k ∈ ℕ with 1 ≤ k ≤ n) ≥ 0.

[Lean declaration](../PutnamBench/Decade2020B.lean#L74) · `PutnamBench.putnam_2020_b6`

## `putnam_2021_b2`

*answer to Putnam 2021 B2* is the greatest S ∈ ℝ for which there is a function a from ℕ<sup>+</sup> to ℝ such that ∑<sub>k ∈ ℕ<sup>+</sup></sub> a(k) = 1 and (0 ≤ a(k) for every k ∈ ℕ<sup>+</sup>) and S = ∑<sub>n ∈ ℕ<sup>+</sup></sub> (n / 2<sup>(n : ℕ)</sup>) · (the product of a(k) over all k ∈ ℕ<sup>+</sup> with 1 ≤ k ≤ n)<sup>1 / (n : ℝ)</sup>.

[Lean declaration](../PutnamBench/Decade2020B.lean#L89) · `PutnamBench.putnam_2021_b2`

## `putnam_2021_b3`

Let ρ be a function from (ℝ<sup>2</sup> → ℝ) and ℝ<sup>2</sup> to ℝ.

Suppose that for every function h from ℝ<sup>2</sup> to ℝ, ρ(h, p) = p(1) · (x' ↦ h(the point (x', p(1))))′(p(0)) − p(0) · (y' ↦ h(the point (p(0), y')))′(p(1)) for every p ∈ ℝ<sup>2</sup>.

The following holds if and only if *answer to Putnam 2021 B3* is true:
- Let h be a function from ℝ<sup>2</sup> to ℝ. Suppose that h is 2 times continuously differentiable. Let d ∈ ℝ with d > 0. Let r ∈ ℝ with r > 0. Suppose that d > r. Then there is c ∈ ℝ<sup>2</sup> such that *distance*(c, 0) = d and ∫<sub>p ∈ *open ball*(c, r)</sub> ρ(h, p) dp = 0.

[Lean declaration](../PutnamBench/Decade2020B.lean#L109) · `PutnamBench.putnam_2021_b3`

## `putnam_2021_b4`

Let F be a sequence of natural numbers.

Suppose that F(n + 2) = F(n + 1) + F(n) for every n ∈ ℕ. Suppose that F(0) = 0 and F(1) = 1.

Let m ∈ ℕ with m > 2.

Then there is p ∈ ℕ such that (∏<sub>k : 1 ≤ k ≤ (F(m) − 1)₊</sub> (k : ℕ)<sup>(k : ℕ)</sup>) mod F(m) = F(p).

[Lean declaration](../PutnamBench/Decade2020B.lean#L128) · `PutnamBench.putnam_2021_b4`

## `putnam_2021_b5`

Let n ∈ ℕ with n ≥ 1. For every matrix A of size n × n over ℤ, let veryodd(A) be the statement that for every m ∈ ℕ with 1 ≤ m ≤ n, for every function reind from {0, …, m − 1} to {0, …, n − 1}, if reind is injective, then the *determinant* of *submatrix*(A, reind, reind) is *odd*. Let A be a matrix of size n × n over ℤ.

Suppose that veryodd(A).

Let k ∈ ℕ with k ≥ 1.

Then veryodd(A<sup>k</sup>).

[Lean declaration](../PutnamBench/Decade2020B.lean#L144) · `PutnamBench.putnam_2021_b5`

## `putnam_2022_b1`

Let P be a polynomial over ℤ. Let b be a sequence of real numbers.

Suppose that the coefficient of degree 0 in P is 0. Suppose that the coefficient of degree 1 in P is *odd*. Suppose that ∑<sub>i = 0</sub><sup>∞</sup> b(i) · x<sup>i</sup> converges absolutely to exp(P(x)) for every x ∈ ℝ.

Let k ∈ ℕ.

Then b(k) ≠ 0.

[Lean declaration](../PutnamBench/Decade2020B.lean#L162) · `PutnamBench.putnam_2022_b1`

## `putnam_2022_b2`

Let n ∈ ℕ. For every finite set S of functions from {0, 1, 2} to ℝ, let P(S) be the statement that S = (the set of functions u from {0, 1, 2} to ℝ such that there are members v and w of S such that u = *cross product*(v, w)).

All of the following hold if and only if n ∈ *answer to Putnam 2022 B2*:
- 0 < n.
- There is a finite set S of functions from {0, 1, 2} to ℝ such that #S = n and P(S).

[Lean declaration](../PutnamBench/Decade2020B.lean#L180) · `PutnamBench.putnam_2022_b2`

## `putnam_2022_b3`

For every property isred of real numbers and every d ∈ ℝ, let recolor(isred, d) be the statement that there are p, q ∈ ℝ such that p, q > 0 and p < q and (the statements isred(p) and isred(q) are equivalent) and q − p = d.

The following holds if and only if *answer to Putnam 2022 B3* is true:
- Let isred be a property of real numbers. There is k ∈ ℕ, depending only on recolor and isred, with the following property. Let p ∈ ℝ with p > 0. Then *iterate*(recolor, k, isred, p).

[Lean declaration](../PutnamBench/Decade2020B.lean#L195) · `PutnamBench.putnam_2022_b3`

## `putnam_2022_b4`

Let n ∈ ℕ with n ≥ 4. Let ap3 be a function from ℝ, ℝ and ℝ to Prop. Let xprog be a property of sequences of real numbers.

Suppose that for all x0, x1, x2 ∈ ℝ, ap3(x0, x1, x2) if and only if (for all o0, o1, o2 ∈ ℝ, if (o0 < o1 < o2 and {o0, o1, o2} = {x0, x1, x2}), then o1 − o0 = o2 − o1). Suppose that for every sequence x of real numbers, xprog(x) if and only if ((for all i, j ∈ {0, …, n − 1}, if (i : ℕ) ≠ j, then x(i) ≠ x(j)) and (ap3(x(i), x((i + 1) mod n), x((i + 2) mod n)) for every i ∈ {0, …, n − 1})).

The following holds if and only if n ∈ *answer to Putnam 2022 B4*:
- There is a sequence x of real numbers such that xprog(x).

[Lean declaration](../PutnamBench/Decade2020B.lean#L214) · `PutnamBench.putnam_2022_b4`

## `putnam_2022_b5`

Let p ∈ ℝ. Let Xset be a function assigning to each n ∈ ℕ a set of functions from {0, …, n − 1} to ℤ. Let Xprob be a function assigning to each n ∈ ℕ a function from ({0, …, n − 1} → ℤ) to ℝ. Let P be a function assigning to each n ∈ ℕ a function from ℤ and ({0, …, n − 1} → ℤ) to ℝ.

Suppose that for every n ∈ ℕ with n > 0, Xset(n) = (the set of functions X from {0, …, n − 1} to ℤ such that for every i ∈ {0, …, n − 1}, X(i) = 1 or X(i) = −1 or X(i) = 0). Suppose that for every n ∈ ℕ with n > 0, Xprob(n, X) = ∏<sub>0 ≤ i < n</sub> (p if X(i) = 1 or X(i) = −1, and 1 − 2 · p otherwise) for every function X from {0, …, n − 1} to ℤ. Suppose that for every n ∈ ℕ with n > 0, for every b ∈ ℤ, P(n, b, a) = ∑<sub>X ∈ (the set of X' ∈ Xset(n) such that ∑<sub>0 ≤ i < n</sub> a(i) · X'(i) = b)</sub> Xprob(n, X) for every function a from {0, …, n − 1} to ℤ.

All of the following hold if and only if p ∈ *answer to Putnam 2022 B5*:
- 0 ≤ p.
- p ≤ 1 / 2.
- Let n ∈ ℕ with n > 0. Let b ∈ ℤ. Let a be a function from {0, …, n − 1} to ℤ. Then P(n, 0, a) ≥ P(n, b, a).

[Lean declaration](../PutnamBench/Decade2020B.lean#L238) · `PutnamBench.putnam_2022_b5`

## `putnam_2022_b6`

Let f be a function from (0, ∞) to (0, ∞).

Suppose that f is *continuous*.

The following holds if and only if f ∈ *answer to Putnam 2022 B6*:
- There is a function fr from ℝ to ℝ with the following properties:
  - fr(x) = f(x) for every element x of (0, ∞).
  - For all elements x and y of (0, ∞), fr(x · fr(y)) + fr(y · fr(x)) = 1 + fr(x + y).

[Lean declaration](../PutnamBench/Decade2020B.lean#L258) · `PutnamBench.putnam_2022_b6`

## `putnam_2023_b1`

Let m and n be natural numbers. Let initcoins be the sequence of sequences of Booleans defined by initcoins(i, j) = (*true* if i ≤ (m − 2)₊ and j ≤ (n − 2)₊, and *false* otherwise). For all sequences coins1 and coins2 of sequences of Booleans, let move(coins1, coins2) be the statement that there are i, j ∈ ℕ such that i < (m − 1)₊ and j < (n − 1)₊ and coins1(i, j) = *true* and ¬coins1(i + 1, j) = *true* and ¬coins1(i, j + 1) = *true* and ¬coins1(i + 1, j + 1) = *true* and ¬coins2(i, j) = *true* and ¬coins2(i + 1, j) = *true* and ¬coins2(i, j + 1) = *true* and coins2(i + 1, j + 1) = *true* and for all i', j' ∈ ℕ, if ((i', j') ≠ (i, j) and (i', j') ≠ (i + 1, j) and (i', j') ≠ (i, j + 1) and (i', j') ≠ (i + 1, j + 1)), then coins1(i', j') = coins2(i', j'). Call a list seq of sequences of sequences of Booleans legal if the *length* of seq ≥ 1 and *entry with default*(seq, 0) = initcoins and (move(*entry with default*(seq, i), *entry with default*(seq, i + 1)) for every i < ((the *length* of seq) − 1)₊).

Suppose that m, n > 1.

Then the *cardinality* of (the set of sequences config of sequences of Booleans such that there is a list seq of sequences of sequences of Booleans such that seq is legal and config = *last entry*(seq)) = *answer to Putnam 2023 B1*(m, n).

[Lean declaration](../PutnamBench/Decade2020B.lean#L285) · `PutnamBench.putnam_2023_b1`

## `putnam_2023_b2`

*answer to Putnam 2023 B2* equals the *infimum* of {x ∈ ℕ : there is n ∈ ℕ such that n > 0 and *sum*(the digits of (2023 · n) in base 2 from right to left) = x}.

[Lean declaration](../PutnamBench/Decade2020B.lean#L309) · `PutnamBench.putnam_2023_b2`

## `putnam_2023_b4`

Let tne be a sequence of functions from ℝ<sup>ℕ</sup> to sets of real numbers.

Suppose that for every n ∈ ℕ, tne(n, ts) = {t ∈ ℝ : t > ts(0) and (t ≠ ts(i + 1) for every i ∈ {0, …, n − 1})} for every sequence ts of real numbers.

Then *answer to Putnam 2023 B4* is the *least* element of {r ∈ ℝ : 0 ≤ r and there are n ∈ ℕ, a sequence ts of real numbers and a function f from ℝ to ℝ such that (ts(k + 1) ≥ ts(k) + 1 for every k ∈ {0, …, n − 1}) and f is *continuous on* [ts(0), ∞) and f is continuously differentiable on tne(n, ts) and *derivative within*(f, tne(n, ts)) is differentiable on tne(n, ts) and f(ts(0)) = 0.5 and (for every k ∈ {0, …, n}, *derivative within*(f, tne(n, ts), x) → 0 as x → ts(k) with x > ts(k)) and (for every k ∈ {0, …, n − 1}, for every t ∈ ℝ with ts(k) < t < ts(k + 1), *iterated derivative within*(2, f, tne(n, ts), t) = k + 1) and (for every t ∈ ℝ with t > ts(n), *iterated derivative within*(2, f, tne(n, ts), t) = n + 1) and f(ts(0) + r) = 2023}.

[Lean declaration](../PutnamBench/Decade2020B.lean#L362) · `PutnamBench.putnam_2023_b4`

## `putnam_2023_b5`

Let n ∈ ℕ.

n ∈ *answer to Putnam 2023 B5* if and only if all of the following hold:
- 0 < n.
- Let m ∈ ℤ. Suppose that m and n are *relatively prime*. Then there is a permutation p of {0, …, n − 1}, depending only on n and m, with the following property. Let k ∈ {0, …, n − 1}. Then p(p(k)) + 1 is *congruent* to m · (k + 1) modulo n.

[Lean declaration](../PutnamBench/Decade2020B.lean#L393) · `PutnamBench.putnam_2023_b5`

## `putnam_2023_b6`

Let n ∈ ℕ. Let S be a matrix of size n × n over ℤ.

Suppose that n > 0. Suppose that for all i, j ∈ {0, …, n − 1}, S(i, j) = ∑<sub>a ∈ ℕ</sub> ∑<sub>b ∈ ℕ</sub> (1 if (in ℤ, a · (i + 1) + b · (j + 1) = n), and 0 otherwise).

Then *answer to Putnam 2023 B6*(n) equals the *determinant* of S.

[Lean declaration](../PutnamBench/Decade2020B.lean#L411) · `PutnamBench.putnam_2023_b6`

## `putnam_2024_b1`

Let grid be a function assigning to each n ∈ ℕ a sequence of functions from {0, …, n − 1} and {0, …, n − 1} to ℤ.

Suppose that for all n, k ∈ ℕ, for all i, j ∈ {0, …, n − 1}, grid(n, k, i, j) = *successor*(i) + *successor*(j) − k.

For all n, k ∈ ℕ, let valid(n, k) be the statement that n, k > 0 and there is a function f from {0, …, n − 1} to {0, …, n − 1} such that f is injective and the *range* of (i ↦ grid(n, k, i, f(i))) = {1, 2, …, (n : ℤ)}.

Then *answer to Putnam 2024 B1* equals the set of pairs (n, k) in ℕ × ℕ such that valid(n, k).

[Lean declaration](../PutnamBench/Decade2020B.lean#L430) · `PutnamBench.putnam_2024_b1`

## `putnam_2024_b3`

Let r be a function from ℕ<sup>+</sup> to ℝ.

Suppose that r is *strictly increasing* and (for every x ∈ ℝ with 0 < x < r(1), *tan*(x) ≠ x) and for every n ∈ ℕ<sup>+</sup>, 0 < r(n) and *tan*(r(n)) = r(n) and for every x ∈ ℝ with r(n) < x < r(n + 1), *tan*(x) ≠ x.

Let n ∈ ℕ<sup>+</sup>.

Then 0 < r(n + 1) − r(n) − π < 1 / ((n<sup>2</sup> + n) · π).

[Lean declaration](../PutnamBench/Decade2020B.lean#L451) · `PutnamBench.putnam_2024_b3`

## `putnam_2024_b4`

Let Ω be a type that is a *measure space*. Let K = *volume*(Ω). Assume that K is *a probability measure*. Let m and a be sequences of sequences of functions from Ω to ℤ.

Suppose that for every n ∈ ℕ with n > 0, a(n, 0) = 1. Suppose that for all n, k ∈ ℕ, if 0 < n, then m(n, k) is *uniformly distributed* on {1, 2, …, n} under K relative to *uniform measure on*({1, 2, …, n}). Suppose that for all n, k ∈ ℕ, for every element ω of Ω, if 0 < n, then a(n, k + 1, ω) = (a(n, k, ω) + 1 if m(n, k, ω) > a(n, k, ω), and otherwise (a(n, k, ω) if m(n, k, ω) = a(n, k, ω), and a(n, k, ω) − 1 otherwise)). Suppose that *function on pairs*(m) is *mutually independent* under K.

Then *integral*(K, (ω ∈ Ω ↦ (a(n, n, ω) : ℝ))) / n → *answer to Putnam 2024 B4* as n → ∞.

[Lean declaration](../PutnamBench/Decade2020B.lean#L486) · `PutnamBench.putnam_2024_b4`

## `putnam_2024_b6`

Let F be a function from ℝ and ℝ to ℝ. Let c ∈ ℝ.

Suppose that for all a, x ∈ ℝ, if x ∈ [0, 1), then ∑<sub>n = 0</sub><sup>∞</sup> (n + 1)<sup>a</sup> · exp(2 · (n + 1)) · x<sup>(n + 1)<sup>2</sup></sup> converges absolutely to F(a, x).

All of the following hold if and only if c = *answer to Putnam 2024 B6*:
- Let a ∈ ℝ with a < c. Then F(a, x) · exp(−1 / (1 − x)) → 0 as x → 1 with x < 1.
- Let a ∈ ℝ with a > c. Then (x ↦ F(a, x) · exp(−1 / (1 − x))) *tends to* (*filter at infinity*) along *neighborhood filter within*(1, *open ray below*(1)).

[Lean declaration](../PutnamBench/Decade2020B.lean#L546) · `PutnamBench.putnam_2024_b6`

## `putnam_2025_b1`

Let color be a function from ℝ<sup>2</sup> to Bool.

Suppose that for every element s of *simplex*(ℝ, *Euclidean space*(ℝ, the type {0, 1}), 2), if (for all elements i and j of {0, 1, 2}, color(*vertex*(s, i)) = color(*vertex*(s, j))), then color(*circumcenter*(s)) = color(*vertex*(s, 0)).

Then there is a Boolean c, depending only on color, with the following property.

Let P ∈ ℝ<sup>2</sup>.

Then color(P) = c.

[Lean declaration](../PutnamBench/Decade2020B.lean#L564) · `PutnamBench.putnam_2025_b1`

## `putnam_2025_b2`

Let f be a function from ℝ to ℝ.

Suppose that f is *continuous on* [0, 1]. Suppose that f is *strictly increasing on* [0, 1]. Suppose that 0 ≤ f(x) for every x ∈ [0, 1].

Then ∫<sub>0</sub><sup>1</sup> x · f(x) dx / ∫<sub>0</sub><sup>1</sup> f(x) dx < ∫<sub>0</sub><sup>1</sup> x · f(x)<sup>2</sup> dx / ∫<sub>0</sub><sup>1</sup> f(x)<sup>2</sup> dx.

[Lean declaration](../PutnamBench/Decade2020B.lean#L582) · `PutnamBench.putnam_2025_b2`

## `putnam_2025_b3`

*answer to Putnam 2025 B3* is true if and only if the following holds:
- Let S ⊆ ℕ. Suppose that S is *a nonempty set*. Suppose that 0 < n for every n ∈ S. Suppose that for every n ∈ S, for every d ∈ ℕ with 0 < d, if d ∣ (2025<sup>n</sup> − 15<sup>n</sup>)₊, then d ∈ S. Then S = {n ∈ ℕ : 0 < n}.

[Lean declaration](../PutnamBench/Decade2020B.lean#L602) · `PutnamBench.putnam_2025_b3`

## `putnam_2025_b4`

Let m ∈ ℕ. Let A be a matrix of size (m + 2) × (m + 2) over ℕ.

Suppose that for all i, j ∈ {0, …, (m + 1)}, if i + j ≤ m, then A(i, j) = 0. Suppose that for every i ∈ {0, …, m}, for every j ∈ {0, …, (m + 1)}, A(*successor*(i), j) = A(*inclusion*(i), j) or A(*successor*(i), j) = A(*inclusion*(i), j) + 1. Suppose that for every i ∈ {0, …, (m + 1)}, for every j ∈ {0, …, m}, A(i, *successor*(j)) = A(i, *inclusion*(j)) or A(i, *successor*(j)) = A(i, *inclusion*(j)) + 1.

Let S ∈ ℕ be ∑<sub>0 ≤ i < m + 2</sub> ∑<sub>0 ≤ j < m + 2</sub> A(i, j). Let N ∈ ℕ be the number of pairs p in {0, …, (m + 1)} × {0, …, (m + 1)} such that A(p<sub>1</sub>, p<sub>2</sub>) ≠ 0.

Then 3 · S ≤ (m + 4) · N.

[Lean declaration](../PutnamBench/Decade2020B.lean#L629) · `PutnamBench.putnam_2025_b4`

## `putnam_2025_b5`

Let p ∈ ℕ.

Suppose that p is *prime*. Suppose that 3 < p.

Then in ℚ, p / 4 − 1 < #{k ∈ {1, …, (p − 2)₊} : *inverse modulo*(p, k + 1) < *inverse modulo*(p, k)}.

[Lean declaration](../PutnamBench/Decade2020B.lean#L657) · `PutnamBench.putnam_2025_b5`

## `putnam_2025_b6`

*answer to Putnam 2025 B6* is the greatest r ∈ ℝ for which there is a sequence g of natural numbers such that (for every n ∈ ℕ with 0 < n, 0 < g(n)) and for every n ∈ ℕ with 0 < n, in ℝ, g(g(n))<sup>r</sup> ≤ g(n + 1) − g(n).

[Lean declaration](../PutnamBench/Decade2020B.lean#L673) · `PutnamBench.putnam_2025_b6`

## Declarations without a checked reading

- `PutnamBench.putnam_2023_b3`: no checked reading yet (Lean: elaboration error: Application type mismatch: The argument)
- `PutnamBench.putnam_2024_b5`: no checked reading yet (Lean: elaboration error: Application type mismatch: The argument)

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *continuous on* Y” stands for *continuous on*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Euclidean space* | `EuclideanSpace` |
| *a nonempty set* | `Set.Nonempty` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *answer to Putnam 2020 B1* | `PutnamBench.putnam_2020_b1_solution` |
| *answer to Putnam 2020 B4* | `PutnamBench.putnam_2020_b4_solution` |
| *answer to Putnam 2021 B2* | `PutnamBench.putnam_2021_b2_solution` |
| *answer to Putnam 2021 B3* | `PutnamBench.putnam_2021_b3_solution` |
| *answer to Putnam 2022 B2* | `PutnamBench.putnam_2022_b2_solution` |
| *answer to Putnam 2022 B3* | `PutnamBench.putnam_2022_b3_solution` |
| *answer to Putnam 2022 B4* | `PutnamBench.putnam_2022_b4_solution` |
| *answer to Putnam 2022 B5* | `PutnamBench.putnam_2022_b5_solution` |
| *answer to Putnam 2022 B6* | `PutnamBench.putnam_2022_b6_solution` |
| *answer to Putnam 2023 B1* | `PutnamBench.putnam_2023_b1_solution` |
| *answer to Putnam 2023 B2* | `PutnamBench.putnam_2023_b2_solution` |
| *answer to Putnam 2023 B4* | `PutnamBench.putnam_2023_b4_solution` |
| *answer to Putnam 2023 B5* | `PutnamBench.putnam_2023_b5_solution` |
| *answer to Putnam 2023 B6* | `PutnamBench.putnam_2023_b6_solution` |
| *answer to Putnam 2024 B1* | `PutnamBench.putnam_2024_b1_solution` |
| *answer to Putnam 2024 B4* | `PutnamBench.putnam_2024_b4_solution` |
| *answer to Putnam 2024 B6* | `PutnamBench.putnam_2024_b6_solution` |
| *answer to Putnam 2025 B3* | `PutnamBench.putnam_2025_b3_solution` |
| *answer to Putnam 2025 B6* | `PutnamBench.putnam_2025_b6_solution` |
| *cardinality* | `Set.encard` |
| *circumcenter* | `Affine.Simplex.circumcenter` |
| *congruent* | `Int.ModEq` |
| *continuous* | `Continuous` |
| *continuous on* | `ContinuousOn` |
| *cross product* | `crossProduct` |
| *derivative within* | `derivWithin` |
| *determinant* | `Matrix.det` |
| *distance* | `Dist.dist` |
| *entry with default* | `GetElem?.getElem!` |
| *false* | `Bool.false` |
| *filter at infinity* | `Filter.atTop` |
| *function on pairs* | `Function.uncurry` |
| *inclusion* | `Fin.castSucc` |
| *infimum* | `InfSet.sInf` |
| *integral* | `MeasureTheory.integral` |
| *inverse modulo* | `PutnamBench.modInv` |
| *iterate* | `Nat.iterate` |
| *iterated derivative within* | `iteratedDerivWithin` |
| *last entry* | `List.getLast!` |
| *least* | `IsLeast` |
| *length* | `List.length` |
| *measure space* | `MeasureTheory.MeasureSpace` |
| *mutually independent* | `ProbabilityTheory.iIndepFun` |
| *neighborhood filter within* | `nhdsWithin` |
| *number of elements* | `Set.ncard` |
| *odd* | `Odd` |
| *open ball* | `Metric.ball` |
| *open ray below* | `Set.Iio` |
| *prime* | `Nat.Prime` |
| *range* | `Set.range` |
| *relatively prime* | `IsRelPrime` |
| *simplex* | `Affine.Simplex` |
| *strictly increasing* | `StrictMono` |
| *strictly increasing on* | `StrictMonoOn` |
| *submatrix* | `Matrix.submatrix` |
| *successor* | `Fin.succ` |
| *sum* | `List.sum` |
| *tan* | `Real.tan` |
| *tends to* | `Filter.Tendsto` |
| *true* | `Bool.true` |
| *uniform measure on* | `ProbabilityTheory.uniformOn` |
| *uniformly distributed* | `MeasureTheory.pdf.IsUniform` |
| *vertex* | `Affine.Simplex.points` |
| *volume* | `MeasureTheory.MeasureSpace.volume` |
