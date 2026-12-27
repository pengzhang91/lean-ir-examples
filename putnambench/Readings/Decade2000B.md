# The 2000s, B problems (55 problems)

Declarations: PutnamBench/Decade2000B.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_2000_b1`

Let N ∈ ℕ. Let a, b and c be functions from {0, …, N − 1} to ℤ.

Suppose that N ≥ 1. Suppose that for every j ∈ {0, …, N − 1}, a(j) is *odd* or b(j) is *odd* or c(j) is *odd*.

Then there are r, s, t ∈ ℤ such that in ℝ, the *number of elements* of {j ∈ {0, …, N − 1} : r · a(j) + s · b(j) + t · c(j) is *odd*} ≥ 4 · N / 7.

[Lean declaration](../PutnamBench/Decade2000B.lean#L21) · `PutnamBench.putnam_2000_b1`

## `putnam_2000_b2`

Let m and n be natural numbers.

Suppose that m ≥ 1. Suppose that n ≥ m.

Then n ∣ *gcd*(m, n) · (n choose m).

[Lean declaration](../PutnamBench/Decade2000B.lean#L34) · `PutnamBench.putnam_2000_b2`

## `putnam_2000_b3`

Let N ∈ ℕ.

Suppose that N > 0, and call this assumption hN.

Let a be a function from {1, 2, …, N} to ℝ. Let f be a function from ℝ to ℝ. Let mult be a function from (ℝ → ℝ) and ℝ to ℕ. Let M be a sequence of natural numbers.

Suppose that a(*mk*(N, *mpr*(*identity function*(*trans*(*mem icc simp 1*, *trans*(*congr arg*(*and*(*le*(1, N)), *le refl simp 1*(N)), *and true*(*le*(1, N))))), *by contradiction*((h ↦ *proof 1*(N, hN, h)))))) ≠ 0. Suppose that f(t) = ∑<sub>j : 1 ≤ j ≤ N</sub> a(j) · *sin*(2 · π · j · t) for every t ∈ ℝ. Suppose that for every function g from ℝ to ℝ, for every t ∈ ℝ, if (there is c ∈ ℕ such that g<sup>(c)</sup>(t) ≠ 0), then g<sup>(mult(g, t))</sup>(t) ≠ 0 and (g<sup>(k)</sup>(t) = 0 for every k < mult(g, t)). Suppose that M(k) = ∑<sub>t ∈ [0, 1)</sub> mult(f<sup>(k)</sup>, t) for every k ∈ ℕ.

All of the following hold:
- Let i ∈ ℕ. For every j ≥ i, M(i) ≤ M(j).
- M(m) → 2 · N as m → ∞ in ℕ.

[Lean declaration](../PutnamBench/Decade2000B.lean#L52) · `PutnamBench.putnam_2000_b3`

## `putnam_2000_b4`

Let f be a function from ℝ to ℝ.

Suppose that f is *continuous*. Suppose that f(2 · x<sup>2</sup> − 1) = 2 · x · f(x) for every x ∈ ℝ.

Let x ∈ [−1, 1].

Then f(x) = 0.

[Lean declaration](../PutnamBench/Decade2000B.lean#L73) · `PutnamBench.putnam_2000_b4`

## `putnam_2000_b5`

Let S be a sequence of sets of integers.

Suppose that S(n) is *a finite set* for every n ∈ ℕ. Suppose that for every n ∈ ℕ, s > 0 for every s ∈ S(n). Suppose that for every n ∈ ℕ, for every a ∈ ℤ, a ∈ S(n + 1) if and only if (either a − 1 ∈ S(n) or a ∈ S(n), but not both).

Let n ∈ ℕ.

Then there is N ≥ n such that S(N) = S(0) ∪ {M ∈ ℤ : M − N ∈ S(0)}.

[Lean declaration](../PutnamBench/Decade2000B.lean#L89) · `PutnamBench.putnam_2000_b5`

## `putnam_2001_b1`

Let n ∈ ℕ with n > 0.

Suppose that n is *even*.

Let nums be a function from {0, …, n − 1} and {0, …, n − 1} to ℤ. Let colors be a function from {0, …, n − 1} and {0, …, n − 1} to {0, 1}.

Suppose that for all k, l ∈ {0, …, n − 1}, nums(k, l) = k · n + l + 1. Suppose that ∑<sub>0 ≤ l < n</sub> (1 if colors(k, l) = 0, and 0 otherwise) = ⌊n / 2⌋ for every k ∈ {0, …, n − 1}. Suppose that ∑<sub>0 ≤ k < n</sub> (1 if colors(k, l) = 0, and 0 otherwise) = ⌊n / 2⌋ for every l ∈ {0, …, n − 1}.

Then ∑<sub>0 ≤ k < n</sub> ∑<sub>0 ≤ l < n</sub> (nums(k, l) if colors(k, l) = 0, and 0 otherwise) = ∑<sub>0 ≤ k < n</sub> ∑<sub>0 ≤ l < n</sub> (nums(k, l) if colors(k, l) = 1, and 0 otherwise).

[Lean declaration](../PutnamBench/Decade2000B.lean#L109) · `PutnamBench.putnam_2001_b1`

## `putnam_2001_b2`

Let x and y be real numbers.

Suppose that x ≠ 0. Suppose that y ≠ 0.

Let eq1 and eq2 be propositions.

Suppose that eq1 holds if and only if 1 / x + 1 / (2 · y) = (x<sup>2</sup> + 3 · y<sup>2</sup>) · (3 · x<sup>2</sup> + y<sup>2</sup>). Suppose that eq2 holds if and only if 1 / x − 1 / (2 · y) = 2 · (y<sup>4</sup> − x<sup>4</sup>).

The following holds if and only if (x, y) ∈ *answer to Putnam 2001 B2*:
- eq1 holds and eq2 holds.

[Lean declaration](../PutnamBench/Decade2000B.lean#L132) · `PutnamBench.putnam_2001_b2`

## `putnam_2001_b3`

∑<sub>n ≥ 1</sub> (2<sup>*nearest integer*(√n)</sup> + 2<sup>−*nearest integer*(√n)</sup>) / 2<sup>(n : ℝ)</sup> = *answer to Putnam 2001 B3*.

[Lean declaration](../PutnamBench/Decade2000B.lean#L148) · `PutnamBench.putnam_2001_b3`

## `putnam_2001_b4`

Let S be a set of rational numbers equal to (all of ℚ) ∖ {−1, 0, 1}. Let f be a function from S to S.

Suppose that (f(x) : ℚ) = x − 1 / x for every member x of S.

Then (the intersection of (the image of (all of ↥S) under *iterate*(f, n)) over all n ∈ {m ∈ ℕ : m ≥ 1}) = ∅ if and only if *answer to Putnam 2001 B4* is true.

[Lean declaration](../PutnamBench/Decade2000B.lean#L162) · `PutnamBench.putnam_2001_b4`

## `putnam_2001_b5`

Let a and b be real numbers. Let g be a function from ℝ to ℝ.

Suppose that 0 < a < 1 / 2 and 0 < b < 1 / 2. Suppose that g is *continuous*. Suppose that g(g(x)) = a · g(x) + b · x for every x ∈ ℝ.

Then there is c ∈ ℝ, depending only on a, b and g, with the following property.

Let x ∈ ℝ.

Then g(x) = c · x.

[Lean declaration](../PutnamBench/Decade2000B.lean#L180) · `PutnamBench.putnam_2001_b5`

## `putnam_2001_b6`

The following holds if and only if *answer to Putnam 2001 B6* is true:
- Let a be a function from ℤ to ℝ. Suppose that for every n ∈ ℤ with n ≥ 1, 0 < a(n) < a(n + 1). Suppose that a(n + 1) / (n + 1) → 0 as n → ∞ in ℤ. Then {n ∈ ℤ : n > 0 and for every i ∈ ℤ with 1 ≤ i ≤ n − 1, a(n − i) + a(n + i) < 2 · a(n)} is *infinite*.

[Lean declaration](../PutnamBench/Decade2000B.lean#L199) · `PutnamBench.putnam_2001_b6`

## `putnam_2002_b3`

Let e ∈ ℝ be exp(1). Let f be the function from ℤ to ℝ defined by f(n) = 1 / e − (1 − 1 / n)<sup>n</sup>. Let n ∈ ℤ with n > 1.

Then 1 / (2 · n · e) < f(n) < 1 / (n · e).

[Lean declaration](../PutnamBench/Decade2000B.lean#L216) · `PutnamBench.putnam_2002_b3`

## `putnam_2002_b5`

There is n ∈ ℕ such that the *number of elements* of {b ∈ ℕ : b ≥ 1 and the *length* of (the digits of n in base b from right to left) is 3 and the digits of n in base b from right to left is *a palindrome*} ≥ 2002.

[Lean declaration](../PutnamBench/Decade2000B.lean#L229) · `PutnamBench.putnam_2002_b5`

## `putnam_2002_b6`

Let p ∈ ℕ.

Suppose that p is *prime*.

Let M be a matrix of size 3 × 3 over (polynomials in 3 variables over ℤ).

Suppose that M is given by M(r, c) = X<sub>c</sub><sup>p<sup>(r : ℕ)</sup></sup> for elements r and c of {0, 1, 2}.

For every q ∈ ℕ and every pair (f, g) in (polynomials in 3 variables over ℤ) × (polynomials in 3 variables over ℤ), write cong(q, (f, g)) for the statement that *coefficient*(f)(n) is *congruent* to *coefficient*(g)(n) modulo q for every *finitely supported function* n from {0, 1, 2} to ℕ.

There is a finite set S of polynomials in 3 variables over ℤ with the following properties:
- cong(p, (the *determinant* of M, (the product of s over all s ∈ S))).
- Let s ∈ S. Then there are a, b, c ∈ ℤ such that s = a · X<sub>0</sub> + b · X<sub>1</sub> + c · X<sub>2</sub>.

[Lean declaration](../PutnamBench/Decade2000B.lean#L244) · `PutnamBench.putnam_2002_b6`

## `putnam_2003_b1`

The following holds if and only if *answer to Putnam 2003 B1* is true:
- There are polynomials a, b, c and d over ℝ with the following property. Let x and y be real numbers. Then 1 + x · y + x<sup>2</sup> · y<sup>2</sup> = a(x) · c(y) + b(x) · d(y).

[Lean declaration](../PutnamBench/Decade2000B.lean#L260) · `PutnamBench.putnam_2003_b1`

## `putnam_2003_b2`

Let n ∈ ℕ with n > 0. Let seq be a sequence of sequences of rational numbers.

Suppose that for every j ∈ ℕ with 1 ≤ j ≤ n, seq(0, j) = 1 / j. Suppose that for every k ∈ ℕ with 1 ≤ k ≤ (n − 1)₊, for every j ∈ ℕ with 1 ≤ j ≤ (n − k)₊, seq(k, j) = (seq((k − 1)₊, j) + seq((k − 1)₊, j + 1)) / 2.

Then seq((n − 1)₊, 1) < 2 / n.

[Lean declaration](../PutnamBench/Decade2000B.lean#L275) · `PutnamBench.putnam_2003_b2`

## `putnam_2003_b3`

Let n ∈ ℕ.

Then n! = ∏<sub>1 ≤ i ≤ n</sub> *left fold*(*lcm*, 1, the list of (x + 1) for the entries x of [0, 1, …, *floor*(⌊n / i⌋) − 1]).

[Lean declaration](../PutnamBench/Decade2000B.lean#L290) · `PutnamBench.putnam_2003_b3`

## `putnam_2003_b4`

Let f be a function from ℝ to ℝ. Let a, b, c, d and e be integers. Let r1, r2, r3 and r4 be real numbers.

Suppose that a ≠ 0. Suppose that f(z) = a · z<sup>4</sup> + b · z<sup>3</sup> + c · z<sup>2</sup> + d · z + e for every z ∈ ℝ. Suppose that f(z) = a · (z − r1) · (z − r2) · (z − r3) · (z − r4) for every z ∈ ℝ. Suppose that r1 + r2 is not *irrational* and r1 + r2 ≠ r3 + r4.

Then r1 · r2 is not *irrational*.

[Lean declaration](../PutnamBench/Decade2000B.lean#L305) · `PutnamBench.putnam_2003_b4`

## `putnam_2003_b5`

Let A, B and C be vectors in ℝ<sup>2</sup>. Let D = *distance*(A, B).

Suppose that *distance*(0, A) = 1 and *distance*(0, B) = 1 and *distance*(0, C) = 1 and D = *distance*(A, C) and D = *distance*(B, C) and D ≠ 0.

Then there is a function f from ℝ to ℝ, depending only on A, B and C, with the following property.

Let P ∈ ℝ<sup>2</sup>.

Suppose that *distance*(0, P) < 1.

Then there are X, Y, Z ∈ ℝ<sup>2</sup> such that *distance*(X, Y) = *distance*(P, A) and *distance*(Y, Z) = *distance*(P, B) and *distance*(X, Z) = *distance*(P, C) and the area of the convex hull of {X, Y, Z} = f(*distance*(0, P)).

[Lean declaration](../PutnamBench/Decade2000B.lean#L324) · `PutnamBench.putnam_2003_b5`

## `putnam_2003_b6`

Let f be a function from ℝ to ℝ.

Suppose that f is *continuous*.

Then ∫<sub>0</sub><sup>1</sup> ∫<sub>0</sub><sup>1</sup> |f(x) + f(y)| dy dx ≥ ∫<sub>0</sub><sup>1</sup> |f(x)| dx.

[Lean declaration](../PutnamBench/Decade2000B.lean#L339) · `PutnamBench.putnam_2003_b6`

## `putnam_2004_b1`

Let n ∈ ℕ. Let P be a polynomial over ℤ. Let r ∈ ℚ.

Suppose that *degree*(P) = n. Suppose that P(r) = 0.

Let i ∈ {0, 1, …, n − 1}.

Then there is m ∈ ℤ such that m = ∑<sub>j = 0</sub><sup>i</sup> (the coefficient of degree (n − j)₊ in P) · r<sup>(i + 1 − j)₊</sup>.

[Lean declaration](../PutnamBench/Decade2000B.lean#L355) · `PutnamBench.putnam_2004_b1`

## `putnam_2004_b2`

Let m and n be natural numbers.

Suppose that m, n > 0.

Then in ℚ, (m + n)! / (m + n)<sup>m + n</sup> < (m! / m<sup>m</sup>) · (n! / n<sup>n</sup>).

[Lean declaration](../PutnamBench/Decade2000B.lean#L371) · `PutnamBench.putnam_2004_b2`

## `putnam_2004_b4`

Let n ∈ ℕ with n ≥ 2. Let R and Rk be sequences of functions from ℂ to ℂ.

Suppose that R(0) = *identity function* and (R(k + 1) = Rk(k + 1) ∘ R(k) for every k ∈ ℕ). Suppose that Rk is given by Rk(k, Q) = k + e<sup>i · 2 · π / n</sup> · (Q − k) for k ∈ ℕ and Q ∈ ℂ.

Then R(n) = *answer to Putnam 2004 B4*(n).

[Lean declaration](../PutnamBench/Decade2000B.lean#L388) · `PutnamBench.putnam_2004_b4`

## `putnam_2004_b5`

Let xprod be a function from ℝ to ℝ.

Suppose that for every x ∈ ℝ with 0 < x < 1, ∏<sub>n = 0</sub><sup>N − 1</sup> ((1 + x<sup>n + 1</sup>) / (1 + x<sup>n</sup>))<sup>x<sup>n</sup></sup> → xprod(x) as N → ∞.

Then xprod(x) → *answer to Putnam 2004 B5* as x → 1 with x < 1.

[Lean declaration](../PutnamBench/Decade2000B.lean#L407) · `PutnamBench.putnam_2004_b5`

## `putnam_2004_b6`

Let A and B be subsets of ℕ. Let N be a function from ℝ to ℕ. Let b be a sequence of natural numbers.

Suppose that A is *a nonempty set*. Suppose that a > 0 for every a ∈ A. Suppose that N(x) = the *cardinality* of (the set of members a of A such that a ≤ x) for every x ∈ ℝ. Suppose that B = {b' ∈ ℕ : b' > 0 and there are a, a' ∈ A such that b' = (a − a')₊}. Suppose that the set of values of b is exactly B and (b(i) < b(i + 1) for every i ∈ ℕ). Suppose that for every r ∈ ℕ, there is i ∈ ℕ such that (b(i + 1) − b(i))₊ ≥ r.

Then N(x) / x → 0 as x → ∞.

[Lean declaration](../PutnamBench/Decade2000B.lean#L428) · `PutnamBench.putnam_2004_b6`

## `putnam_2005_b1`

All of the following hold:
- *polynomial in two variables answering Putnam 2005 B1* ≠ 0.
- *polynomial in two variables answering Putnam 2005 B1*((n ↦ (⌊a⌋ if n = 0, and ⌊2 · a⌋ otherwise))) = 0 for every a ∈ ℝ.

[Lean declaration](../PutnamBench/Decade2000B.lean#L446) · `PutnamBench.putnam_2005_b1`

## `putnam_2005_b2`

*answer to Putnam 2005 B2* equals the set of pairs (n, k) in ℕ × ℤ<sup>ℕ</sup> such that n > 0 and (k(i) > 0 for every i ∈ {0, 1, …, n − 1}) and ∑<sub>i = 0</sub><sup>n − 1</sup> k(i) = 5 · n − 4 and ∑<sub>i : i ∈ {0, 1, …, n − 1}</sub> 1 / (k(i) : ℝ) = 1.

[Lean declaration](../PutnamBench/Decade2000B.lean#L456) · `PutnamBench.putnam_2005_b2`

## `putnam_2005_b3`

Let f be a function from ℝ to ℝ.

Suppose that for every x ∈ ℝ with x > 0, 0 < f(x). Suppose that f is differentiable on (0, ∞).

The following holds if and only if f ∈ *answer to Putnam 2005 B3*:
- There is a ∈ ℝ with the following properties:
  - a > 0.
  - Let x ∈ ℝ with x > 0. Then f′(a / x) = x / f(x).

[Lean declaration](../PutnamBench/Decade2000B.lean#L469) · `PutnamBench.putnam_2005_b3`

## `putnam_2005_b4`

Let m and n be integers.

Suppose that m, n > 0.

Let f be a function from ℤ and ℤ to ℕ.

Suppose that for every m' ∈ ℤ with m' > 0, for every n' ∈ ℤ with n' > 0, f(m', n') = the *cardinality* of (the set of functions x from {1, …, n'} to ℤ such that ∑<sub>i : i ∈ {1, …, n'}</sub> |x(i)| ≤ m').

Then f(m, n) = f(n, m).

[Lean declaration](../PutnamBench/Decade2000B.lean#L485) · `PutnamBench.putnam_2005_b4`

## `putnam_2005_b5`

Let n ∈ ℕ with n > 0. Let P be a polynomial in n variables over ℝ.

Suppose that ∑<sub>0 ≤ i < n</sub> (*partial derivative*(i) applied 2 times to P) = 0. Suppose that ∑<sub>0 ≤ i < n</sub> X<sub>i</sub><sup>2</sup> ∣ P.

Then P = 0.

[Lean declaration](../PutnamBench/Decade2000B.lean#L503) · `PutnamBench.putnam_2005_b5`

## `putnam_2005_b6`

Let n ∈ ℕ. Let ν be a function from permutations of {0, …, n − 1} to ℕ.

Suppose that n ≥ 1. Suppose that ν(p) = the *cardinality* of {i ∈ {0, …, n − 1} : p(i) = i} for every permutation p of {0, …, n − 1}.

Then in ℝ, (the sum of (*underlying element*(*permutation sign*(p)) / (ν(p) + 1)) over all permutations p of {0, …, n − 1}) = (−1)<sup>n + 1</sup> · (n / (n + 1)).

[Lean declaration](../PutnamBench/Decade2000B.lean#L521) · `PutnamBench.putnam_2005_b6`

## `putnam_2006_b1`

Let curve denote the set of pairs (x, y) in ℝ × ℝ such that x<sup>3</sup> + 3 · x · y + y<sup>3</sup> = 1. Call a set S of pairs in ℝ × ℝ equilateral if the *cardinality* of S is 3 and there is d ∈ ℝ such that for all P, Q ∈ S, if P ≠ Q, then √((P<sub>1</sub> − Q<sub>1</sub>)<sup>2</sup> + (P<sub>2</sub> − Q<sub>2</sub>)<sup>2</sup>) = d.

All of the following hold:
- There is exactly one set S of pairs in ℝ × ℝ such that S ⊆ curve and S is equilateral.
- There is a subset S of curve with the following property. S is equilateral and *answer to Putnam 2006 B1* equals the area of the convex hull of S.

[Lean declaration](../PutnamBench/Decade2000B.lean#L541) · `PutnamBench.putnam_2006_b1`

## `putnam_2006_b2`

Let n ∈ ℕ with n > 0. Let X be a finite set of real numbers.

Suppose that #X = n.

Then there is a finite set S of real numbers with the following properties:
- S ⊆ X.
- S ≠ ∅.
- There is m ∈ ℤ such that |m + (the sum of s over all s ∈ S)| ≤ 1 / (n + 1).

[Lean declaration](../PutnamBench/Decade2000B.lean#L560) · `PutnamBench.putnam_2006_b2`

## `putnam_2006_b3`

For every finite set S of functions from {0, 1} to ℝ and every finite set AB of finite sets of functions from {0, 1} to ℝ, let IsLinearPartition(S, AB) be the statement that #AB = 2 and there are A, B ∈ AB such that A ≠ B and A ∪ B = S and A ∩ B = ∅ and there are m, b ∈ ℝ such that (p(1) > m · p(0) + b for every p ∈ A) and (p(1) < m · p(0) + b for every p ∈ B). Let L be a function from (finite sets of functions from {0, 1} to ℝ) to ℕ.

Suppose that L(S) = the *cardinality* of (the set of finite sets AB of finite sets of functions from {0, 1} to ℝ such that IsLinearPartition(S, AB)) for every finite set S of functions from {0, 1} to ℝ.

Let n ∈ ℕ with 0 < n.

Then *answer to Putnam 2006 B3*(n) is the greatest x ∈ ℕ for which there is a finite set S of functions from {0, 1} to ℝ with #S = n such that L(S) = x.

[Lean declaration](../PutnamBench/Decade2000B.lean#L583) · `PutnamBench.putnam_2006_b3`

## `putnam_2006_b4`

Let n and k be natural numbers.

Suppose that n > 0. Suppose that k ≤ n.

Let Z denote the set of functions P from {0, …, n − 1} to ℝ such that for every j ∈ {0, …, n − 1}, P(j) = 0 or P(j) = 1.

Then *answer to Putnam 2006 B4*(k) is the greatest y ∈ ℕ for which there is a *linear subspace* V of (functions from {0, …, n − 1} to ℝ) over ℝ such that the *dimension* of V over ℝ = k and the *number of elements* of (Z ∩ V) = y.

[Lean declaration](../PutnamBench/Decade2000B.lean#L609) · `PutnamBench.putnam_2006_b4`

## `putnam_2006_b5`

Let I and J be functions from (ℝ → ℝ) to ℝ.

Suppose that I is given by I(f) = ∫<sub>0</sub><sup>1</sup> x<sup>2</sup> · f(x) dx for a function f from ℝ to ℝ. Suppose that J is given by J(f) = ∫<sub>0</sub><sup>1</sup> x · f(x)<sup>2</sup> dx for a function f from ℝ to ℝ.

Then *answer to Putnam 2006 B5* is the greatest y ∈ ℝ for which there is a function f from ℝ to ℝ such that f is *continuous on* [0, 1] and I(f) − J(f) = y.

[Lean declaration](../PutnamBench/Decade2000B.lean#L631) · `PutnamBench.putnam_2006_b5`

## `putnam_2006_b6`

Let k ∈ ℕ with k > 1. Let a be a sequence of real numbers.

Suppose that a(0) > 0. Suppose that a(n + 1) = a(n) + 1 / a(n)<sup>1 / (k : ℝ)</sup> for every n ∈ ℕ.

Then a(n)<sup>k + 1</sup> / n<sup>k</sup> → *answer to Putnam 2006 B6*(k) as n → ∞.

[Lean declaration](../PutnamBench/Decade2000B.lean#L651) · `PutnamBench.putnam_2006_b6`

## `putnam_2007_b1`

Let f be a polynomial over ℤ.

Suppose that the coefficient of degree n in f ≥ 0 for every n ∈ ℕ. Suppose that there is n ∈ ℕ such that n > 0 and the coefficient of degree n in f > 0.

Let n ∈ ℤ with n > 0.

Then f(n) ∣ f(f(n) + 1) if and only if n = 1.

[Lean declaration](../PutnamBench/Decade2000B.lean#L670) · `PutnamBench.putnam_2007_b1`

## `putnam_2007_b2`

Let f be a function from ℝ to ℝ.

Suppose that f is continuously differentiable on [0, 1]. Suppose that ∫<sub>0</sub><sup>1</sup> f(x) dx = 0.

Let M ∈ ℝ.

Suppose that there is x ∈ [0, 1] such that |f′(x)| = M. Suppose that |f′(x)| ≤ M for every x ∈ [0, 1].

Let α ∈ ℝ with 0 < α < 1.

Then |∫<sub>0</sub><sup>α</sup> f(x) dx| ≤ (1 / 8) · M.

[Lean declaration](../PutnamBench/Decade2000B.lean#L690) · `PutnamBench.putnam_2007_b2`

## `putnam_2007_b3`

Let x be a sequence of real numbers.

Suppose that x(0) = 1. Suppose that x(n + 1) = 3 · x(n) + ⌊x(n) · √5⌋ for every n ∈ ℕ.

Then x(2007) = *answer to Putnam 2007 B3*.

[Lean declaration](../PutnamBench/Decade2000B.lean#L709) · `PutnamBench.putnam_2007_b3`

## `putnam_2007_b4`

Let n ∈ ℕ with n > 0.

Then *answer to Putnam 2007 B4*(n) equals the *number of elements* of (the set of pairs (P, Q) in ℝ[X] × ℝ[X] such that P<sup>2</sup> + Q<sup>2</sup> = X<sup>2 · n</sup> + 1 and *degree*(P) > *degree*(Q)).

[Lean declaration](../PutnamBench/Decade2000B.lean#L723) · `PutnamBench.putnam_2007_b4`

## `putnam_2007_b5`

Let k ∈ ℕ with k > 0.

There is a function P from {0, 1, …, k − 1} to ℝ[X], depending only on k, with the following property.

Let n ∈ ℤ.

Then ⌊((n : ℝ) / k)⌋<sup>k</sup> = ∑<sub>i : i ∈ {0, 1, …, k − 1}</sub> (the value of P(i) at (n : ℝ)) · ⌊((n : ℝ) / k)⌋<sup>(i : ℕ)</sup>.

[Lean declaration](../PutnamBench/Decade2000B.lean#L734) · `PutnamBench.putnam_2007_b5`

## `putnam_2007_b6`

Let f be the sequence of natural numbers defined by f(n) = the *number of elements* of (the set of *finite multisets* M over ℕ such that *sum of the elements*(M) = n! and for every m ∈ M, there is k ∈ ℕ with 1 ≤ k ≤ n such that m = k!).

There is C ∈ ℝ, depending only on f, with the following property.

Let n ∈ ℕ with n ≥ 2.

Then n<sup>n<sup>2</sup> / 2 − C · n</sup> · exp(−(n<sup>2</sup>) / 4) ≤ f(n) ≤ n<sup>n<sup>2</sup> / 2 + C · n</sup> · exp(−(n<sup>2</sup>) / 4).

[Lean declaration](../PutnamBench/Decade2000B.lean#L746) · `PutnamBench.putnam_2007_b6`

## `putnam_2008_b1`

*answer to Putnam 2008 B1* is the greatest n ∈ ℕ for which there are c ∈ ℝ<sup>2</sup> and r ∈ ℝ such that *coordinates*(c) is not *a rational point* and the *number of elements* of (the set of p ∈ *circle*(c, r) such that *coordinates*(p) is *a rational point*) = n.

[Lean declaration](../PutnamBench/Decade2000B.lean#L760) · `PutnamBench.putnam_2008_b1`

## `putnam_2008_b2`

Let F be a sequence of functions from ℝ to ℝ.

Suppose that F(0, x) = *ln*(x) for every x ∈ ℝ. Suppose that for every n ∈ ℕ, for every x ∈ ℝ with x > 0, F(n + 1, x) = ∫<sub>(0, x)</sub> F(n, t) dt.

Then n! · F(n, 1) / *ln*(n) → *answer to Putnam 2008 B2* as n → ∞.

[Lean declaration](../PutnamBench/Decade2000B.lean#L773) · `PutnamBench.putnam_2008_b2`

## `putnam_2008_b3`

Let H denote {P ∈ ℝ<sup>4</sup> : |P(i)| ≤ 1 / 2 for every i ∈ {0, …, 3}}. For every r ∈ ℝ, let contains(r) be the statement that there are an *affine subspace* A of ℝ<sup>4</sup> over ℝ and C ∈ ℝ<sup>4</sup> such that C ∈ A and the *finite dimension* of (the *direction* of A) over ℝ = 2 and *sphere*(C, r) ∩ A ⊆ H.

Then *answer to Putnam 2008 B3* is the greatest element with the property contains.

[Lean declaration](../PutnamBench/Decade2000B.lean#L793) · `PutnamBench.putnam_2008_b3`

## `putnam_2008_b4`

Let p ∈ ℕ.

Suppose that p is *prime*.

Let h be a polynomial over ℤ.

Suppose that for all elements i and j of {0, 1, …, (p<sup>2</sup>) − 1}, if h(i) is *congruent* to h(j) modulo p<sup>2</sup>, then i = j.

Let i and j be elements of {0, 1, …, (p<sup>3</sup>) − 1}.

Suppose that h(i) is *congruent* to h(j) modulo p<sup>3</sup>.

Then i = j.

[Lean declaration](../PutnamBench/Decade2000B.lean#L813) · `PutnamBench.putnam_2008_b4`

## `putnam_2008_b5`

For every function f from ℝ to ℝ and every q ∈ ℚ, let fqsat(f, q) be the statement that f is continuously differentiable and there is p ∈ ℚ such that p = f(q) and the *denominator* of p = the *denominator* of q. Let f be a function from ℝ to ℝ.

The following holds if and only if f ∈ *answer to Putnam 2008 B5*:
- Let q ∈ ℚ. Then fqsat(f, q).

[Lean declaration](../PutnamBench/Decade2000B.lean#L829) · `PutnamBench.putnam_2008_b5`

## `putnam_2008_b6`

Let n and k be natural numbers.

Suppose that n, k > 0.

the *number of elements* of (the set of permutations s of {0, …, n − 1} such that s is a k-*limited* permutation of n elements) is *odd* if and only if the following holds:
- n ≡ 0 (mod 2 · k + 1) or n ≡ 1 (mod 2 · k + 1).

[Lean declaration](../PutnamBench/Decade2000B.lean#L843) · `PutnamBench.putnam_2008_b6`

## `putnam_2009_b1`

Call q ∈ ℚ expressible if (there are k, m ∈ ℕ, a function a from {0, …, k − 1} to ℕ and a function b from {0, …, m − 1} to ℕ such that (a(i) is *prime* for every i ∈ {0, …, k − 1}) and (b(j) is *prime* for every j ∈ {0, …, m − 1}) and q = (∏<sub>0 ≤ i < k</sub> a(i)!) / (∏<sub>0 ≤ j < m</sub> b(j)!)). Let q ∈ ℚ with q > 0.

Then q is expressible.

[Lean declaration](../PutnamBench/Decade2000B.lean#L859) · `PutnamBench.putnam_2009_b1`

## `putnam_2009_b2`

*answer to Putnam 2009 B2* equals {c ∈ ℝ : there is a sequence s of real numbers such that s(0) = 0 and s is *strictly increasing* and there is n ∈ ℕ such that s(n) = 1 and ∑<sub>i = 0</sub><sup>n − 1</sup> (s(i + 1)<sup>3</sup> − s(i) · s(i + 1)<sup>2</sup>) = c}.

[Lean declaration](../PutnamBench/Decade2000B.lean#L874) · `PutnamBench.putnam_2009_b2`

## `putnam_2009_b3`

For every n ∈ ℤ and every set S of integers, let mediocre(n, S) be the statement that S ⊆ {1, 2, …, n} and for all a, b ∈ S, if 2 ∣ a + b, then ((a + b) / 2 rounded down) ∈ S. Let A be the function from ℤ to ℤ defined by A(n) = the *number of elements* of (the set of sets S of integers such that mediocre(n, S)).

Then *answer to Putnam 2009 B3* equals {n ∈ ℤ : n > 0 and A(n + 2) − 2 · A(n + 1) + A(n) = 1}.

[Lean declaration](../PutnamBench/Decade2000B.lean#L888) · `PutnamBench.putnam_2009_b3`

## `putnam_2009_b4`

Call a polynomial P in 2 variables over ℝ balanced if (for every r ∈ ℝ with r > 0, ∫<sub>0</sub><sup>2 · π</sup> P(the vector (r · *cos*(t), r · *sin*(t))) dt / (2 · π · r) = 0). Let V be a *linear subspace* of (polynomials in 2 variables over ℝ) over ℝ.

Suppose that for every polynomial P in 2 variables over ℝ, P ∈ V if and only if (P is balanced and *total degree*(P) ≤ 2009).

Then the *dimension* of V over ℝ = *answer to Putnam 2009 B4*.

[Lean declaration](../PutnamBench/Decade2000B.lean#L907) · `PutnamBench.putnam_2009_b4`

## `putnam_2009_b5`

Let f be a function from ℝ to ℝ.

Suppose that f is differentiable on (1, ∞). Suppose that for every x ∈ ℝ with x > 1, f′(x) = (x<sup>2</sup> − f(x)<sup>2</sup>) / (x<sup>2</sup> · (f(x)<sup>2</sup> + 1)).

Then f(x) → ∞ as x → ∞.

[Lean declaration](../PutnamBench/Decade2000B.lean#L924) · `PutnamBench.putnam_2009_b5`

## `putnam_2009_b6`

Let n ∈ ℕ with n > 0.

There is a sequence a of integers with the following properties:
- a(0) = 0.
- a(2009) = n.
- Let i be an element of {1, 2, …, 2009}. At least one of the following holds:
  - There are j, k ∈ ℕ such that j < i and a(i) = a(j) + 2<sup>k</sup>.
  - There are b, c ∈ ℕ such that b, c < i and a(b) > 0 and a(c) > 0 and a(i) = a(b) mod a(c).

[Lean declaration](../PutnamBench/Decade2000B.lean#L941) · `PutnamBench.putnam_2009_b6`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *continuous on* Y” stands for *continuous on*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *a finite set* | `Set.Finite` |
| *a nonempty set* | `Set.Nonempty` |
| *a palindrome* | `List.Palindrome` |
| *a rational point* | `PutnamBench.is_rational_point` |
| *affine subspace* | `AffineSubspace` |
| *and* | `And` |
| *and true* | `and_true` |
| *answer to Putnam 2001 B2* | `PutnamBench.putnam_2001_b2_solution` |
| *answer to Putnam 2001 B3* | `PutnamBench.putnam_2001_b3_solution` |
| *answer to Putnam 2001 B4* | `PutnamBench.putnam_2001_b4_solution` |
| *answer to Putnam 2001 B6* | `PutnamBench.putnam_2001_b6_solution` |
| *answer to Putnam 2003 B1* | `PutnamBench.putnam_2003_b1_solution` |
| *answer to Putnam 2004 B4* | `PutnamBench.putnam_2004_b4_solution` |
| *answer to Putnam 2004 B5* | `PutnamBench.putnam_2004_b5_solution` |
| *answer to Putnam 2005 B2* | `PutnamBench.putnam_2005_b2_solution` |
| *answer to Putnam 2005 B3* | `PutnamBench.putnam_2005_b3_solution` |
| *answer to Putnam 2006 B1* | `PutnamBench.putnam_2006_b1_solution` |
| *answer to Putnam 2006 B3* | `PutnamBench.putnam_2006_b3_solution` |
| *answer to Putnam 2006 B4* | `PutnamBench.putnam_2006_b4_solution` |
| *answer to Putnam 2006 B5* | `PutnamBench.putnam_2006_b5_solution` |
| *answer to Putnam 2006 B6* | `PutnamBench.putnam_2006_b6_solution` |
| *answer to Putnam 2007 B3* | `PutnamBench.putnam_2007_b3_solution` |
| *answer to Putnam 2007 B4* | `PutnamBench.putnam_2007_b4_solution` |
| *answer to Putnam 2008 B1* | `PutnamBench.putnam_2008_b1_solution` |
| *answer to Putnam 2008 B2* | `PutnamBench.putnam_2008_b2_solution` |
| *answer to Putnam 2008 B3* | `PutnamBench.putnam_2008_b3_solution` |
| *answer to Putnam 2008 B5* | `PutnamBench.putnam_2008_b5_solution` |
| *answer to Putnam 2009 B2* | `PutnamBench.putnam_2009_b2_solution` |
| *answer to Putnam 2009 B3* | `PutnamBench.putnam_2009_b3_solution` |
| *answer to Putnam 2009 B4* | `PutnamBench.putnam_2009_b4_solution` |
| *by contradiction* | `Decidable.byContradiction` |
| *cardinality* | `Set.encard` |
| *circle* | `PutnamBench.real_circle` |
| *coefficient* | `AddMonoidAlgebra.coeff` |
| *congr arg* | `congrArg` |
| *congruent* | `Int.ModEq` |
| *continuous* | `Continuous` |
| *continuous on* | `ContinuousOn` |
| *coordinates* | `WithLp.ofLp` |
| *cos* | `Real.cos` |
| *degree* | `Polynomial.degree` |
| *denominator* | `Rat.den` |
| *determinant* | `Matrix.det` |
| *dimension* | `Module.rank` |
| *direction* | `AffineSubspace.direction` |
| *distance* | `Dist.dist` |
| *even* | `Even` |
| *finite dimension* | `Module.finrank` |
| *finite multiset* | `Multiset` |
| *finitely supported function* | `Finsupp` |
| *floor* | `Nat.floor` |
| *gcd* | `Nat.gcd` |
| *identity function* | `id` |
| *infinite* | `Set.Infinite` |
| *irrational* | `Irrational` |
| *iterate* | `Nat.iterate` |
| *lcm* | `Nat.lcm` |
| *le* | `LE.le` |
| *le refl simp 1* | `Std.le_refl._simp_1` |
| *left fold* | `List.foldl` |
| *length* | `List.length` |
| *limited* | `PutnamBench.klimited` |
| *linear subspace* | `Submodule` |
| *ln* | `Real.log` |
| *mem icc simp 1* | `Set.mem_Icc._simp_1` |
| *mk* | `Subtype.mk` |
| *mpr* | `Eq.mpr` |
| *nearest integer* | `round` |
| *number of elements* | `Set.ncard` |
| *odd* | `Odd` |
| *partial derivative* | `MvPolynomial.pderiv` |
| *permutation sign* | `Equiv.Perm.signAux` |
| *polynomial in two variables answering Putnam 2005 B1* | `PutnamBench.putnam_2005_b1_solution` |
| *prime* | `Nat.Prime` |
| *proof 1* | `PutnamBenchInput.putnam_2000_b3._proof_1` |
| *sin* | `Real.sin` |
| *sphere* | `Metric.sphere` |
| *strictly increasing* | `StrictMono` |
| *sum of the elements* | `Multiset.sum` |
| *total degree* | `MvPolynomial.totalDegree` |
| *trans* | `Eq.trans` |
| *underlying element* | `Units.val` |
