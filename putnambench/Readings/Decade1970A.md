# The 1970s, A problems (50 problems)

Declarations: PutnamBench/Decade1970A.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_1970_a1`

Let a and b be real numbers.

Suppose that a > 0. Suppose that b > 0.

Let f be the function from ℝ to ℝ defined by f(x) = exp(a · x) · *cos*(b · x). Let p be a sequence of real numbers.

Suppose that there is c ∈ ℝ such that c > 0 and (∑<sub>n = 0</sub><sup>∞</sup> p(n) · x<sup>n</sup> = f(x) for every x ∈ *open ball*(0, c)).

Let S denote {n ∈ ℕ : p(n) = 0}.

Then S = ∅ or (S is not *a finite set*).

[Lean declaration](../PutnamBench/Decade1970A.lean#L26) · `PutnamBench.putnam_1970_a1`

## `putnam_1970_a2`

Let A, B, C, D, E, F and G be real numbers.

Suppose that B<sup>2</sup> − 4 · A · C < 0.

Then there is δ ∈ ℝ with the following properties:
- δ > 0.
- There are no x, y ∈ ℝ such that (0 < x<sup>2</sup> + y<sup>2</sup> < δ<sup>2</sup>) and A · x<sup>2</sup> + B · x · y + C · y<sup>2</sup> + D · x<sup>3</sup> + E · x<sup>2</sup> · y + F · x · y<sup>2</sup> + G · y<sup>3</sup> = 0.

[Lean declaration](../PutnamBench/Decade1970A.lean#L47) · `PutnamBench.putnam_1970_a2`

## `putnam_1970_a3`

Let L be a sequence of natural numbers.

Suppose that for every n ∈ ℕ, the digits of n in base 10 from right to left has length at least L(n) and ((the digits of n in base 10 from right to left)[k]<sub>0</sub> = (the digits of n in base 10 from right to left)[0]<sub>0</sub> for every k < L(n)) and (if L(n) ≠ the *length* of (the digits of n in base 10 from right to left), then (the digits of n in base 10 from right to left)[L(n)]<sub>0</sub> ≠ (the digits of n in base 10 from right to left)[0]<sub>0</sub>).

All of the following hold:
- There is n ∈ ℕ such that (the digits of (n<sup>2</sup>) in base 10 from right to left)[0]<sub>0</sub> ≠ 0 and L(n<sup>2</sup>) = (*answer to Putnam 1970 A3*)<sub>1</sub>.
- Let n ∈ ℕ. Suppose that (the digits of (n<sup>2</sup>) in base 10 from right to left)[0]<sub>0</sub> ≠ 0. Then L(n<sup>2</sup>) ≤ (*answer to Putnam 1970 A3*)<sub>1</sub>.
- There is m ∈ ℕ such that m<sup>2</sup> = (*answer to Putnam 1970 A3*)<sub>2</sub>.
- L((*answer to Putnam 1970 A3*)<sub>2</sub>) = (*answer to Putnam 1970 A3*)<sub>1</sub>.
- (the digits of (*answer to Putnam 1970 A3*)<sub>2</sub> in base 10 from right to left)[0]<sub>0</sub> ≠ 0.
- Let n ∈ ℕ. Suppose that (the digits of (n<sup>2</sup>) in base 10 from right to left)[0]<sub>0</sub> ≠ 0 and L(n<sup>2</sup>) = (*answer to Putnam 1970 A3*)<sub>1</sub>. Then n<sup>2</sup> ≥ (*answer to Putnam 1970 A3*)<sub>2</sub>.

[Lean declaration](../PutnamBench/Decade1970A.lean#L69) · `PutnamBench.putnam_1970_a3`

## `putnam_1970_a4`

Let x be a sequence of real numbers.

Suppose that x(n + 2) − x(n) → 0 as n → ∞.

Then (x(n + 1) − x(n)) / (n + 1) → 0 as n → ∞.

[Lean declaration](../PutnamBench/Decade1970A.lean#L89) · `PutnamBench.putnam_1970_a4`

## `putnam_1971_a1`

Let S be a set of tuples in ℤ × ℤ × ℤ.

Suppose that S has exactly 9 elements.

Let L be the function from (ℤ × ℤ × ℤ) × ℤ × ℤ × ℤ to sets of tuples in ℝ × ℝ × ℝ defined by L(p) = ((the set of tuples q in ℝ × ℝ × ℝ such that there is t ∈ ℝ with 0 < t < 1 such that (t · a + (1 − t) · d, t · b + (1 − t) · e, t · c + (1 − t) · f) = q), where p = ((a, b, c), d, e, f)).

Then there are x, y, z ∈ ℤ, a tuple P in ℤ × ℤ × ℤ and a tuple Q in ℤ × ℤ × ℤ such that P, Q ∈ S and P ≠ Q and ((x : ℝ), (y : ℝ), (z : ℝ)) ∈ L((P, Q)).

[Lean declaration](../PutnamBench/Decade1970A.lean#L105) · `PutnamBench.putnam_1971_a1`

## `putnam_1971_a2`

Let P be a polynomial over ℝ.

All of the following hold if and only if P ∈ *answer to Putnam 1971 A2*:
- P(0) = 0.
- P(x<sup>2</sup> + 1) = P(x)<sup>2</sup> + 1 for every x ∈ ℝ.

[Lean declaration](../PutnamBench/Decade1970A.lean#L121) · `PutnamBench.putnam_1971_a2`

## `putnam_1971_a3`

Let a, b and c be pairs in ℝ × ℝ. Let R ∈ ℝ.

Suppose that a<sub>1</sub> = *nearest integer*(a<sub>1</sub>) and a<sub>2</sub> = *nearest integer*(a<sub>2</sub>) and b<sub>1</sub> = *nearest integer*(b<sub>1</sub>) and b<sub>2</sub> = *nearest integer*(b<sub>2</sub>) and c<sub>1</sub> = *nearest integer*(c<sub>1</sub>) and c<sub>2</sub> = *nearest integer*(c<sub>2</sub>). Suppose that a ≠ b and a ≠ c and b ≠ c. Suppose that R > 0. Suppose that there is a pair C in ℝ × ℝ such that √((a<sub>1</sub> − C<sub>1</sub>)<sup>2</sup> + (a<sub>2</sub> − C<sub>2</sub>)<sup>2</sup>) = R and √((b<sub>1</sub> − C<sub>1</sub>)<sup>2</sup> + (b<sub>2</sub> − C<sub>2</sub>)<sup>2</sup>) = R and √((c<sub>1</sub> − C<sub>1</sub>)<sup>2</sup> + (c<sub>2</sub> − C<sub>2</sub>)<sup>2</sup>) = R.

Then √((a<sub>1</sub> − b<sub>1</sub>)<sup>2</sup> + (a<sub>2</sub> − b<sub>2</sub>)<sup>2</sup>) · √((a<sub>1</sub> − c<sub>1</sub>)<sup>2</sup> + (a<sub>2</sub> − c<sub>2</sub>)<sup>2</sup>) · √((b<sub>1</sub> − c<sub>1</sub>)<sup>2</sup> + (b<sub>2</sub> − c<sub>2</sub>)<sup>2</sup>) ≥ 2 · R.

[Lean declaration](../PutnamBench/Decade1970A.lean#L140) · `PutnamBench.putnam_1971_a3`

## `putnam_1971_a5`

Let a and b be integers.

Suppose that a, b > 0 and a > b.

For all x, y ∈ ℤ, let pab(x, y) be the statement that {s ∈ ℕ : there are no m, n ∈ ℕ such that m · x + n · y = s} has exactly 35 elements and there are no m, n ∈ ℕ such that m · x + n · y = 58.

pab(a, b) if and only if the following holds:
- a = (*answer to Putnam 1971 A5*)<sub>1</sub> and b = (*answer to Putnam 1971 A5*)<sub>2</sub>.

[Lean declaration](../PutnamBench/Decade1970A.lean#L165) · `PutnamBench.putnam_1971_a5`

## `putnam_1971_a6`

Let c ∈ ℝ.

Suppose that for every n ∈ ℤ with n > 0, there is m ∈ ℤ such that in ℝ, n<sup>c</sup> = m.

Then there is m ∈ ℤ such that m ≥ 0 and c = m.

[Lean declaration](../PutnamBench/Decade1970A.lean#L182) · `PutnamBench.putnam_1971_a6`

## `putnam_1972_a1`

Let n ∈ ℕ with n > 0. For all n1, n2, n3, n4 ∈ ℤ, let fourAP(n1, n2, n3, n4) be the statement that n4 − n3 = n3 − n2 and n3 − n2 = n2 − n1.

Then there is no r ∈ ℕ such that r > 0 and r + 3 ≤ n and fourAP((n choose r), (n choose r + 1), (n choose r + 2), (n choose r + 3)).

[Lean declaration](../PutnamBench/Decade1970A.lean#L196) · `PutnamBench.putnam_1972_a1`

## `putnam_1972_a2`

All of the following hold:
- Let S be a type in universe u_1. Let ∗ be a binary operation on S. Suppose that for all elements x and y of S, x ∗ (x ∗ y) = y and (y ∗ x) ∗ x = y. Let x and y be elements of S. Then x ∗ y = y ∗ x.
- There are a type S in universe u_2 and a binary operation ∗ on S with the following properties:
  - Let t and y be elements of S. Then t ∗ (t ∗ y) = y and (y ∗ t) ∗ t = y.
  - It is not the case that for all elements t, y and z of S, t ∗ (y ∗ z) = (t ∗ y) ∗ z.

[Lean declaration](../PutnamBench/Decade1970A.lean#L208) · `PutnamBench.putnam_1972_a2`

## `putnam_1972_a3`

Let climit_exists be a property of sequences of real numbers. Let supercontinuous be a property of functions from ℝ to ℝ.

Suppose that for every sequence x of real numbers, climit_exists(x) if and only if (there is C ∈ ℝ such that (∑<sub>i = 0</sub><sup>n − 1</sup> x(i)) / n → C as n → ∞). Suppose that for every function f from ℝ to ℝ, supercontinuous(f) if and only if (for every sequence x of real numbers, if (x(i) ∈ [0, 1] for every i ∈ ℕ) and if climit_exists(x), then climit_exists((i ↦ f(x(i))))).

Then *answer to Putnam 1972 A3* equals the set of functions f from ℝ to ℝ such that supercontinuous(f).

[Lean declaration](../PutnamBench/Decade1970A.lean#L222) · `PutnamBench.putnam_1972_a3`

## `putnam_1972_a5`

Let n ∈ ℕ with n > 1.

Then (n : ℤ) ∤ 2<sup>n</sup> − 1.

[Lean declaration](../PutnamBench/Decade1970A.lean#L237) · `PutnamBench.putnam_1972_a5`

## `putnam_1972_a6`

Let f be a function from ℝ to ℝ. Let n ∈ ℤ with n ≥ 0.

Suppose that f is *integrable on* [0, 1] with respect to *volume*. Suppose that for every i ∈ ℤ with 0 ≤ i ≤ n − 1, ∫<sub>x ∈ [0, 1]</sub> x<sup>i</sup> · f(x) dx = 0. Suppose that ∫<sub>x ∈ [0, 1]</sub> x<sup>n</sup> · f(x) dx = 1.

Then there is a set S of real numbers with the following properties:
- S ⊆ [0, 1].
- S is *a measurable set*.
- vol(S) > 0.
- |f(x)| ≥ 2<sup>n</sup> · (n + 1) for every x ∈ S.

[Lean declaration](../PutnamBench/Decade1970A.lean#L254) · `PutnamBench.putnam_1972_a6`

## `putnam_1973_a1`

Let A, B, C, X, Y and Z be vectors in ℝ<sup>2</sup>.

Suppose that the points of {A, B, C} are not collinear. Suppose that X is in the segment from B to C. Suppose that Y is in the segment from C to A. Suppose that Z is in the segment from A to B.

All of the following hold:
- Suppose that *distance*(B, X) ≤ *distance*(X, C) and *distance*(C, Y) ≤ *distance*(Y, A) and *distance*(A, Z) ≤ *distance*(Z, B). Then vol(the convex hull of {X, Y, Z}) ≥ (1 / 4) · vol(the convex hull of {A, B, C}).
- the *infimum* of {vol(the convex hull of {A, Z, Y}), vol(the convex hull of {B, X, Z}), vol(the convex hull of {C, Y, X})} ≤ vol(the convex hull of {X, Y, Z}).

[Lean declaration](../PutnamBench/Decade1970A.lean#L276) · `PutnamBench.putnam_1973_a1`

## `putnam_1973_a2`

Let L be a list of real numbers.

Suppose that the *length* of L is 8 and for every i ∈ {0, …, (the *length* of L) − 1}, L[i] = 1 or L[i] = −1.

Let pluses ∈ ℕ be the *number of elements* of {i ∈ {0, …, (the *length* of L) − 1} : L[i] = 1}. Let S be the sequence of real numbers defined by S(n) = ∑<sub>1 ≤ i ≤ n</sub> L[i mod 8] / i.

All of the following hold:
- Suppose that pluses = 4. Then there is l ∈ ℝ such that S(m) → l as m → ∞.
- *answer to Putnam 1973 A2* is true if and only if the following holds:
  - Suppose that there is l ∈ ℝ such that S(m) → l as m → ∞. Then pluses = 4.

[Lean declaration](../PutnamBench/Decade1970A.lean#L299) · `PutnamBench.putnam_1973_a2`

## `putnam_1973_a3`

Let b be the function from ℤ to ℝ defined by b(n) = the *infimum* of {r ∈ ℝ : there is k ∈ ℤ such that k > 0 and k + n / k = r}. Let n ∈ ℤ with n > 0.

Then *floor*(b(n)) = *floor*(√(4 · n + 1)).

[Lean declaration](../PutnamBench/Decade1970A.lean#L316) · `PutnamBench.putnam_1973_a3`

## `putnam_1973_a4`

Let f be the function from ℝ to ℝ defined by f(x) = 2<sup>x</sup> − 1 − x<sup>2</sup>.

Then *answer to Putnam 1973 A4* = the *number of elements* of {x ∈ ℝ : f(x) = 0}.

[Lean declaration](../PutnamBench/Decade1970A.lean#L330) · `PutnamBench.putnam_1973_a4`

## `putnam_1973_a6`

Let nint be the sequence of functions from ({0, …, 6} → (ℝ × ℝ)) to ℕ defined by nint(n, lines) = the *number of elements* of (the set of pairs p in ℝ × ℝ such that there is exactly one set S of elements of {0, …, 6} such that the *number of elements* of S = n and p ∈ (the intersection of (the set of pairs pts in ℝ × ℝ such that pts<sub>2</sub> = lines(i)<sub>1</sub> · pts<sub>1</sub> + lines(i)<sub>2</sub>) over all i ∈ S)).

Then there is no function lines from {0, …, 6} to ℝ × ℝ such that (for all i, j ∈ {0, …, 6}, if i ≠ j, then lines(i) ≠ lines(j)) and nint(3, lines) ≥ 6 and nint(2, lines) ≥ 4.

[Lean declaration](../PutnamBench/Decade1970A.lean#L343) · `PutnamBench.putnam_1973_a6`

## `putnam_1974_a1`

Call a set S of integers conspiratorial if (for all a, b, c ∈ S, (a, b, c > 0) and (if (a ≠ b and b ≠ c and a ≠ c), then *gcd*(a, b) > 1 or *gcd*(b, c) > 1 or *gcd*(a, c) > 1)).

Then *answer to Putnam 1974 A1* is the greatest *extended natural number* k for which there is a set S of integers such that S ⊆ {1, 2, …, 16} and S is conspiratorial and the *cardinality* of S = k.

[Lean declaration](../PutnamBench/Decade1970A.lean#L357) · `PutnamBench.putnam_1974_a1`

## `putnam_1974_a3`

Suppose that for every p ∈ ℕ, if (p is *prime* and p > 2), then (there are m, n ∈ ℤ such that p = m<sup>2</sup> + n<sup>2</sup>) if and only if p ≡ 1 (mod 4).

Let p ∈ ℕ.

All of the following hold:
- All of the following hold if and only if p ∈ (*answer to Putnam 1974 A3*)<sub>1</sub>:
  - p is *prime*.
  - p > 2.
  - There are x, y ∈ ℤ such that p = x<sup>2</sup> + 16 · y<sup>2</sup>.
- All of the following hold if and only if p ∈ (*answer to Putnam 1974 A3*)<sub>2</sub>:
  - p is *prime*.
  - p > 2.
  - There are x, y ∈ ℤ such that p = 4 · x<sup>2</sup> + 4 · x · y + 5 · y<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade1970A.lean#L370) · `PutnamBench.putnam_1974_a3`

## `putnam_1974_a4`

Let n ∈ ℕ with 0 < n.

Then (1 / 2<sup>(n − 1)₊</sup>) · (∑<sub>0 ≤ k ≤ *floor*(⌊n / 2⌋)</sub> (n − 2 · k)₊ · (n choose k)) = *answer to Putnam 1974 A4*(n).

[Lean declaration](../PutnamBench/Decade1970A.lean#L384) · `PutnamBench.putnam_1974_a4`

## `putnam_1974_a6`

For every polynomial f over ℤ, write hdivnallx(f) for the statement that f is *monic* and (10<sup>6</sup> ∣ f(x) for every x ∈ ℤ).

Then *answer to Putnam 1974 A6* equals the *infimum* of {d ∈ ℕ : there is a polynomial f over ℤ such that hdivnallx(f) and d = the *natural degree* of f}.

[Lean declaration](../PutnamBench/Decade1970A.lean#L399) · `PutnamBench.putnam_1974_a6`

## `putnam_1975_a1`

Let nab and nxy be properties of tuples in ℤ × ℤ × ℤ.

Suppose that for every tuple (n, a, b) in ℤ × ℤ × ℤ, nab((n, a, b)) is the statement that in ℚ, n = (a<sup>2</sup> + a) / 2 + (b<sup>2</sup> + b) / 2. Suppose that for every tuple (n, a, b) in ℤ × ℤ × ℤ, nxy((n, a, b)) is the statement that 4 · n + 1 = a<sup>2</sup> + b<sup>2</sup>.

All of the following hold:
- Let n, a and b be integers. Suppose that nab((n, a, b)). Then nxy((n, (*answer to Putnam 1975 A1*)<sub>1</sub>((a, b)), (*answer to Putnam 1975 A1*)<sub>2</sub>((a, b)))).
- Let n ∈ ℤ. Suppose that there are x, y ∈ ℤ such that nxy((n, x, y)). Then there are a, b ∈ ℤ such that nab((n, a, b)).

[Lean declaration](../PutnamBench/Decade1970A.lean#L415) · `PutnamBench.putnam_1975_a1`

## `putnam_1975_a2`

Let b and c be real numbers.

The following holds if and only if (b, c) is *an answer to Putnam 1975 A2*:
- Let z ∈ ℂ. Suppose that (the value of (X<sup>2</sup> + b · X + c) at z) = 0. Then ‖z‖ < 1.

[Lean declaration](../PutnamBench/Decade1970A.lean#L429) · `PutnamBench.putnam_1975_a2`

## `putnam_1975_a3`

Let a, b and c be real numbers.

Suppose that 0 < a < b and b < c.

Let P be a property of tuples in ℝ × ℝ × ℝ. Let f be a function from ℝ × ℝ × ℝ to ℝ.

Suppose that for every tuple (x, y, z) in ℝ × ℝ × ℝ, P((x, y, z)) is the statement that x, y, z ≥ 0 and x<sup>b</sup> + y<sup>b</sup> + z<sup>b</sup> = 1. Suppose that f is given by f((x, y, z)) = x<sup>a</sup> + y<sup>b</sup> + z<sup>c</sup> for a tuple (x, y, z) in ℝ × ℝ × ℝ.

All of the following hold:
- All of the following hold:
  - P((*answer to Putnam 1975 A3*)<sub>1</sub>((a, b, c))).
  - Let x, y and z be real numbers. Suppose that P((x, y, z)). Then f((x, y, z)) ≤ f((*answer to Putnam 1975 A3*)<sub>1</sub>((a, b, c))).
- P((*answer to Putnam 1975 A3*)<sub>2</sub>((a, b, c))).
- Let x, y and z be real numbers. Suppose that P((x, y, z)). Then f((x, y, z)) ≥ f((*answer to Putnam 1975 A3*)<sub>2</sub>((a, b, c))).

[Lean declaration](../PutnamBench/Decade1970A.lean#L448) · `PutnamBench.putnam_1975_a3`

## `putnam_1975_a4`

Let m ∈ ℕ.

Suppose that m is *odd* and m > 1.

Let θ ∈ ℂ be e<sup>2 · π · i / (2 · m)</sup>.

Then 1 / (1 − θ) = *evaluation at*(θ)(*sequence of polynomials with integer coefficients answering Putnam 1975 A4*(m)).

[Lean declaration](../PutnamBench/Decade1970A.lean#L471) · `PutnamBench.putnam_1975_a4`

## `putnam_1975_a5`

Let I be a *possibly empty bounded closed interval* of real numbers. Let f, y₁ and y₂ be functions from ℝ to ℝ.

Suppose that f is *continuous*. Suppose that y₁ is 2 times continuously differentiable and y₂ is 2 times continuously differentiable. Suppose that y₁<sup>(2)</sup>(x) = f(x) · y₁(x) for every x ∈ ℝ. Suppose that y₂<sup>(2)</sup>(x) = f(x) · y₂(x) for every x ∈ ℝ. Suppose that for all c1, c2 ∈ ℝ, if (c1 · y₁(x) + c2 · y₂(x) = 0 for every x ∈ ℝ), then c1 = 0 and c2 = 0. Suppose that for every x ∈ I, y₁(x) > 0 and y₂(x) > 0.

Then there is c ∈ ℝ with the following properties:
- c > 0.
- Let z = (x ↦ c · √(y₁(x) · y₂(x))). Let x ∈ I. Then z<sup>(2)</sup>(x) + 1 / z(x)<sup>3</sup> = f(x) · z(x).

[Lean declaration](../PutnamBench/Decade1970A.lean#L492) · `PutnamBench.putnam_1975_a5`

## `putnam_1976_a2`

Let P and Q be polynomials in 2 variables over ℤ. Let K = *substitution of*(the vector (P, Q)).

Suppose that P = X<sub>0</sub><sup>2</sup> · X<sub>1</sub> + X<sub>0</sub> · X<sub>1</sub><sup>2</sup>. Suppose that Q = X<sub>0</sub><sup>2</sup> + X<sub>0</sub> · X<sub>1</sub> + X<sub>1</sub><sup>2</sup>.

Let F and G be sequences of polynomials in 2 variables over ℤ.

Suppose that F(n) = (X<sub>0</sub> + X<sub>1</sub>)<sup>n</sup> − X<sub>0</sub><sup>n</sup> − X<sub>1</sub><sup>n</sup> for every n ∈ ℕ. Suppose that G(n) = (X<sub>0</sub> + X<sub>1</sub>)<sup>n</sup> + X<sub>0</sub><sup>n</sup> + X<sub>1</sub><sup>n</sup> for every n ∈ ℕ.

Let n ∈ ℕ with 0 < n.

There is a polynomial A in 2 variables over ℤ with the following property. F(n) = K(A) or G(n) = K(A).

[Lean declaration](../PutnamBench/Decade1970A.lean#L519) · `PutnamBench.putnam_1976_a2`

## `putnam_1976_a3`

*answer to Putnam 1976 A3* equals the set of tuples (t, r, q, s) in ℕ × ℕ × ℕ × ℕ such that t is *prime* and q is *prime* and r, s > 1 and |(t : ℤ)<sup>r</sup> − q<sup>s</sup>| = 1.

[Lean declaration](../PutnamBench/Decade1970A.lean#L538) · `PutnamBench.putnam_1976_a3`

## `putnam_1976_a4`

Let a, b, c and d be integers. Let r ∈ ℝ. Let P and Q be polynomials over ℚ.

Suppose that P = X<sup>3</sup> + a · X<sup>2</sup> + b · X − 1 and P(r) = 0 and P is *irreducible*. Suppose that Q = X<sup>3</sup> + c · X<sup>2</sup> + d · X + 1 and Q(r + 1) = 0.

Then there is s ∈ ℝ with the following properties:
- P(s) = 0.
- s = (*answer to Putnam 1976 A4*)<sub>1</sub>(r) or s = (*answer to Putnam 1976 A4*)<sub>2</sub>(r).

[Lean declaration](../PutnamBench/Decade1970A.lean#L553) · `PutnamBench.putnam_1976_a4`

## `putnam_1976_a6`

Let f be a function from ℝ to ℝ.

Suppose that f is 2 times continuously differentiable. Suppose that |f(x)| ≤ 1 for every x ∈ ℝ. Suppose that f(0)<sup>2</sup> + f′(0)<sup>2</sup> = 4.

Then there is y ∈ ℝ such that f(y) + f<sup>(2)</sup>(y) = 0.

[Lean declaration](../PutnamBench/Decade1970A.lean#L571) · `PutnamBench.putnam_1976_a6`

## `putnam_1977_a1`

Let y be the function from ℝ to ℝ defined by y(x) = 2 · x<sup>4</sup> + 7 · x<sup>3</sup> + 3 · x − 5. Let S be a finite set of real numbers.

Suppose that #S = 4. Suppose that the points of (the set of functions P from {0, 1} to ℝ such that P(0) ∈ S and P(1) = y(P(0))) are collinear.

Then (the sum of x over all x ∈ S) / 4 = *answer to Putnam 1977 A1*.

[Lean declaration](../PutnamBench/Decade1970A.lean#L588) · `PutnamBench.putnam_1977_a1`

## `putnam_1977_a2`

Let a, b, c and d be real numbers.

Suppose that a ≠ 0. Suppose that b ≠ 0. Suppose that c ≠ 0. Suppose that d ≠ 0.

the quadruple (a, b, c, d) is *an answer to Putnam 1977 A2* if and only if the following holds:
- a + b + c = d and 1 / a + 1 / b + 1 / c = 1 / d.

[Lean declaration](../PutnamBench/Decade1970A.lean#L604) · `PutnamBench.putnam_1977_a2`

## `putnam_1977_a3`

Let f, g and h be functions from ℝ to ℝ.

Suppose that f(x) = (h(x + 1) + h(x − 1)) / 2 for every x ∈ ℝ. Suppose that g(x) = (h(x + 4) + h(x − 4)) / 2 for every x ∈ ℝ.

Then h = *answer to Putnam 1977 A3*(f, g).

[Lean declaration](../PutnamBench/Decade1970A.lean#L619) · `PutnamBench.putnam_1977_a3`

## `putnam_1977_a4`

Let x ∈ ℝ with 0 < x < 1.

Then *evaluation of rational function*(*identity homomorphism*(ℝ), x, *rational function answering Putnam 1977 A4*) = ∑<sub>n = 0</sub><sup>∞</sup> x<sup>2<sup>n</sup></sup> / (1 − x<sup>2<sup>n + 1</sup></sup>).

[Lean declaration](../PutnamBench/Decade1970A.lean#L633) · `PutnamBench.putnam_1977_a4`

## `putnam_1977_a5`

Let p, m and n be natural numbers.

Suppose that p is *prime*. Suppose that m ≥ n.

Then (p · m choose p · n) ≡ (m choose n) (mod p).

[Lean declaration](../PutnamBench/Decade1970A.lean#L646) · `PutnamBench.putnam_1977_a5`

## `putnam_1977_a6`

Let X be a set of pairs in ℝ × ℝ equal to *Cartesian product*([0, 1], [0, 1]). Let room be the function from ℝ × ℝ to ℝ defined by room(p) = (min(min(a, 1 − a), min(b, 1 − b)), where p = (a, b)).

The following holds if and only if *answer to Putnam 1977 A6* is true:
- Let f be a function from ℝ × ℝ to ℝ. Suppose that f is *continuous*. Suppose that ∫<sub>P<sub>1</sub> − room(P)</sub><sup>P<sub>1</sub> + room(P)</sup> ∫<sub>P<sub>2</sub> − room(P)</sub><sup>P<sub>2</sub> + room(P)</sup> f((x, y)) dy dx = 0 for every P ∈ X. Let P ∈ X. Then f(P) = 0.

[Lean declaration](../PutnamBench/Decade1970A.lean#L663) · `PutnamBench.putnam_1977_a6`

## `putnam_1978_a1`

Let S and T be sets of integers.

Suppose that S = {k ∈ ℤ : there is j ∈ ℤ such that 0 ≤ j ≤ 33 and k = 3 · j + 1}. Suppose that T ⊆ S and T has exactly 20 elements.

Then there is m ∈ ℤ with the following properties:
- m ∈ T.
- There is n ∈ T such that m ≠ n and m + n = 104.

[Lean declaration](../PutnamBench/Decade1970A.lean#L678) · `PutnamBench.putnam_1978_a1`

## `putnam_1978_a2`

Let n ∈ ℕ with n > 0. Let a and b be real numbers.

Suppose that a ≠ b.

Let c be a function from {0, …, n − 1} to ℝ. Let A be a matrix of size n × n over ℝ.

Suppose that A is given by A(i, j) = (a if i < j, and otherwise (b if i > j, and c(i) otherwise)) for i, j ∈ {0, …, n − 1}.

Let p be the function from ℝ to ℝ defined by p(x) = ∏<sub>0 ≤ i < n</sub> (c(i) − x).

Then the *determinant* of A = (b · p(a) − a · p(b)) / (b − a).

[Lean declaration](../PutnamBench/Decade1970A.lean#L698) · `PutnamBench.putnam_1978_a2`

## `putnam_1978_a3`

Let p be a polynomial over ℝ equal to 2 · (X<sup>6</sup> + 1) + 4 · (X<sup>5</sup> + X) + 3 · (X<sup>4</sup> + X<sup>2</sup>) + 5 · X<sup>3</sup>. Let I be the sequence of real numbers defined by I(k) = ∫<sub>x ∈ (0, ∞)</sub> x<sup>k</sup> / p(x) dx.

Then I(*answer to Putnam 1978 A3*) is the least y ∈ ℝ for which there is k ∈ ℕ with 0 < k < 5 such that I(k) = y.

[Lean declaration](../PutnamBench/Decade1970A.lean#L721) · `PutnamBench.putnam_1978_a3`

## `putnam_1978_a4`

Let bypass be a function assigning to each type S that is *a set with a multiplication*, a proposition.

Suppose that for every type S and every binary operation ∗ on S, bypass(S, ∗) is the statement that for all elements a, b, c and d of S, (a ∗ b) ∗ (c ∗ d) = a ∗ d.

All of the following hold:
- Let S be a type. Let ∗ be a binary operation on S. Suppose that bypass(S). Let a, b and c be elements of S. Suppose that a ∗ b = c. All of the following hold:
  - c ∗ c = c.
  - a ∗ d = c ∗ d for every element d of S.
- There are a type S, a binary operation ∗ on S and a proof t that S is finite with the following properties:
  - bypass(S).
  - a ∗ a = a for every element a of S.
  - There are elements a and b of S such that a ∗ b = a and a ≠ b.
  - There are elements a and b of S such that a ∗ b ≠ a.

[Lean declaration](../PutnamBench/Decade1970A.lean#L737) · `PutnamBench.putnam_1978_a4`

## `putnam_1978_a5`

Let n ∈ ℕ with n > 0. Let a be a function from {0, …, n − 1} to ℝ.

Suppose that for every i ∈ {0, …, n − 1}, 0 < a(i) < π.

Let μ ∈ ℝ be ∑<sub>0 ≤ i < n</sub> a(i) / n.

Then ∏<sub>0 ≤ i < n</sub> (*sin*(a(i)) / a(i)) ≤ (*sin*(μ) / μ)<sup>n</sup>.

[Lean declaration](../PutnamBench/Decade1970A.lean#L755) · `PutnamBench.putnam_1978_a5`

## `putnam_1978_a6`

Let S be a finite set of vectors in ℝ<sup>2</sup>. Let n ∈ ℕ be #S.

Suppose that n > 0.

Then in ℝ, the *number of elements* of (the set of sets pair of vectors in ℝ<sup>2</sup> such that there are P, Q ∈ S such that pair = {P, Q} and *distance*(P, Q) = 1) < 2 · n<sup>(3 : ℝ) / 2</sup>.

[Lean declaration](../PutnamBench/Decade1970A.lean#L774) · `PutnamBench.putnam_1978_a6`

## `putnam_1979_a1`

For every *finite multiset* a over ℕ, let P(a) be the statement that *number of elements with multiplicity*(a) > 0 and (i > 0 for every i ∈ a) and *sum of the elements*(a) = 1979.

All of the following hold:
- P(*answer to Putnam 1979 A1*).
- Let a be a *finite multiset* over ℕ. Suppose that P(a). Then *product of the elements*(*answer to Putnam 1979 A1*) ≥ *product of the elements*(a).

[Lean declaration](../PutnamBench/Decade1970A.lean#L789) · `PutnamBench.putnam_1979_a1`

## `putnam_1979_a2`

Let k ∈ ℝ.

The following holds if and only if k is *an answer to Putnam 1979 A2*:
- There is a function f from ℝ to ℝ with the following properties:
  - f is *continuous*.
  - f(f(x)) = k · x<sup>9</sup> for every x ∈ ℝ.

[Lean declaration](../PutnamBench/Decade1970A.lean#L800) · `PutnamBench.putnam_1979_a2`

## `putnam_1979_a3`

Let x be a sequence of real numbers.

Suppose that for every n ∈ ℕ, x(n) ≠ 0 and (if n ≥ 3, then x(n) = x((n − 2)₊) · x((n − 1)₊) / (2 · x((n − 2)₊) − x((n − 1)₊))).

The following holds if and only if (x(1), x(2)) is *an answer to Putnam 1979 A3*:
- Let m ∈ ℕ. There is n ∈ ℕ with the following properties:
  - n > m.
  - There is a ∈ ℤ such that a = x(n).

[Lean declaration](../PutnamBench/Decade1970A.lean#L811) · `PutnamBench.putnam_1979_a3`

## `putnam_1979_a4`

For every pair (R, B) in (finite sets of functions from {0, 1} to ℝ) × (finite sets of functions from {0, 1} to ℝ), write A((R, B)) for the statement that #R = #B and R ∩ B = ∅ and for every finite set u of functions from {0, 1} to ℝ, if u ⊆ R ∪ B and if #u = 3, then the points of (the *underlying set* of u) are not collinear. Let w be the function from ({0, 1} → ℝ) × ({0, 1} → ℝ), ℝ and {0, 1} to ℝ defined by w(p) = ((x ↦ (i ↦ x · P(i) + (1 − x) · Q(i))), where p = (P, Q)).

*answer to Putnam 1979 A4* is true if and only if the following holds:
- Let R and B be finite sets of functions from {0, 1} to ℝ. Suppose that A((R, B)). Then there is a finite set v of pairs in ({0, 1} → ℝ) × ({0, 1} → ℝ) with the following properties:
  - Let L ∈ v. Let M ∈ v. Suppose that L ≠ M. Let x ∈ [0, 1]. Let y ∈ [0, 1]. Then √((w((L<sub>1</sub>, L<sub>2</sub>), x, 0) − w((M<sub>1</sub>, M<sub>2</sub>), y, 0))<sup>2</sup> + (w((L<sub>1</sub>, L<sub>2</sub>), x, 1) − w((M<sub>1</sub>, M<sub>2</sub>), y, 1))<sup>2</sup>) ≠ 0.
  - #v = #R.
  - Let L ∈ v. Then L<sub>1</sub> ∈ R and L<sub>2</sub> ∈ B.

[Lean declaration](../PutnamBench/Decade1970A.lean#L833) · `PutnamBench.putnam_1979_a4`

## `putnam_1979_a5`

Let S be the function from ℝ and ℕ to ℤ defined by S(x, n) = ⌊n · x⌋. For every x ∈ ℝ, let P(x) be the statement that x<sup>3</sup> − 10 · x<sup>2</sup> + 29 · x − 25 = 0.

There are α, β ∈ ℝ with the following properties:
- α ≠ β.
- P(α).
- P(β).
- Let n ∈ ℕ. There is m ∈ ℤ with the following properties:
  - m > n.
  - There are c, d ∈ ℕ such that S(α, c) = m and S(β, d) = m.

[Lean declaration](../PutnamBench/Decade1970A.lean#L856) · `PutnamBench.putnam_1979_a5`

## `putnam_1979_a6`

Let n ∈ ℕ. Let K = {0, 1, …, n − 1}. Let p be a sequence of real numbers.

Suppose that p(i) ∈ [0, 1] for every i ∈ K.

Then there is x ∈ ℝ with the following properties:
- x ∈ [0, 1].
- x ≠ p(i) for every i ∈ K.
- (the sum of (1 / |x − p(i)|) over all i ∈ K) ≤ 8 · n · (the sum of (1 / (2 · (i : ℝ) + 1)) over all i ∈ K).

[Lean declaration](../PutnamBench/Decade1970A.lean#L872) · `PutnamBench.putnam_1979_a6`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *integrable on* Y with respect to Z” stands for *integrable on*(X, Y, Z). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Cartesian product* | `Set.prod` |
| *a finite set* | `Set.Finite` |
| *a measurable set* | `MeasurableSet` |
| *a set with a multiplication* | `Mul` |
| *an answer to Putnam 1975 A2* | `PutnamBench.putnam_1975_a2_solution` |
| *an answer to Putnam 1977 A2* | `PutnamBench.putnam_1977_a2_solution` |
| *an answer to Putnam 1979 A2* | `PutnamBench.putnam_1979_a2_solution` |
| *an answer to Putnam 1979 A3* | `PutnamBench.putnam_1979_a3_solution` |
| *answer to Putnam 1970 A3* | `PutnamBench.putnam_1970_a3_solution` |
| *answer to Putnam 1971 A2* | `PutnamBench.putnam_1971_a2_solution` |
| *answer to Putnam 1971 A5* | `PutnamBench.putnam_1971_a5_solution` |
| *answer to Putnam 1972 A3* | `PutnamBench.putnam_1972_a3_solution` |
| *answer to Putnam 1973 A2* | `PutnamBench.putnam_1973_a2_solution` |
| *answer to Putnam 1973 A4* | `PutnamBench.putnam_1973_a4_solution` |
| *answer to Putnam 1974 A1* | `PutnamBench.putnam_1974_a1_solution` |
| *answer to Putnam 1974 A3* | `PutnamBench.putnam_1974_a3_solution` |
| *answer to Putnam 1974 A4* | `PutnamBench.putnam_1974_a4_solution` |
| *answer to Putnam 1974 A6* | `PutnamBench.putnam_1974_a6_solution` |
| *answer to Putnam 1975 A1* | `PutnamBench.putnam_1975_a1_solution` |
| *answer to Putnam 1975 A3* | `PutnamBench.putnam_1975_a3_solution` |
| *answer to Putnam 1976 A3* | `PutnamBench.putnam_1976_a3_solution` |
| *answer to Putnam 1976 A4* | `PutnamBench.putnam_1976_a4_solution` |
| *answer to Putnam 1977 A1* | `PutnamBench.putnam_1977_a1_solution` |
| *answer to Putnam 1977 A3* | `PutnamBench.putnam_1977_a3_solution` |
| *answer to Putnam 1977 A6* | `PutnamBench.putnam_1977_a6_solution` |
| *answer to Putnam 1978 A3* | `PutnamBench.putnam_1978_a3_solution` |
| *answer to Putnam 1979 A1* | `PutnamBench.putnam_1979_a1_solution` |
| *answer to Putnam 1979 A4* | `PutnamBench.putnam_1979_a4_solution` |
| *cardinality* | `Set.encard` |
| *continuous* | `Continuous` |
| *cos* | `Real.cos` |
| *determinant* | `Matrix.det` |
| *distance* | `Dist.dist` |
| *evaluation at* | `Polynomial.aeval` |
| *evaluation of rational function* | `RatFunc.eval` |
| *extended natural number* | `ENat` |
| *finite multiset* | `Multiset` |
| *floor* | `Nat.floor` |
| *gcd* | `Int.gcd` |
| *identity homomorphism* | `RingHom.id` |
| *infimum* | `InfSet.sInf` |
| *integrable on* | `MeasureTheory.IntegrableOn` |
| *irreducible* | `Irreducible` |
| *length* | `List.length` |
| *monic* | `Polynomial.Monic` |
| *natural degree* | `Polynomial.natDegree` |
| *nearest integer* | `round` |
| *number of elements* | `Set.ncard` |
| *number of elements with multiplicity* | `Multiset.card` |
| *odd* | `Odd` |
| *open ball* | `Metric.ball` |
| *possibly empty bounded closed interval* | `Interval` |
| *prime* | `Nat.Prime` |
| *product of the elements* | `Multiset.prod` |
| *rational function answering Putnam 1977 A4* | `PutnamBench.putnam_1977_a4_solution` |
| *sequence of polynomials with integer coefficients answering Putnam 1975 A4* | `PutnamBench.putnam_1975_a4_solution` |
| *sin* | `Real.sin` |
| *substitution of* | `MvPolynomial.aeval` |
| *sum of the elements* | `Multiset.sum` |
| *underlying set* | `SetLike.coe` |
| *volume* | `MeasureTheory.MeasureSpace.volume` |
