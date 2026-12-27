# The 1990s, A problems (52 problems)

Declarations: PutnamBench/Decade1990A.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_1990_a1`

Let T be a sequence of integers.

Suppose that T(0) = 2 and T(1) = 3 and T(2) = 6. Suppose that T(n + 3) = (n + 7) · T(n + 2) − 4 · (n + 3) · T(n + 1) + (4 · n + 4) · T(n) for every n ∈ ℕ.

Then T = (*answer to Putnam 1990 A1*)<sub>1</sub> + (*answer to Putnam 1990 A1*)<sub>2</sub>.

[Lean declaration](../PutnamBench/Decade1990A.lean#L21) · `PutnamBench.putnam_1990_a1`

## `putnam_1990_a2`

For every x ∈ ℝ, let numform(x) be the statement that there are n, m ∈ ℕ such that x = n<sup>(1 : ℝ) / 3</sup> − m<sup>(1 : ℝ) / 3</sup>.

*answer to Putnam 1990 A2* is true if and only if the following holds:
- There is a sequence s of real numbers with the following properties:
  - numform(s(i)) for every i ∈ ℕ.
  - s(m) → √2 as m → ∞.

[Lean declaration](../PutnamBench/Decade1990A.lean#L39) · `PutnamBench.putnam_1990_a2`

## `putnam_1990_a4`

*answer to Putnam 1990 A4* equals the *infimum* of {n ∈ ℕ : there is a set S of vectors in ℝ<sup>2</sup> such that the *cardinality* of S = n and for every Q ∈ ℝ<sup>2</sup>, there is P ∈ S such that *distance*(P, Q) is *irrational*}.

[Lean declaration](../PutnamBench/Decade1990A.lean#L54) · `PutnamBench.putnam_1990_a4`

## `putnam_1990_a5`

*answer to Putnam 1990 A5* is true if and only if the following holds:
- Let n ∈ ℕ with n ≥ 1. Let A and B be matrices of size n × n over ℝ. Suppose that A · B · A · B = 0. Then B · A · B · A = 0.

[Lean declaration](../PutnamBench/Decade1990A.lean#L66) · `PutnamBench.putnam_1990_a5`

## `putnam_1990_a6`

*answer to Putnam 1990 A6* equals the number of pairs (S, T) in (finite sets of elements of {1, 2, …, 10}) × (finite sets of elements of {1, 2, …, 10}) such that (#T < s for every s ∈ S) and (#S < t for every t ∈ T).

[Lean declaration](../PutnamBench/Decade1990A.lean#L80) · `PutnamBench.putnam_1990_a6`

## `putnam_1991_a2`

Let n ≥ 1.

*answer to Putnam 1991 A2* is true if and only if the following holds:
- There are matrices A and B of size n × n over ℝ such that A ≠ B and A<sup>3</sup> = B<sup>3</sup> and A<sup>2</sup> · B = B<sup>2</sup> · A and A<sup>2</sup> + B<sup>2</sup> is invertible.

[Lean declaration](../PutnamBench/Decade1990A.lean#L96) · `PutnamBench.putnam_1991_a2`

## `putnam_1991_a3`

Let p be a polynomial over ℝ. Let n ∈ ℕ.

Suppose that n = *degree*(p). Suppose that n ≥ 2.

p ∈ *answer to Putnam 1991 A3* if and only if the following holds:
- There is a sequence r of real numbers with the following properties:
  - r(i) < r(i + 1) for every i ∈ {0, …, (n − 1)₊ − 1}.
  - p(r(i)) = 0 for every i ∈ {0, …, n − 1}.
  - (the value of (the derivative of p) at ((r(i) + r(i + 1)) / 2)) = 0 for every i ∈ {0, …, (n − 1)₊ − 1}.

[Lean declaration](../PutnamBench/Decade1990A.lean#L117) · `PutnamBench.putnam_1991_a3`

## `putnam_1991_a4`

The following holds if and only if *answer to Putnam 1991 A4* is true:
- There are a sequence c of vectors in ℝ<sup>2</sup> and a sequence r of real numbers with the following properties:
  - There is no p ∈ ℝ<sup>2</sup> such that p is a *cluster point* of c along *filter at infinity*.
  - ∑<sub>i = 0</sub><sup>∞</sup> r(i)<sup>2</sup> converges absolutely.
  - Let L be an *affine subspace* of ℝ<sup>2</sup> over ℝ. Suppose that the *finite dimension* of (the *direction* of L) over ℝ = 1. Then there is i ∈ ℕ such that L ∩ *closed ball*(c(i), r(i)) is *a nonempty set*.

[Lean declaration](../PutnamBench/Decade1990A.lean#L139) · `PutnamBench.putnam_1991_a4`

## `putnam_1991_a5`

Let f be a function from [0, 1] to ℝ.

Suppose that f(y) = ∫<sub>x ∈ the open interval (0, y)</sub> √(x<sup>4</sup> + (y − y<sup>2</sup>)<sup>2</sup>) dx for every element y of [0, 1].

Then *answer to Putnam 1991 A5* is the *greatest* element of (the image of the closed interval [0, 1] under f).

[Lean declaration](../PutnamBench/Decade1990A.lean#L156) · `PutnamBench.putnam_1991_a5`

## `putnam_1991_a6`

Let nabsum be a relation between natural numbers and pairs in ℕ × ℕ<sup>ℕ</sup>. Let agt, bge, bg1 and bg2 be properties of pairs in ℕ × ℕ<sup>ℕ</sup>. Let A, g and B be sequences of natural numbers.

Suppose that for every n ≥ 1, for every pair ab in ℕ × ℕ<sup>ℕ</sup>, nabsum(n, ab) if and only if (ab<sub>1</sub> ≥ 1 and (ab<sub>2</sub>(i) > 0 for every i < ab<sub>1</sub>) and (for every i ≥ ab<sub>1</sub>, ab<sub>2</sub>(i) = 0) and ∑<sub>0 ≤ i < ab<sub>1</sub></sub> ab<sub>2</sub>(i) = n). Suppose that for every n ≥ 1, A(n) = the *cardinality* of (the set of pairs a in ℕ × ℕ<sup>ℕ</sup> such that if (nabsum(n, a) and (a<sub>2</sub>(i) > a<sub>2</sub>(i + 1) + a<sub>2</sub>(i + 2) for every i ∈ {0, …, (a<sub>1</sub> − 2)₊ − 1}) and 1 < a<sub>1</sub>), then a<sub>2</sub>((a<sub>1</sub> − 2)₊) > a<sub>2</sub>((a<sub>1</sub> − 1)₊)). Suppose that g(0) = 1 and g(1) = 2 and for every j ≥ 2, g(j) = g((j − 1)₊) + g((j − 2)₊) + 1. Suppose that for every n ≥ 1, B(n) = the *cardinality* of (the set of pairs b in ℕ × ℕ<sup>ℕ</sup> such that nabsum(n, b) and (b<sub>2</sub>(i) ≥ b<sub>2</sub>(i + 1) for every i ∈ {0, …, (b<sub>1</sub> − 1)₊ − 1}) and (for every i ∈ {0, …, b<sub>1</sub> − 1}, there is j ∈ ℕ such that b<sub>2</sub>(i) = g(j)) and there is k ∈ ℕ such that b<sub>2</sub>(0) = g(k) and for every j ∈ ℕ with j ≤ k, there is i ∈ {0, …, b<sub>1</sub> − 1} such that b<sub>2</sub>(i) = g(j)).

Let n ∈ ℕ with n ≥ 1.

Then A(n) = B(n).

[Lean declaration](../PutnamBench/Decade1990A.lean#L180) · `PutnamBench.putnam_1991_a6`

## `putnam_1992_a1`

Let f be a function from ℤ to ℤ.

(f is given by f(n) = 1 − n for n ∈ ℤ) if and only if all of the following hold:
- f(f(n)) = n for every n ∈ ℤ.
- f(f(n + 2) + 2) = n for every n ∈ ℤ.
- f(0) = 1.

[Lean declaration](../PutnamBench/Decade1990A.lean#L204) · `PutnamBench.putnam_1992_a1`

## `putnam_1992_a2`

Let C be the function from ℝ to ℝ defined by C(α) = *Taylor coefficient within*((x ↦ (1 + x)<sup>α</sup>), 1992, all of ℝ, 0).

Then ∫<sub>0</sub><sup>1</sup> C(−y − 1) · (the sum of (1 / (y + k)) over all k ∈ ℕ with 1 ≤ k ≤ 1992) dy = *answer to Putnam 1992 A2*.

[Lean declaration](../PutnamBench/Decade1990A.lean#L218) · `PutnamBench.putnam_1992_a2`

## `putnam_1992_a3`

Let m ∈ ℕ with m > 0. Let S be a set of tuples in ℕ × ℕ × ℕ.

Suppose that for all n, x, y ∈ ℕ, (n, x, y) ∈ S if and only if (n, x, y > 0 and n and m are *coprime* and (x<sup>2</sup> + y<sup>2</sup>)<sup>m</sup> = (x · y)<sup>n</sup>).

Then S = *answer to Putnam 1992 A3*(m).

[Lean declaration](../PutnamBench/Decade1990A.lean#L234) · `PutnamBench.putnam_1992_a3`

## `putnam_1992_a4`

Let f be a function from ℝ to ℝ.

Suppose that f is real analytic. Suppose that for every n ∈ ℕ with n > 0, f(1 / n) = n<sup>2</sup> / (n<sup>2</sup> + 1).

Let k ∈ ℕ with k > 0.

Then f<sup>(k)</sup>(0) = *answer to Putnam 1992 A4*(k).

[Lean declaration](../PutnamBench/Decade1990A.lean#L251) · `PutnamBench.putnam_1992_a4`

## `putnam_1992_a5`

Let a be the sequence of natural numbers defined by a(n) = (0 if the *number of elements* of {i ∈ {0, …, (the *length* of (the digits of n in base 2 from right to left)) − 1} : (the digits of n in base 2 from right to left)[i] = 1} is *even*, and 1 otherwise).

Then there is no k ∈ ℕ such that k > 0 and there is m ∈ ℕ such that m > 0 and for every j ∈ ℕ with j ≤ (m − 1)₊, a(k + j) = a(k + m + j) and a(k + m + j) = a(k + 2 · m + j).

[Lean declaration](../PutnamBench/Decade1990A.lean#L266) · `PutnamBench.putnam_1992_a5`

## `putnam_1993_a1`

0 < *answer to Putnam 1993 A1* < 4 · √2 / 9 and ∫<sub>(0, √2 / 3)</sub> max(*answer to Putnam 1993 A1* − (2 · x − 3 · x<sup>3</sup>), 0) dx = ∫<sub>(0, √6 / 3)</sub> max(2 · x − 3 · x<sup>3</sup> − *answer to Putnam 1993 A1*, 0) dx.

[Lean declaration](../PutnamBench/Decade1990A.lean#L278) · `PutnamBench.putnam_1993_a1`

## `putnam_1993_a2`

Let x be a sequence of real numbers.

Suppose that x(n) ≠ 0 for every n ∈ ℕ. Suppose that for every n ≥ 1, x(n)<sup>2</sup> − x((n − 1)₊) · x(n + 1) = 1.

Then there is a ∈ ℝ, depending only on x, with the following property.

Let n ∈ ℕ with n ≥ 1.

Then x(n + 1) = a · x(n) − x((n − 1)₊).

[Lean declaration](../PutnamBench/Decade1990A.lean#L289) · `PutnamBench.putnam_1993_a2`

## `putnam_1993_a3`

Let c be a sequence of sequences of natural numbers.

Suppose that for every n ≥ 1, for every m ≥ 1, c(n, m) = the *cardinality* of (the set of functions f from finite sets of elements of {0, …, n − 1} to {0, …, m − 1} such that for all finite sets A and B of elements of {0, …, n − 1}, f(A ∩ B) = min(f(A), f(B))).

Let n ∈ ℕ with n ≥ 1. Let m ∈ ℕ with m ≥ 1.

Then in ℤ, c(n, m) = ∑<sub>j ∈ {1, 2, …, m}</sub> j<sup>n</sup>.

[Lean declaration](../PutnamBench/Decade1990A.lean#L302) · `PutnamBench.putnam_1993_a3`

## `putnam_1993_a4`

Let x be a function from {0, …, 18} to ℤ. Let y be a function from {0, …, 92} to ℤ.

Suppose that for every i ∈ {0, …, 18}, 0 < x(i) ≤ 93. Suppose that for every j ∈ {0, …, 92}, 0 < y(j) ≤ 19.

Then there are a finite set I of elements of {0, …, 18} and a finite set J of elements of {0, …, 92} such that I ≠ ∅ and ∑<sub>i : i ∈ I</sub> x(i) = ∑<sub>j : j ∈ J</sub> y(j).

[Lean declaration](../PutnamBench/Decade1990A.lean#L317) · `PutnamBench.putnam_1993_a4`

## `putnam_1993_a5`

∫<sub>(−100, −10)</sub> ((x<sup>2</sup> − x) / (x<sup>3</sup> − 3 · x + 1))<sup>2</sup> dx + ∫<sub>(1 / 101, 1 / 11)</sub> ((x<sup>2</sup> − x) / (x<sup>3</sup> − 3 · x + 1))<sup>2</sup> dx + ∫<sub>(101 / 100, 11 / 10)</sub> ((x<sup>2</sup> − x) / (x<sup>3</sup> − 3 · x + 1))<sup>2</sup> dx is not *irrational*.

[Lean declaration](../PutnamBench/Decade1990A.lean#L330) · `PutnamBench.putnam_1993_a5`

## `putnam_1993_a6`

Let seq be a sequence of integers.

Suppose that for every n ∈ ℕ, seq(n) = 2 or seq(n) = 3. Suppose that for every n ∈ ℕ, seq(n) = 2 if and only if (there is N ∈ ℕ such that n = ∑<sub>0 ≤ i < N</sub> (seq(i) + 1)).

Then there is r ∈ ℝ, depending only on seq, with the following property.

Let n ∈ ℕ.

seq(n) = 2 if and only if the following holds:
- There is m ∈ ℤ such that n + 1 = 1 + ⌊r · m⌋.

[Lean declaration](../PutnamBench/Decade1990A.lean#L341) · `PutnamBench.putnam_1993_a6`

## `putnam_1994_a1`

Let a be a sequence of real numbers.

Suppose that for every n ≥ 1, 0 < a(n) ≤ a(2 · n) + a(2 · n + 1).

Then ∑<sub>n : 1 ≤ n ≤ N</sub> a(n) → ∞ as N → ∞.

[Lean declaration](../PutnamBench/Decade1990A.lean#L355) · `PutnamBench.putnam_1994_a1`

## `putnam_1994_a3`

Let T be a set of vectors in ℝ<sup>2</sup> equal to the convex hull of {the point (0, 0), the point (1, 0), the point (0, 1)}. Let color be a function from T to {0, …, 3}.

Then there are members p and q of T such that color(p) = color(q) and *distance*(p, q) ≥ 2 − √2.

[Lean declaration](../PutnamBench/Decade1990A.lean#L369) · `PutnamBench.putnam_1994_a3`

## `putnam_1994_a4`

Let A and B be matrices of size 2 × 2 over ℤ.

Suppose that A is invertible and A + B is invertible and A + 2 · B is invertible and A + 3 · B is invertible and A + 4 · B is invertible.

Then A + 5 · B is invertible.

[Lean declaration](../PutnamBench/Decade1990A.lean#L387) · `PutnamBench.putnam_1994_a4`

## `putnam_1994_a5`

Let r be a sequence of real numbers. Let S be a set of real numbers.

Suppose that r(n) > 0 for every n ∈ ℕ. Suppose that r(m) → 0 as m → ∞. Suppose that S = {x ∈ ℝ : there is a function i from {0, …, 1993} to ℕ such that (for all j, k ∈ {0, …, 1993}, if j < k, then i(j) < i(k)) and x = ∑<sub>0 ≤ j < 1994</sub> r(i(j))}.

Let a and b be real numbers.

Suppose that a < b.

Then there are c, d ∈ ℝ such that a ≤ c < d and d ≤ b and the open interval (c, d) ∩ S = ∅.

[Lean declaration](../PutnamBench/Decade1990A.lean#L407) · `PutnamBench.putnam_1994_a5`

## `putnam_1995_a1`

Let S be a set of real numbers.

Suppose that a · b ∈ S for all a, b ∈ S.

Let T and U be sets of real numbers.

Suppose that T ⊆ S and U ⊆ S. Suppose that T ∪ U = S. Suppose that T ∩ U = ∅. Suppose that a · b · c ∈ T for all a, b, c ∈ T. Suppose that a · b · c ∈ U for all a, b, c ∈ U.

At least one of the following holds:
- Let a ∈ T. Let b ∈ T. Then a · b ∈ T.
- Let a ∈ U. Let b ∈ U. Then a · b ∈ U.

[Lean declaration](../PutnamBench/Decade1990A.lean#L449) · `PutnamBench.putnam_1995_a1`

## `putnam_1995_a2`

For every pair (a, b) in ℝ × ℝ, write convergent((a, b)) for the statement that there is L ∈ ℝ such that ∫<sub>x ∈ [b, t]</sub> (√(√(x + a) − √x) − √(√x − √(x − b))) dx → L as t → ∞. Let ab be a pair in ℝ × ℝ.

Suppose that ab<sub>1</sub> > 0 and ab<sub>2</sub> > 0.

Then convergent(ab) if and only if ab ∈ *answer to Putnam 1995 A2*.

[Lean declaration](../PutnamBench/Decade1990A.lean#L470) · `PutnamBench.putnam_1995_a2`

## `putnam_1995_a3`

Let relation be a relation between functions from {0, …, 8} to ℤ and functions from {0, …, 8} to ℤ. Let N be the function from ({0, …, 8} → ℤ) to ℤ defined by N(dig) = ∑<sub>0 ≤ i < 9</sub> dig(i) · 10<sup>(i : ℕ)</sup>.

Suppose that for all functions d and e from {0, …, 8} to ℤ, relation(d, e) if and only if ((for every i ∈ {0, …, 8}, 10 > d(i) ≥ 0 and 10 > e(i) ≥ 0) and (7 ∣ N((j ↦ (e(j) if j = i, and d(j) otherwise))) for every i ∈ {0, …, 8})).

Let d, e and f be functions from {0, …, 8} to ℤ.

Suppose that relation(d, e) and relation(e, f).

Let i ∈ {0, …, 8}.

Then 7 ∣ d(i) − f(i).

[Lean declaration](../PutnamBench/Decade1990A.lean#L486) · `PutnamBench.putnam_1995_a3`

## `putnam_1995_a4`

Let n ∈ ℕ with n > 0. Let necklace be a function from {0, …, n − 1} to ℤ.

Suppose that ∑<sub>0 ≤ i < n</sub> necklace(i) = n − 1.

Then there is cut ∈ {0, …, n − 1}, depending only on n and necklace, with the following property.

Let k ∈ ℕ.

Then ∑<sub>i : i ∈ {j ∈ {0, …, n − 1} : j ≤ k}</sub> necklace(cut + i (mod n)) ≤ k.

[Lean declaration](../PutnamBench/Decade1990A.lean#L503) · `PutnamBench.putnam_1995_a4`

## `putnam_1995_a5`

*answer to Putnam 1995 A5* is true if and only if the following holds:
- Let n ∈ ℕ. Let x be a function from {0, …, n − 1} to (ℝ → ℝ). Let a be a function from {0, …, n − 1} and {0, …, n − 1} to ℝ. Suppose that 0 < n. Suppose that x(i) is differentiable for every i ∈ {0, …, n − 1}. Suppose that for all i, j ∈ {0, …, n − 1}, a(i, j) > 0. Suppose that for every t ∈ ℝ, x(i)′(t) = ∑<sub>0 ≤ j < n</sub> a(i, j) · x(j, t) for every i ∈ {0, …, n − 1}. Suppose that x(i, t) → 0 as t → ∞ for every i ∈ {0, …, n − 1}. Then it is not the case that for every function b from {0, …, n − 1} to ℝ, if (∑<sub>0 ≤ i < n</sub> b(i) · x(i, t) = 0 for every t ∈ ℝ), then b(i) = 0 for every i ∈ {0, …, n − 1}.

[Lean declaration](../PutnamBench/Decade1990A.lean#L525) · `PutnamBench.putnam_1995_a5`

## `putnam_1995_a6`

Let SM be a function assigning to each n ∈ ℕ a set of matrices of size 3 × n over ℤ. Let Srowsums be a function assigning to each n ∈ ℕ a function from matrices of size 3 × n over ℤ to sets of integers. Let sumsprog be a property of sets of integers.

Suppose that SM(n) = (the set of matrices M of size 3 × n over ℤ such that {x ∈ ℤ : there is an element i of {0, 1, 2} such that M(i, j) = x} = {1, 2, 3} for every j ∈ {0, …, n − 1}) for every n ∈ ℕ. Suppose that for every n ∈ ℕ, Srowsums(n, M) = {x ∈ ℤ : there is an element i of {0, 1, 2} such that ∑<sub>0 ≤ j < n</sub> M(i, j) = x} for every matrix M of size 3 × n over ℤ. Suppose that for every set sums of integers, sumsprog(sums) if and only if (the *cardinality* of sums is 3 and there are a, b, c ∈ ℤ such that {a, b, c} = sums and b = a + 1 and c = a + 2).

Then there is n ≥ 1995 such that the *cardinality* of (the set of members M of SM(n) such that sumsprog(Srowsums(n, M))) ≥ 4 · (the *cardinality* of (the set of members M of SM(n) such that the *cardinality* of Srowsums(n, M) is 1)).

[Lean declaration](../PutnamBench/Decade1990A.lean#L548) · `PutnamBench.putnam_1995_a6`

## `putnam_1996_a2`

Let O1 and O2 be vectors in ℝ<sup>2</sup>. Let C₁ and C₂ be sets of vectors in ℝ<sup>2</sup>.

Suppose that C₁ = *sphere*(O1, 1). Suppose that C₂ = *sphere*(O2, 3). Suppose that *distance*(O1, O2) = 10.

Then *answer to Putnam 1996 A2*(O1, O2) equals {M ∈ ℝ<sup>2</sup> : there are X, Y ∈ ℝ<sup>2</sup> such that X ∈ C₁ and Y ∈ C₂ and M = the midpoint of X and Y}.

[Lean declaration](../PutnamBench/Decade1990A.lean#L569) · `PutnamBench.putnam_1996_a2`

## `putnam_1996_a3`

The following holds if and only if *answer to Putnam 1996 A3* is true:
- Let choices be a function from {0, …, 19} to sets of elements of {0, …, 5}. There are a finite set students of elements of {0, …, 19} and a finite set courses of elements of {0, …, 5} with the following properties:
  - #students = 5.
  - #courses = 2.
  - the *underlying set* of courses ⊆ (the intersection of choices(s) over all s ∈ students) or the *underlying set* of courses ⊆ (the intersection of (the complement of choices(s)) over all s ∈ students).

[Lean declaration](../PutnamBench/Decade1990A.lean#L588) · `PutnamBench.putnam_1996_a3`

## `putnam_1996_a4`

Let A be a type that is *finite*. Let S be a set of tuples in A × A × A.

Suppose that for all elements a, b and c of A, if (a, b, c) ∈ S, then a ≠ b and b ≠ c and a ≠ c. Suppose that for all elements a, b and c of A, if the list [a, b, c] is *pairwise related by* (x ↦ the property t ↦ x ≠ t), then (a, b, c) ∈ S if and only if (b, c, a) ∈ S. Suppose that for all elements a, b and c of A, if the list [a, b, c] is *pairwise related by* (x ↦ the property t ↦ x ≠ t), then (a, b, c) ∈ S if and only if (c, b, a) ∉ S. Suppose that for all elements a, b, c and d of A, if the list [a, b, c, d] is *pairwise related by* (x ↦ the property t ↦ x ≠ t), then ((a, b, c) ∈ S and (c, d, a) ∈ S) if and only if ((b, c, d) ∈ S and (d, a, b) ∈ S).

Then there is a function g from A to ℝ with the following properties:
- g is injective.
- Let a, b and c be elements of A. Suppose that g(a) < g(b) < g(c). Then (a, b, c) ∈ S.

[Lean declaration](../PutnamBench/Decade1990A.lean#L609) · `PutnamBench.putnam_1996_a4`

## `putnam_1996_a5`

Let p ∈ ℕ.

Suppose that p is *a prime element*. Suppose that p > 3.

Let k ∈ ℕ be *floor*(2 · (p : ℚ) / 3).

Then p<sup>2</sup> ∣ ∑<sub>1 ≤ i ≤ k</sub> (p choose i).

[Lean declaration](../PutnamBench/Decade1990A.lean#L630) · `PutnamBench.putnam_1996_a5`

## `putnam_1996_a6`

Let c ∈ ℝ. Let f be a function from ℝ to ℝ.

Suppose that c > 0.

All of the following hold if and only if f ∈ *answer to Putnam 1996 A6*(c):
- f is *continuous*.
- f(x) = f(x<sup>2</sup> + c) for every x ∈ ℝ.

[Lean declaration](../PutnamBench/Decade1990A.lean#L648) · `PutnamBench.putnam_1996_a6`

## `putnam_1997_a3`

Let series1 and series2 be functions from ℝ to ℝ.

Suppose that series1 is given by series1(x) = ∑<sub>n = 0</sub><sup>∞</sup> (−1)<sup>n</sup> · x<sup>2 · n + 1</sup> / (∏<sub>i : i ∈ {0, 1, …, n − 1}</sub> (2 · ((i : ℝ) + 1))) for x ∈ ℝ. Suppose that series2 is given by series2(x) = ∑<sub>n = 0</sub><sup>∞</sup> x<sup>2 · n</sup> / (∏<sub>i : i ∈ {0, 1, …, n − 1}</sub> (2 · ((i : ℝ) + 1))<sup>2</sup>) for x ∈ ℝ.

Then ∫<sub>x ∈ [0, t]</sub> series1(x) · series2(x) dx → *answer to Putnam 1997 A3* as t → ∞.

[Lean declaration](../PutnamBench/Decade1990A.lean#L664) · `PutnamBench.putnam_1997_a3`

## `putnam_1997_a4`

Let G be a type that is a *group*. Let φ be a function from G to G.

Suppose that for all elements g1, g2, g3, h1, h2 and h3 of G, if (g1 · g2 · g3 = 1 and h1 · h2 · h3 = 1), then φ(g1) · φ(g2) · φ(g3) = φ(h1) · φ(h2) · φ(h3).

Then there is an element a of G, depending only on G and φ, with the following property.

Let ψ = (g ↦ a · φ(g)). Let x and y be elements of G.

Then ψ(x · y) = ψ(x) · ψ(y).

[Lean declaration](../PutnamBench/Decade1990A.lean#L680) · `PutnamBench.putnam_1997_a4`

## `putnam_1997_a5`

Let N be a function assigning to each n ∈ ℕ<sup>+</sup> a set of functions from {0, …, n − 1} to ℕ<sup>+</sup>.

Suppose that N is given by N(n) = (the set of functions t from {0, …, n − 1} to ℕ<sup>+</sup> such that ∑<sub>0 ≤ i < n</sub> 1 / (t(i) : ℝ) = 1) for n ∈ ℕ<sup>+</sup>.

Then the *number of elements* of N(10) is *odd* if and only if *answer to Putnam 1997 A5* is true.

[Lean declaration](../PutnamBench/Decade1990A.lean#L696) · `PutnamBench.putnam_1997_a5`

## `putnam_1997_a6`

Let n ∈ ℤ with n > 0. Let x be a function from ℝ and ℤ to ℝ.

Suppose that x(c, 0) = 0 for every c ∈ ℝ. Suppose that x(c, 1) = 1 for every c ∈ ℝ. Suppose that for every c ∈ ℝ, for every k ∈ ℤ with k ≥ 0, x(c, k + 2) = (c · x(c, k + 1) − (n − k) · x(c, k)) / (k + 1).

Let S denote {c ∈ ℝ : x(c, n + 1) = 0}. Let k be an element of {1, 2, …, n}.

Then x(the *supremum* of S, k) = *answer to Putnam 1997 A6*(n, k).

[Lean declaration](../PutnamBench/Decade1990A.lean#L716) · `PutnamBench.putnam_1997_a6`

## `putnam_1998_a2`

Let quadrant be a property of vectors in ℝ<sup>2</sup>. Let isarc be a relation between vectors in ℝ<sup>2</sup> and vectors in ℝ<sup>2</sup>.

Suppose that for every P ∈ ℝ<sup>2</sup>, quadrant(P) if and only if (P(0) > 0 and P(1) > 0 and *distance*(0, P) = 1). Suppose that for all P, Q ∈ ℝ<sup>2</sup>, isarc(P, Q) if and only if (quadrant(P) and quadrant(Q) and P(0) > Q(0)).

Let arc be the function from ℝ<sup>2</sup> and ℝ<sup>2</sup> to sets of vectors in ℝ<sup>2</sup> defined by arc(P, Q) = {R ∈ ℝ<sup>2</sup> : quadrant(R) and P(0) > R(0) > Q(0)}. Let A and B be functions from ℝ<sup>2</sup> and ℝ<sup>2</sup> to ℝ.

Suppose that A is given by A(P, Q) = the area of {S ∈ ℝ<sup>2</sup> : there is R ∈ arc(P, Q) such that R(0) = S(0) and R(1) > S(1) > 0} for P, Q ∈ ℝ<sup>2</sup>. Suppose that B is given by B(P, Q) = the area of {S ∈ ℝ<sup>2</sup> : there is R ∈ arc(P, Q) such that R(1) = S(1) and R(0) > S(0) > 0} for P, Q ∈ ℝ<sup>2</sup>.

Then there is a function f from ℝ to ℝ, depending only on quadrant, isarc, arc, A and B, with the following property.

Let P and Q be vectors in ℝ<sup>2</sup>.

Suppose that isarc(P, Q).

Then A(P, Q) + B(P, Q) = f(*angle*(P, Q)).

[Lean declaration](../PutnamBench/Decade1990A.lean#L741) · `PutnamBench.putnam_1998_a2`

## `putnam_1998_a3`

Let f be a function from ℝ to ℝ.

Suppose that f is 3 times continuously differentiable.

Then there is a ∈ ℝ such that f(a) · f′(a) · f<sup>(2)</sup>(a) · f<sup>(3)</sup>(a) ≥ 0.

[Lean declaration](../PutnamBench/Decade1990A.lean#L760) · `PutnamBench.putnam_1998_a3`

## `putnam_1998_a4`

Let A be a sequence of lists of natural numbers.

Suppose that A(1) = the list [0]. Suppose that A(2) = the list [1]. Suppose that for every n ∈ ℕ with n > 0, A(n + 2) = A(n + 1) ++ A(n).

Then *answer to Putnam 1998 A4* equals {n ∈ ℕ : 1 ≤ n and 11 ∣ *number with digits from least significant in base*(10, the *reverse* of A(n))}.

[Lean declaration](../PutnamBench/Decade1990A.lean#L775) · `PutnamBench.putnam_1998_a4`

## `putnam_1998_a5`

Let k ∈ ℕ. Let c be a function from {0, …, k − 1} to ℝ<sup>2</sup>. Let r be a function from {0, …, k − 1} to ℝ.

Suppose that r(i) > 0 for every i ∈ {0, …, k − 1}.

Let E be a set of vectors in ℝ<sup>2</sup> with E ⊆ (the union of *open ball*(c(i), r(i)) over all i ∈ {0, …, k − 1}).

There are n ∈ ℕ and a function t from {0, …, n − 1} to {0, …, k − 1} with the following properties:
- Let i and j be elements of {0, …, n − 1}. Suppose that i ≠ j. Then *open ball*(c(t(i)), r(t(i))) ∩ *open ball*(c(t(j)), r(t(j))) = ∅.
- E ⊆ (the union of *open ball*(c(t(i)), 3 · r(t(i))) over all i ∈ {0, …, n − 1}).

[Lean declaration](../PutnamBench/Decade1990A.lean#L796) · `PutnamBench.putnam_1998_a5`

## `putnam_1998_a6`

Let A, B and C be vectors in ℝ<sup>2</sup>.

Suppose that for every element i of {0, 1}, there are a, b, c ∈ ℤ such that A(i) = a and B(i) = b and C(i) = c. Suppose that A ≠ B and A ≠ C and B ≠ C. Suppose that (*distance*(A, B) + *distance*(B, C))<sup>2</sup> < 8 · (the area of the convex hull of {A, B, C}) + 1.

For all P, Q, R ∈ ℝ<sup>2</sup>, write threesquare(P, Q, R) for the statement that *distance*(Q, P) = *distance*(Q, R) and *inner product*(ℝ, P − Q, R − Q) = 0.

At least one of the following holds:
- threesquare(A, B, C).
- threesquare(B, C, A) or threesquare(C, A, B).

[Lean declaration](../PutnamBench/Decade1990A.lean#L820) · `PutnamBench.putnam_1998_a6`

## `putnam_1999_a1`

*answer to Putnam 1999 A1* is true if and only if the following holds:
- There are polynomials f, g and h over ℝ with the following property. Let x ∈ ℝ. Then |f(x)| − |g(x)| + h(x) = (−1 if x < −1, and otherwise (3 · x + 2 if x ≤ 0, and −2 · x + 2 otherwise)).

[Lean declaration](../PutnamBench/Decade1990A.lean#L835) · `PutnamBench.putnam_1999_a1`

## `putnam_1999_a2`

Let p be a polynomial over ℝ.

Suppose that p(x) ≥ 0 for every x ∈ ℝ.

Then there are k ∈ ℕ and a function f from {0, …, k − 1} to ℝ[X] with the following properties:
- k > 0.
- p(x) = ∑<sub>0 ≤ j < k</sub> (the value of f(j) at x)<sup>2</sup> for every x ∈ ℝ.

[Lean declaration](../PutnamBench/Decade1990A.lean#L847) · `PutnamBench.putnam_1999_a2`

## `putnam_1999_a3`

Let f be the function from ℝ to ℝ defined by f(x) = 1 / (1 − 2 · x − x<sup>2</sup>). Let a be a sequence of real numbers.

Suppose that for all x ∈ ℝ sufficiently close to 0, ∑<sub>n = 0</sub><sup>N − 1</sup> a(n) · x<sup>n</sup> → f(x) as N → ∞.

Let n ∈ ℕ.

Then there is m ∈ ℕ such that a(n)<sup>2</sup> + a(n + 1)<sup>2</sup> = a(m).

[Lean declaration](../PutnamBench/Decade1990A.lean#L865) · `PutnamBench.putnam_1999_a3`

## `putnam_1999_a4`

∑<sub>m = 0</sub><sup>i − 1</sup> ∑<sub>n = 0</sub><sup>∞</sup> (m + 1)<sup>2</sup> · (n + 1) / (3<sup>m + 1</sup> · ((n + 1) · 3<sup>m + 1</sup> + (m + 1) · 3<sup>n + 1</sup>)) → *answer to Putnam 1999 A4* as i → ∞.

[Lean declaration](../PutnamBench/Decade1990A.lean#L880) · `PutnamBench.putnam_1999_a4`

## `putnam_1999_a5`

There is C ∈ ℝ with the following property.

Let p be a polynomial over ℝ.

Suppose that *degree*(p) = 1999.

Then ‖p(0)‖ ≤ C · ∫<sub>−1</sub><sup>1</sup> ‖p(x)‖ dx.

[Lean declaration](../PutnamBench/Decade1990A.lean#L889) · `PutnamBench.putnam_1999_a5`

## `putnam_1999_a6`

Let a be a function from ℤ to ℝ.

Suppose that a(1) = 1. Suppose that a(2) = 2. Suppose that a(3) = 24. Suppose that for every n ≥ 4, a(n) = (6 · a(n − 1)<sup>2</sup> · a(n − 3) − 8 · a(n − 1) · a(n − 2)<sup>2</sup>) / (a(n − 2) · a(n − 3)).

Let n ∈ ℤ with n ≥ 1.

Then there is k ∈ ℤ such that a(n) = k · n.

[Lean declaration](../PutnamBench/Decade1990A.lean#L903) · `PutnamBench.putnam_1999_a6`

## Declarations without a checked reading

- `PutnamBench.putnam_1994_a6`: no checked reading yet (Lean: elaboration error: Type mismatch)

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X and Y are *coprime*” stands for *coprime*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Taylor coefficient within* | `taylorCoeffWithin` |
| *a nonempty set* | `Set.Nonempty` |
| *a prime element* | `Prime` |
| *affine subspace* | `AffineSubspace` |
| *angle* | `InnerProductGeometry.angle` |
| *answer to Putnam 1990 A1* | `PutnamBench.putnam_1990_a1_solution` |
| *answer to Putnam 1990 A2* | `PutnamBench.putnam_1990_a2_solution` |
| *answer to Putnam 1990 A4* | `PutnamBench.putnam_1990_a4_solution` |
| *answer to Putnam 1990 A5* | `PutnamBench.putnam_1990_a5_solution` |
| *answer to Putnam 1990 A6* | `PutnamBench.putnam_1990_a6_solution` |
| *answer to Putnam 1991 A2* | `PutnamBench.putnam_1991_a2_solution` |
| *answer to Putnam 1991 A3* | `PutnamBench.putnam_1991_a3_solution` |
| *answer to Putnam 1991 A4* | `PutnamBench.putnam_1991_a4_solution` |
| *answer to Putnam 1991 A5* | `PutnamBench.putnam_1991_a5_solution` |
| *answer to Putnam 1992 A2* | `PutnamBench.putnam_1992_a2_solution` |
| *answer to Putnam 1992 A3* | `PutnamBench.putnam_1992_a3_solution` |
| *answer to Putnam 1992 A4* | `PutnamBench.putnam_1992_a4_solution` |
| *answer to Putnam 1993 A1* | `PutnamBench.putnam_1993_a1_solution` |
| *answer to Putnam 1995 A2* | `PutnamBench.putnam_1995_a2_solution` |
| *answer to Putnam 1995 A5* | `PutnamBench.putnam_1995_a5_solution` |
| *answer to Putnam 1996 A2* | `PutnamBench.putnam_1996_a2_solution` |
| *answer to Putnam 1996 A3* | `PutnamBench.putnam_1996_a3_solution` |
| *answer to Putnam 1996 A6* | `PutnamBench.putnam_1996_a6_solution` |
| *answer to Putnam 1997 A3* | `PutnamBench.putnam_1997_a3_solution` |
| *answer to Putnam 1997 A5* | `PutnamBench.putnam_1997_a5_solution` |
| *answer to Putnam 1997 A6* | `PutnamBench.putnam_1997_a6_solution` |
| *answer to Putnam 1998 A4* | `PutnamBench.putnam_1998_a4_solution` |
| *answer to Putnam 1999 A1* | `PutnamBench.putnam_1999_a1_solution` |
| *answer to Putnam 1999 A4* | `PutnamBench.putnam_1999_a4_solution` |
| *cardinality* | `Set.encard` |
| *closed ball* | `Metric.closedBall` |
| *cluster point* | `MapClusterPt` |
| *continuous* | `Continuous` |
| *coprime* | `Nat.Coprime` |
| *degree* | `Polynomial.degree` |
| *direction* | `AffineSubspace.direction` |
| *distance* | `Dist.dist` |
| *even* | `Even` |
| *filter at infinity* | `Filter.atTop` |
| *finite* | `Finite` |
| *finite dimension* | `Module.finrank` |
| *floor* | `Nat.floor` |
| *greatest* | `IsGreatest` |
| *group* | `Group` |
| *infimum* | `InfSet.sInf` |
| *inner product* | `Inner.inner` |
| *irrational* | `Irrational` |
| *length* | `List.length` |
| *number of elements* | `Set.ncard` |
| *number with digits from least significant in base* | `Nat.ofDigits` |
| *odd* | `Odd` |
| *open ball* | `Metric.ball` |
| *pairwise related by* | `List.Pairwise` |
| *reverse* | `List.reverse` |
| *sphere* | `Metric.sphere` |
| *supremum* | `SupSet.sSup` |
| *underlying set* | `SetLike.coe` |
