# The 2000s, A problems (48 problems)

Declarations: PutnamBench/Decade2000A.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_2000_a1`

Let A ∈ ℝ with A > 0.

Then *answer to Putnam 2000 A1*(A) equals {S ∈ ℝ : there is a sequence x of real numbers such that (x(j) > 0 for every j ∈ ℕ) and ∑<sub>j = 0</sub><sup>∞</sup> x(j) = A and ∑<sub>j = 0</sub><sup>∞</sup> x(j)<sup>2</sup> = S}.

[Lean declaration](../PutnamBench/Decade2000A.lean#L25) · `PutnamBench.putnam_2000_a1`

## `putnam_2000_a2`

Let n ∈ ℕ.

Then there are N ∈ ℤ and a function i from {0, …, 5} to ℕ such that N > n and N = i(0)<sup>2</sup> + i(1)<sup>2</sup> and N + 1 = i(2)<sup>2</sup> + i(3)<sup>2</sup> and N + 2 = i(4)<sup>2</sup> + i(5)<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade2000A.lean#L47) · `PutnamBench.putnam_2000_a2`

## `putnam_2000_a4`

There is y ∈ ℝ such that ∫<sub>(0, B)</sub> *sin*(x) · *sin*(x<sup>2</sup>) dx → y as B → ∞.

[Lean declaration](../PutnamBench/Decade2000A.lean#L62) · `PutnamBench.putnam_2000_a4`

## `putnam_2000_a5`

Let r ∈ ℝ. Let z ∈ ℝ<sup>2</sup>. Let p be a function from {0, 1, 2} to ℝ<sup>2</sup>.

Suppose that r > 0. Suppose that for all elements n and m of {0, 1, 2}, if n ≠ m, then p(n) ≠ p(m). Suppose that for every element n of {0, 1, 2}, p(n)(i) = *nearest integer*(p(n)(i)) for every element i of {0, 1}. Suppose that p(n) ∈ *sphere*(z, r) for every element n of {0, 1, 2}.

Then there are elements n and m of {0, 1, 2} such that n ≠ m and *distance*(p(n), p(m)) ≥ r<sup>(1 : ℝ) / 3</sup>.

[Lean declaration](../PutnamBench/Decade2000A.lean#L78) · `PutnamBench.putnam_2000_a5`

## `putnam_2000_a6`

Let f be a polynomial over ℤ. Let a be a sequence of integers.

Suppose that a(0) = 0. Suppose that a(n + 1) = f(a(n)) for every n ∈ ℕ. Suppose that there is m ∈ ℕ such that m > 0 and a(m) = 0.

Then a(1) = 0 or a(2) = 0.

[Lean declaration](../PutnamBench/Decade2000A.lean#L98) · `PutnamBench.putnam_2000_a6`

## `putnam_2001_a1`

Let S be a type. Let ∗ be a binary operation on S.

Suppose that for all elements a and b of S, (a ∗ b) ∗ a = b.

Let a and b be elements of S.

Then a ∗ (b ∗ a) = b.

[Lean declaration](../PutnamBench/Decade2000A.lean#L114) · `PutnamBench.putnam_2001_a1`

## `putnam_2001_a3`

Let P be the function from ℤ to ℤ[X] defined by P(m) = X<sup>4</sup> − (2 · m + 4) · X<sup>2</sup> + (m − 2)<sup>2</sup>.

Then *answer to Putnam 2001 A3* equals {m ∈ ℤ : there are polynomials a and b over ℤ such that P(m) = a · b and (there is n ∈ {k ∈ ℕ : k ≥ 1} such that the coefficient of degree n in a ≠ 0) and there is n ∈ {k ∈ ℕ : k ≥ 1} such that the coefficient of degree n in b ≠ 0}.

[Lean declaration](../PutnamBench/Decade2000A.lean#L130) · `PutnamBench.putnam_2001_a3`

## `putnam_2001_a5`

There is exactly one pair (a, n) in ℤ × ℕ such that a > 0 and n > 0 and a<sup>n + 1</sup> − (a + 1)<sup>n</sup> = 2001.

[Lean declaration](../PutnamBench/Decade2000A.lean#L142) · `PutnamBench.putnam_2001_a5`

## `putnam_2002_a1`

Let k ∈ ℕ. Let P be a sequence of polynomials over ℝ.

Suppose that k > 0. Suppose that for every n ∈ ℕ, (x' ↦ 1 / (x'<sup>k</sup> − 1))<sup>(n)</sup>(x) = (the value of P(n) at x) / (x<sup>k</sup> − 1)<sup>n + 1</sup> for every x ∈ ℝ.

Let n ∈ ℕ.

Then (the value of P(n) at 1) = *answer to Putnam 2002 A1*(k, n).

[Lean declaration](../PutnamBench/Decade2000A.lean#L156) · `PutnamBench.putnam_2002_a1`

## `putnam_2002_a2`

Let unit_sphere be a set of vectors in ℝ<sup>3</sup> equal to *sphere*(0, 1). Let hemi be the function from ℝ<sup>3</sup> to sets of vectors in ℝ<sup>3</sup> defined by hemi(V) = {P ∈ ℝ<sup>3</sup> : *inner product*(ℝ, P, V) ≥ 0}. Let S be a set of vectors in ℝ<sup>3</sup>.

Suppose that S ⊆ unit_sphere and the *cardinality* of S is 5.

Then there is V ∈ ℝ<sup>3</sup> such that V ≠ 0 and the *cardinality* of (S ∩ hemi(V)) ≥ 4.

[Lean declaration](../PutnamBench/Decade2000A.lean#L174) · `PutnamBench.putnam_2002_a2`

## `putnam_2002_a3`

Let n and Tₙ be integers.

Suppose that n ≥ 2. Suppose that Tₙ = the *number of elements* of (the set of sets S of integers such that S ⊆ {1, 2, …, n} and S is nonempty and there is k ∈ ℤ such that (k : ℝ) = (1 / (the *number of elements* of S)) · (∑<sub>s ∈ S</sub> (s : ℤ))).

Then Tₙ − n is *even*.

[Lean declaration](../PutnamBench/Decade2000A.lean#L190) · `PutnamBench.putnam_2002_a3`

## `putnam_2002_a5`

Let a be a sequence of rational numbers.

Suppose that a(0) = 1 and for every n ∈ ℕ, a(2 · n + 1) = a(n) and a(2 · n + 2) = a(n) + a(n + 1).

Let q ∈ ℚ with q > 0.

Then q ∈ {r ∈ ℚ : there is n ∈ {m ∈ ℕ : m ≥ 1} such that a((n − 1)₊) / a(n) = r}.

[Lean declaration](../PutnamBench/Decade2000A.lean#L204) · `PutnamBench.putnam_2002_a5`

## `putnam_2002_a6`

Let f be a sequence of sequences of real numbers.

Suppose that for every b ∈ ℕ, f(b, 1) = 1 and f(b, 2) = 2 and (f(b, n) = n · f(b, the *length* of (the digits of n in base b from right to left)) for every n ∈ {k ∈ ℕ : k ≥ 3}).

Then *answer to Putnam 2002 A6* equals the set of b ∈ {k ∈ ℕ : k ≥ 2} such that there is L ∈ ℝ such that ∑<sub>1 ≤ n ≤ m</sub> 1 / f(b, n) → L as m → ∞.

[Lean declaration](../PutnamBench/Decade2000A.lean#L218) · `PutnamBench.putnam_2002_a6`

## `putnam_2003_a1`

Let n ∈ ℕ with n > 0.

Then the *cardinality* of (the set of sequences a of integers such that there is k ∈ ℕ such that k > 0 and ∑<sub>0 ≤ i < k</sub> a(i) = n and (a(i) > 0 for every i ∈ {0, …, k − 1}) and (a(i) ≤ a(i + 1) for every i ∈ {0, …, (k − 1)₊ − 1}) and a((k − 1)₊) ≤ a(0) + 1 and for every i ≥ k, a(i) = 0) = *answer to Putnam 2003 A1*(n).

[Lean declaration](../PutnamBench/Decade2000A.lean#L236) · `PutnamBench.putnam_2003_a1`

## `putnam_2003_a2`

Let n ∈ ℕ with 0 < n. Let a and b be functions from {0, …, n − 1} to ℝ.

Suppose that for every i ∈ {0, …, n − 1}, a(i) ≥ 0 and b(i) ≥ 0.

Then (∏<sub>0 ≤ i < n</sub> a(i))<sup>1 / (n : ℝ)</sup> + (∏<sub>0 ≤ i < n</sub> b(i))<sup>1 / (n : ℝ)</sup> ≤ (∏<sub>0 ≤ i < n</sub> (a(i) + b(i)))<sup>1 / (n : ℝ)</sup>.

[Lean declaration](../PutnamBench/Decade2000A.lean#L257) · `PutnamBench.putnam_2003_a2`

## `putnam_2003_a3`

Let f be a function from ℝ to ℝ.

Suppose that f(x) = |*sin*(x) + *cos*(x) + *tan*(x) + 1 / *tan*(x) + 1 / *cos*(x) + 1 / *sin*(x)| for every x ∈ ℝ.

Then *answer to Putnam 2003 A3* is the *least* element of the *range* of f.

[Lean declaration](../PutnamBench/Decade2000A.lean#L275) · `PutnamBench.putnam_2003_a3`

## `putnam_2003_a4`

Let a, b, c, A, B and C be real numbers.

Suppose that a ≠ 0 and A ≠ 0. Suppose that |a · x<sup>2</sup> + b · x + c| ≤ |A · x<sup>2</sup> + B · x + C| for every x ∈ ℝ.

Then |b<sup>2</sup> − 4 · a · c| ≤ |B<sup>2</sup> − 4 · A · C|.

[Lean declaration](../PutnamBench/Decade2000A.lean#L289) · `PutnamBench.putnam_2003_a4`

## `putnam_2003_a5`

Let n ∈ ℕ with n > 0. Let dyckpath be a function assigning to each m ∈ ℕ a set of functions from {0, …, 2 · m − 1} to ℤ.

Suppose that dyckpath is given by dyckpath(m) = (the set of functions p from {0, …, 2 · m − 1} to ℤ such that every value of p lies in {−1, 1} and ∑<sub>0 ≤ k < 2 · m</sub> p(k) = 0 and (∑<sub>0 ≤ k < 2 · m</sub> (p(k) if k ≤ j, and 0 otherwise) ≥ 0 for every j ∈ {0, …, 2 · m − 1})) for m ∈ ℕ.

Let noevenreturn be a function assigning to each m ∈ ℕ a set of functions from {0, …, 2 · m − 1} to ℤ.

Suppose that noevenreturn is given by noevenreturn(m) = (the set of functions p from {0, …, 2 · m − 1} to ℤ such that there are no i, j ∈ {0, …, 2 · m − 1} such that i < j and p(i) = 1 and (p(k) = −1 for every k ∈ the interval (i, j]) and (j − i)₊ is *even* and ∑<sub>0 ≤ k < 2 · m</sub> (p(k) if k ≤ j, and 0 otherwise) = 0) for m ∈ ℕ.

Then there is a function f from ({0, …, 2 · n − 1} → ℤ) to ({0, …, 2 · (n − 1)₊ − 1} → ℤ), depending only on n, dyckpath and noevenreturn, with the following property.

Let y ∈ dyckpath((n − 1)₊).

Then there is exactly one function x from {0, …, 2 · n − 1} to ℤ such that x ∈ dyckpath(n) ∩ noevenreturn(n) and f(x) = y.

[Lean declaration](../PutnamBench/Decade2000A.lean#L310) · `PutnamBench.putnam_2003_a5`

## `putnam_2003_a6`

Let r be a function from subsets of ℕ and ℕ to ℕ.

Suppose that for every S ⊆ ℕ, r(S, n) = ∑<sub>s1 ∈ S</sub> ∑<sub>s2 ∈ S</sub> (1 if s1 ≠ s2 and s1 + s2 = n, and 0 otherwise) for every n ∈ ℕ.

The following holds if and only if *answer to Putnam 2003 A6* is true:
- There are A, B ⊆ ℕ with the following properties:
  - A ∪ B = all of ℕ.
  - A ∩ B = ∅.
  - r(A, n) = r(B, n) for every n ∈ ℕ.

[Lean declaration](../PutnamBench/Decade2000A.lean#L331) · `PutnamBench.putnam_2003_a6`

## `putnam_2004_a1`

Let S be a function from {0, 1}<sup>ℕ</sup> and ℕ to ℝ.

Suppose that for every sequence attempts of elements of {0, 1}, for every N ≥ 1, S(attempts, N) = (∑<sub>0 ≤ i < N</sub> (attempts(i) : ℕ)) / N.

The following holds if and only if *answer to Putnam 2004 A1* is true:
- Let attempts be a sequence of elements of {0, 1}. Let a and b be natural numbers. Suppose that 1 ≤ a < b and S(attempts, a) < 0.8 < S(attempts, b). Then there is c ∈ ℕ such that a < c < b and S(attempts, c) = 0.8.

[Lean declaration](../PutnamBench/Decade2000A.lean#L348) · `PutnamBench.putnam_2004_a1`

## `putnam_2004_a3`

Let u be a sequence of real numbers.

Suppose that u(0) = 1 and u(1) = 1 and u(2) = 1. Suppose that the *determinant* of (i ∈ {0, 1} ↦ (j ∈ {0, 1} ↦ u(n + i · 2 + j))) = n! for every n ∈ ℕ.

Let n ∈ ℕ.

Then there is m ∈ ℤ such that u(n) = m.

[Lean declaration](../PutnamBench/Decade2000A.lean#L365) · `PutnamBench.putnam_2004_a3`

## `putnam_2004_a4`

Let n ∈ ℕ with n > 0. Let x be a function from {0, …, n − 1} to ℝ. For every N ∈ ℕ and every sequence a of functions from {0, …, n − 1} to ℝ, let avals(N, a) be the statement that for every i ∈ {0, …, N − 1}, for every j ∈ {0, …, n − 1}, a(i, j) = −1 or a(i, j) = 0 or a(i, j) = 1.

Then there are N ∈ ℕ, a function c from {0, …, N − 1} to ℚ and a sequence a of functions from {0, …, n − 1} to ℝ such that avals(N, a) and ∏<sub>0 ≤ i < n</sub> x(i) = ∑<sub>0 ≤ i < N</sub> c(i) · (∑<sub>0 ≤ j < n</sub> a(i, j) · x(j))<sup>n</sup>.

[Lean declaration](../PutnamBench/Decade2000A.lean#L383) · `PutnamBench.putnam_2004_a4`

## `putnam_2004_a6`

Let f be a function from [0, 1] × [0, 1] to ℝ.

Suppose that f is *continuous*.

Then ∫<sub>[0, 1]</sub> (∫<sub>[0, 1]</sub> f((x, y)) dx)<sup>2</sup> dy + ∫<sub>[0, 1]</sub> (∫<sub>[0, 1]</sub> f((x, y)) dy)<sup>2</sup> dx ≤ (∫<sub>[0, 1]</sub> ∫<sub>[0, 1]</sub> f((x, y)) dx dy)<sup>2</sup> + ∫<sub>[0, 1]</sub> ∫<sub>[0, 1]</sub> f((x, y))<sup>2</sup> dx dy.

[Lean declaration](../PutnamBench/Decade2000A.lean#L427) · `PutnamBench.putnam_2004_a6`

## `putnam_2005_a1`

Let n ∈ ℤ with n > 0.

There are k ∈ ℕ and a function a from {0, …, k − 1} and {0, 1} to ℕ with the following properties:
- n = ∑<sub>0 ≤ i < k</sub> 2<sup>a(i, 0)</sup> · 3<sup>a(i, 1)</sup>.
- Let i and j be elements of {0, …, k − 1}. Suppose that i ≠ j. Then 2<sup>a(i, 0)</sup> · 3<sup>a(i, 1)</sup> ∤ 2<sup>a(j, 0)</sup> · 3<sup>a(j, 1)</sup>.

[Lean declaration](../PutnamBench/Decade2000A.lean#L439) · `PutnamBench.putnam_2005_a1`

## `putnam_2005_a2`

Let n ∈ ℕ with n > 0. Let S be a set of pairs in ℤ × ℤ. Let unit be a relation between pairs in ℤ × ℤ and pairs in ℤ × ℤ. Let rooktour be a property of sequences of pairs in ℤ × ℤ.

Suppose that S = *Cartesian product*({1, 2, …, (n : ℤ)}, the closed interval [1, 3] in ℤ). Suppose that for every pair (c, d) in ℤ × ℤ and every pair (c_1, d_1) in ℤ × ℤ, unit((c, d), (c_1, d_1)) is the statement that (c = c_1 and |d_1 − d| = 1) or (d = d_1 and |c_1 − c| = 1). Suppose that for every sequence p of pairs in ℤ × ℤ, rooktour(p) is the statement that (for every P ∈ S, there is exactly one i ∈ ℕ such that (1 ≤ i ≤ 3 · n) and p(i) = P) and (for every i ∈ ℕ with 1 ≤ i ≤ (3 · n − 1)₊, unit(p(i), p(i + 1))) and p(0) = 0 and for every i ∈ ℕ with i > 3 · n, p(i) = 0.

Then the *cardinality* of (the set of sequences p of pairs in ℤ × ℤ such that rooktour(p) and p(1) = (1, 1) and p(3 · n) = ((n : ℤ), 1)) = *answer to Putnam 2005 A2*(n).

[Lean declaration](../PutnamBench/Decade2000A.lean#L458) · `PutnamBench.putnam_2005_a2`

## `putnam_2005_a3`

Let p be a polynomial over ℂ. Let n ∈ ℕ with 0 < n. Let g be a function from ℂ to ℂ.

Suppose that *degree*(p) = n. Suppose that for every z ∈ ℂ, if p(z) = 0, then ‖z‖ = 1. Suppose that g(z) = p(z) / z<sup>(n : ℂ) / 2</sup> for every z ∈ ℂ.

Let z ∈ ℂ.

Suppose that z ≠ 0 and g is *differentiable at* z over ℂ and *derivative*(g, z) = 0.

Then ‖z‖ = 1.

[Lean declaration](../PutnamBench/Decade2000A.lean#L484) · `PutnamBench.putnam_2005_a3`

## `putnam_2005_a4`

Let n ∈ ℕ. Let H be a matrix of size n × n over ℝ. Let a and b be natural numbers. Let S be a matrix of size a × b over ℝ.

Suppose that n ≥ 1. Suppose that for all i, j ∈ {0, …, n − 1}, H(i, j) = 1 or H(i, j) = −1. Suppose that H *has orthogonal rows*. Suppose that 1 ≤ a ≤ n and 1 ≤ b ≤ n. Suppose that there are a function rri from {0, …, a − 1} to {0, …, n − 1} and a function cri from {0, …, b − 1} to {0, …, n − 1} such that rri is injective and cri is injective and S = *submatrix*(H, rri, cri). Suppose that for every i ∈ {0, …, a − 1}, S(i, j) = 1 for every j ∈ {0, …, b − 1}.

Then a · b ≤ n.

[Lean declaration](../PutnamBench/Decade2000A.lean#L512) · `PutnamBench.putnam_2005_a4`

## `putnam_2005_a5`

∫<sub>0</sub><sup>1</sup> *ln*(x + 1) / (x<sup>2</sup> + 1) dx = *answer to Putnam 2005 A5*.

[Lean declaration](../PutnamBench/Decade2000A.lean#L532) · `PutnamBench.putnam_2005_a5`

## `putnam_2006_a1`

*answer to Putnam 2006 A1* equals the volume of (the set of tuples (x, y, z) in ℝ × ℝ × ℝ such that (x<sup>2</sup> + y<sup>2</sup> + z<sup>2</sup> + 8)<sup>2</sup> ≤ 36 · (x<sup>2</sup> + y<sup>2</sup>)).

[Lean declaration](../PutnamBench/Decade2000A.lean#L541) · `PutnamBench.putnam_2006_a1`

## `putnam_2006_a3`

Let x be a function from ℤ to ℤ.

Suppose that for every k ∈ ℤ with 0 ≤ k ≤ 2006, x(k) = k. Suppose that for every k ∈ ℤ with k ≥ 2006, x(k + 1) = x(k) + x(k − 2005).

Then there is i ∈ ℕ with the following properties:
- i > 0.
- 2006 ∣ x(i + j) for every element j of {0, 1, …, 2004}.

[Lean declaration](../PutnamBench/Decade2000A.lean#L552) · `PutnamBench.putnam_2006_a3`

## `putnam_2006_a4`

Let n ∈ ℕ. Let pnat be a function from permutations of {0, …, n − 1} and ℕ to ℕ. Let pcount be a function from permutations of {0, …, n − 1} to ℕ.

Suppose that n > 1. Suppose that for every permutation p of {0, …, n − 1}, pnat(p, k) = p(k) for every k ∈ {0, …, n − 1}. Suppose that pcount(p) = the *cardinality* of {k ∈ {0, …, n − 1} : ((k : ℕ) = 0 or pnat(p, (k − 1)₊) < pnat(p, k)) and (k = (n − 1)₊ or pnat(p, k) > pnat(p, k + 1))} for every permutation p of {0, …, n − 1}.

Then (the sum of pcount(p) over all permutations p of {0, …, n − 1}) / (the *number of elements* of (the set of permutations p of {0, …, n − 1} such that *true* = *true*)) = *answer to Putnam 2006 A4*(n).

[Lean declaration](../PutnamBench/Decade2000A.lean#L570) · `PutnamBench.putnam_2006_a4`

## `putnam_2006_a5`

Let n ∈ ℕ. Let θ ∈ ℝ. Let a be a function from {1, 2, …, n} to ℝ.

Suppose that n is *odd*. Suppose that θ / π is *irrational*. Suppose that a(k) = *tan*(θ + k · π / n) for every element k of {1, 2, …, n}.

Then (∑<sub>k : 1 ≤ k ≤ n</sub> a(k)) / (∏<sub>k : 1 ≤ k ≤ n</sub> a(k)) = *answer to Putnam 2006 A5*(n).

[Lean declaration](../PutnamBench/Decade2000A.lean#L591) · `PutnamBench.putnam_2006_a5`

## `putnam_2007_a1`

For every function f from ℝ to ℝ, let P(f) be the statement that there are x, y ∈ ℝ such that f(x) = y and f(y) = x and f′(x) · f′(y) = 1. Let α ∈ ℝ.

Then P((t ↦ α · t<sup>2</sup> + α · t + 1 / 24)) if and only if α ∈ *answer to Putnam 2007 A1*.

[Lean declaration](../PutnamBench/Decade2000A.lean#L609) · `PutnamBench.putnam_2007_a1`

## `putnam_2007_a2`

*answer to Putnam 2007 A2* is the least y ∈ [0, ∞] for which there is a set S of functions from {0, 1} to ℝ such that S is a convex set and (there is p ∈ S such that p(0) > 0 and p(1) > 0 and p(0) · p(1) = 1) and (there is p ∈ S such that p(0) < 0 and p(1) < 0 and p(0) · p(1) = 1) and (there is p ∈ S such that p(0) < 0 and p(1) > 0 and p(0) · p(1) = −1) and (there is p ∈ S such that p(0) > 0 and p(1) < 0 and p(0) · p(1) = −1) and vol(S) = y.

[Lean declaration](../PutnamBench/Decade2000A.lean#L629) · `PutnamBench.putnam_2007_a2`

## `putnam_2007_a3`

Let k ∈ ℕ with k > 0. Let perms be a set of functions from {0, …, (3 · k)} to ℤ. Let goodperms denote the set of f ∈ perms such that there is no j ∈ {0, …, (3 · k)} such that 3 ∣ ∑<sub>0 ≤ i < 3 · k + 1</sub> (f(i) if i ≤ j, and 0 otherwise).

Suppose that perms = (the set of functions f from {0, …, (3 · k)} to ℤ such that for every y ∈ ℕ with 1 ≤ y ≤ 3 · k + 1, there is exactly one x ∈ {0, …, (3 · k)} such that f(x) = y).

Then the *number of elements* of goodperms = (the *number of elements* of perms) · *answer to Putnam 2007 A3*(k).

[Lean declaration](../PutnamBench/Decade2000A.lean#L653) · `PutnamBench.putnam_2007_a3`

## `putnam_2007_a4`

Let S be a set of polynomials over ℝ. For every x ∈ ℝ, let repunit(x) be the statement that x > 0 and x = *floor*(x) and (d = 1 for every d ∈ the digits of *floor*(x) in base 10 from right to left).

Suppose that for every polynomial f over ℝ, f ∈ S if and only if (for every n ∈ ℝ, if repunit(n), then repunit(f(n))).

Then S = *answer to Putnam 2007 A4*.

[Lean declaration](../PutnamBench/Decade2000A.lean#L673) · `PutnamBench.putnam_2007_a4`

## `putnam_2007_a5`

Let G be a finite type that is a *group*. Let p and n be natural numbers.

Suppose that p is *prime*. Suppose that n = the *cardinality* of (the set of elements g of G such that the *order* of g = p).

Then n = 0 or p ∣ n + 1.

[Lean declaration](../PutnamBench/Decade2000A.lean#L690) · `PutnamBench.putnam_2007_a5`

## `putnam_2008_a1`

Let f be a function from ℝ and ℝ to ℝ.

Suppose that for all x, y, z ∈ ℝ, f(x, y) + f(y, z) + f(z, x) = 0.

Then there is a function g from ℝ to ℝ, depending only on f, with the following property.

Let x and y be real numbers.

Then f(x, y) = g(x) − g(y).

[Lean declaration](../PutnamBench/Decade2000A.lean#L704) · `PutnamBench.putnam_2008_a1`

## `putnam_2008_a3`

Let n ∈ ℕ with n > 0. Let a be a function from {0, …, n − 1} to ℕ.

Suppose that a(i) > 0 for every i ∈ {0, …, n − 1}.

For every function s from {0, …, n − 1} to ℕ, let cont(s) be the statement that there are j, k ∈ {0, …, n − 1} such that j < k and s(j) ∤ s(k). Let init and trans be properties of sequences of functions from {0, …, n − 1} to ℕ.

Suppose that for every sequence P of functions from {0, …, n − 1} to ℕ, init(P) if and only if P(0) = a. Suppose that for every sequence P of functions from {0, …, n − 1} to ℕ, trans(P) if and only if (for every t ∈ ℕ, if cont(P(t)), then there are j, k ∈ {0, …, n − 1} such that j < k and P(t, j) ∤ P(t, k) and P(t + 1, j) = *gcd*(P(t, j), P(t, k)) and P(t + 1, k) = *lcm*(P(t, j), P(t, k)) and for every i ∈ {0, …, n − 1} with i ≠ j and i ≠ k, P(t + 1, i) = P(t, i)).

Then there is a function f from {0, …, n − 1} to ℕ, depending only on n, a, cont, init and trans, with the following property.

Let P be a sequence of functions from {0, …, n − 1} to ℕ.

Suppose that init(P). Suppose that trans(P).

Then there is t ∈ ℕ such that cont(P(t)) does not hold and P(t) = f.

[Lean declaration](../PutnamBench/Decade2000A.lean#L724) · `PutnamBench.putnam_2008_a3`

## `putnam_2008_a4`

Let f be a function from ℝ to ℝ.

Suppose that f is given by f(x) = (x if x ≤ exp(1), and x · f(*ln*(x)) otherwise) for x ∈ ℝ.

The following holds if and only if *answer to Putnam 2008 A4* is true:
- There is r ∈ ℝ such that ∑<sub>n = 0</sub><sup>N − 1</sup> 1 / f(n + 1) → r as N → ∞.

[Lean declaration](../PutnamBench/Decade2000A.lean#L746) · `PutnamBench.putnam_2008_a4`

## `putnam_2008_a5`

Let n ∈ ℕ with n ≥ 3. Let f and g be polynomials over ℝ.

Suppose that there are O, z ∈ ℂ such that z ≠ 0 and for every k ∈ ℕ with 1 ≤ k ≤ n, f((k : ℝ)) + i · g((k : ℝ)) = O + z · e<sup>i · 2 · π · k / n</sup>.

Then the *natural degree* of f ≥ (n − 1)₊ or the *natural degree* of g ≥ (n − 1)₊.

[Lean declaration](../PutnamBench/Decade2000A.lean#L761) · `PutnamBench.putnam_2008_a5`

## `putnam_2008_a6`

There is c ∈ ℝ with the following properties:
- c > 0.
- Let G be a finite type that is a *group*. Suppose that (the number of elements of G) > 1. Then there is a word s over G with the following properties:
  - the *length* of s ≤ c · *ln*(the number of elements of G).
  - Let g be an element of G. Then there is a word t over G such that t is a *subsequence* of s and the *product of the entries* of t = g.

[Lean declaration](../PutnamBench/Decade2000A.lean#L774) · `PutnamBench.putnam_2008_a6`

## `putnam_2009_a1`

The following holds if and only if *answer to Putnam 2009 A1* is true:
- Let f be a function from ℝ × ℝ to ℝ. Suppose that for all pairs O and v in ℝ × ℝ, if v ≠ (0, 0), then f((O<sub>1</sub>, O<sub>2</sub>)) + f((O<sub>1</sub> + v<sub>1</sub>, O<sub>2</sub> + v<sub>2</sub>)) + f((O<sub>1</sub> + v<sub>1</sub> − v<sub>2</sub>, O<sub>2</sub> + v<sub>2</sub> + v<sub>1</sub>)) + f((O<sub>1</sub> − v<sub>2</sub>, O<sub>2</sub> + v<sub>1</sub>)) = 0. Let P be a pair in ℝ × ℝ. Then f(P) = 0.

[Lean declaration](../PutnamBench/Decade2000A.lean#L784) · `PutnamBench.putnam_2009_a1`

## `putnam_2009_a2`

Let f, g and h be functions from ℝ to ℝ. Let a and b be real numbers.

Suppose that a < 0 and 0 < b. Suppose that f is differentiable on the open interval (a, b) and g is differentiable on the open interval (a, b) and h is differentiable on the open interval (a, b). Suppose that (for every x ∈ ℝ with a < x < b, f′(x) = 2 · f(x)<sup>2</sup> · g(x) · h(x) + 1 / (g(x) · h(x))) and f(0) = 1. Suppose that (for every x ∈ ℝ with a < x < b, g′(x) = f(x) · g(x)<sup>2</sup> · h(x) + 4 / (f(x) · h(x))) and g(0) = 1. Suppose that (for every x ∈ ℝ with a < x < b, h′(x) = 3 · f(x) · g(x) · h(x)<sup>2</sup> + 1 / (f(x) · g(x))) and h(0) = 1.

Then there are c, d ∈ ℝ with the following properties:
- c < 0 and 0 < d.
- Let x ∈ ℝ with c < x < d. Then f(x) = *answer to Putnam 2009 A2*(x).

[Lean declaration](../PutnamBench/Decade2000A.lean#L801) · `PutnamBench.putnam_2009_a2`

## `putnam_2009_a3`

Let cos_matrix be a function assigning to each n ∈ ℕ a matrix of size n × n over ℝ.

Suppose that for every n ∈ ℕ, for all i, j ∈ {0, …, n − 1}, cos_matrix(n, i, j) = *cos*(1 + n · i + j).

Then the *determinant* of cos_matrix(n) → *answer to Putnam 2009 A3* as n → ∞.

[Lean declaration](../PutnamBench/Decade2000A.lean#L820) · `PutnamBench.putnam_2009_a3`

## `putnam_2009_a4`

The following holds if and only if *answer to Putnam 2009 A4* is true:
- Let S be a set of rational numbers with 0 ∈ S. Suppose that for every x ∈ S, x + 1 ∈ S and x − 1 ∈ S. Suppose that for every x ∈ S, if x ∉ {0, 1}, then 1 / (x · (x − 1)) ∈ S. Let r ∈ ℚ. Then r ∈ S.

[Lean declaration](../PutnamBench/Decade2000A.lean#L832) · `PutnamBench.putnam_2009_a4`

## `putnam_2009_a5`

The following holds if and only if *answer to Putnam 2009 A5* is true:
- There are a type G, an *abelian group* structure x on G and a proof t that G is finite such that (the product of (the *order* of g) over all elements g of G) = 2<sup>2009</sup>.

[Lean declaration](../PutnamBench/Decade2000A.lean#L842) · `PutnamBench.putnam_2009_a5`

## Declarations without a checked reading

- `PutnamBench.putnam_2004_a5`: no reading yet (NotInline: No term construction for ['sort', 'Prop'])

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is the *least* element of X” stands for *least*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Cartesian product* | `Set.prod` |
| *abelian group* | `CommGroup` |
| *answer to Putnam 2000 A1* | `PutnamBench.putnam_2000_a1_solution` |
| *answer to Putnam 2001 A3* | `PutnamBench.putnam_2001_a3_solution` |
| *answer to Putnam 2002 A1* | `PutnamBench.putnam_2002_a1_solution` |
| *answer to Putnam 2002 A6* | `PutnamBench.putnam_2002_a6_solution` |
| *answer to Putnam 2003 A1* | `PutnamBench.putnam_2003_a1_solution` |
| *answer to Putnam 2003 A3* | `PutnamBench.putnam_2003_a3_solution` |
| *answer to Putnam 2003 A6* | `PutnamBench.putnam_2003_a6_solution` |
| *answer to Putnam 2004 A1* | `PutnamBench.putnam_2004_a1_solution` |
| *answer to Putnam 2005 A2* | `PutnamBench.putnam_2005_a2_solution` |
| *answer to Putnam 2005 A5* | `PutnamBench.putnam_2005_a5_solution` |
| *answer to Putnam 2006 A1* | `PutnamBench.putnam_2006_a1_solution` |
| *answer to Putnam 2006 A4* | `PutnamBench.putnam_2006_a4_solution` |
| *answer to Putnam 2006 A5* | `PutnamBench.putnam_2006_a5_solution` |
| *answer to Putnam 2007 A1* | `PutnamBench.putnam_2007_a1_solution` |
| *answer to Putnam 2007 A2* | `PutnamBench.putnam_2007_a2_solution` |
| *answer to Putnam 2007 A3* | `PutnamBench.putnam_2007_a3_solution` |
| *answer to Putnam 2007 A4* | `PutnamBench.putnam_2007_a4_solution` |
| *answer to Putnam 2008 A4* | `PutnamBench.putnam_2008_a4_solution` |
| *answer to Putnam 2009 A1* | `PutnamBench.putnam_2009_a1_solution` |
| *answer to Putnam 2009 A2* | `PutnamBench.putnam_2009_a2_solution` |
| *answer to Putnam 2009 A3* | `PutnamBench.putnam_2009_a3_solution` |
| *answer to Putnam 2009 A4* | `PutnamBench.putnam_2009_a4_solution` |
| *answer to Putnam 2009 A5* | `PutnamBench.putnam_2009_a5_solution` |
| *cardinality* | `Set.encard` |
| *continuous* | `Continuous` |
| *cos* | `Real.cos` |
| *degree* | `Polynomial.degree` |
| *derivative* | `deriv` |
| *determinant* | `Matrix.det` |
| *differentiable at* | `DifferentiableAt` |
| *distance* | `Dist.dist` |
| *even* | `Even` |
| *floor* | `Nat.floor` |
| *gcd* | `Nat.gcd` |
| *group* | `Group` |
| *has orthogonal rows* | `Matrix.HasOrthogonalRows` |
| *inner product* | `Inner.inner` |
| *irrational* | `Irrational` |
| *lcm* | `Nat.lcm` |
| *least* | `IsLeast` |
| *length* | `List.length` |
| *ln* | `Real.log` |
| *natural degree* | `Polynomial.natDegree` |
| *nearest integer* | `round` |
| *number of elements* | `Set.ncard` |
| *odd* | `Odd` |
| *order* | `orderOf` |
| *prime* | `Nat.Prime` |
| *product of the entries* | `List.prod` |
| *range* | `Set.range` |
| *sin* | `Real.sin` |
| *sphere* | `Metric.sphere` |
| *submatrix* | `Matrix.submatrix` |
| *subsequence* | `List.Sublist` |
| *tan* | `Real.tan` |
| *true* | `Bool.true` |
