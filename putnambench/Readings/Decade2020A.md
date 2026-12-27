# The 2020s, A problems (32 problems)

Declarations: PutnamBench/Decade2020A.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_2020_a1`

*answer to Putnam 2020 A1* equals the *number of elements* of {x ∈ ℕ : 2020 ∣ x and *integer logarithm*(10, x) + 1 ≤ 2020 and there are k, l ∈ ℕ such that k ≥ l and x = ∑<sub>i = 0</sub><sup>(k − l)₊</sup> 10<sup>i + l</sup>}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L17) · `PutnamBench.putnam_2020_a1`

## `putnam_2020_a2`

Let k ∈ ℕ.

Then ∑<sub>0 ≤ j ≤ k</sub> 2<sup>(k − j)₊</sup> · (k + j choose j) = *answer to Putnam 2020 A2*(k).

[Lean declaration](../PutnamBench/Decade2020A.lean#L27) · `PutnamBench.putnam_2020_a2`

## `putnam_2020_a3`

Let a be a sequence of real numbers.

Suppose that a(0) = π / 2. Suppose that a(n + 1) = *sin*(a(n)) for every n ∈ ℕ.

The following holds if and only if *answer to Putnam 2020 A3* is true:
- There is L ∈ ℝ such that ∑<sub>1 ≤ n ≤ m</sub> a(n)<sup>2</sup> → L as m → ∞.

[Lean declaration](../PutnamBench/Decade2020A.lean#L41) · `PutnamBench.putnam_2020_a3`

## `putnam_2020_a5`

Let a be the function from ℤ to ℕ defined by a(n) = the *number of elements* of (the set of finite sets S of natural numbers such that (k > 0 for every k ∈ S) and ∑<sub>k : k ∈ S</sub> *Fibonacci number*(k) = n).

Then *answer to Putnam 2020 A5* is the greatest n ∈ ℤ such that a(n) = 2020.

[Lean declaration](../PutnamBench/Decade2020A.lean#L56) · `PutnamBench.putnam_2020_a5`

## `putnam_2020_a6`

Let f be the function from ℤ and ℝ to ℝ defined by f(N, x) = ∑<sub>0 ≤ n ≤ N</sub> ((N + 1 / 2 − n) / ((N + 1) · (2 · n + 1))) · *sin*((2 · n + 1) · x).

Then *answer to Putnam 2020 A6* = the *supremum* of {y ∈ ℝ : there is N ∈ ℤ such that N > 0 and there is x ∈ ℝ such that y = f(N, x)}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L71) · `PutnamBench.putnam_2020_a6`

## `putnam_2021_a2`

Let g be a function from ℝ to ℝ.

Suppose that for every x ∈ ℝ with x > 0, ((x + 1)<sup>r + 1</sup> − x<sup>r + 1</sup>)<sup>1 / r</sup> → g(x) as r → 0 with r > 0.

Then g(x) / x → *answer to Putnam 2021 A2* as x → ∞.

[Lean declaration](../PutnamBench/Decade2020A.lean#L86) · `PutnamBench.putnam_2021_a2`

## `putnam_2021_a3`

Let N ∈ ℕ. Let Nsphere denote {p ∈ ℝ<sup>3</sup> : p(0)<sup>2</sup> + p(1)<sup>2</sup> + p(2)<sup>2</sup> = N}. For every p ∈ ℝ<sup>3</sup>, let intcoords(p) be the statement that p(i) = *nearest integer*(p(i)) for every element i of {0, 1, 2}.

All of the following hold if and only if N ∈ *answer to Putnam 2021 A3*:
- 0 < N.
- There are A, B, C, D ∈ ℝ<sup>3</sup> with the following properties:
  - A ∈ Nsphere.
  - B ∈ Nsphere.
  - C ∈ Nsphere.
  - D ∈ Nsphere.
  - intcoords(A).
  - intcoords(B).
  - intcoords(C).
  - intcoords(D).
  - There is s ∈ ℝ such that s > 0 and *distance*(A, B) = s and *distance*(A, C) = s and *distance*(A, D) = s and *distance*(B, C) = s and *distance*(B, D) = s and *distance*(C, D) = s.

[Lean declaration](../PutnamBench/Decade2020A.lean#L107) · `PutnamBench.putnam_2021_a3`

## `putnam_2021_a4`

Let S be the function from ℝ to sets of vectors in ℝ<sup>2</sup> defined by S(R) = *open ball*(0, R). Let I be the function from ℝ to ℝ defined by I(R) = ∫<sub>p ∈ S(R)</sub> ((1 + 2 · p(0)<sup>2</sup>) / (1 + p(0)<sup>4</sup> + 6 · p(0)<sup>2</sup> · p(1)<sup>2</sup> + p(1)<sup>4</sup>) − (1 + p(1)<sup>2</sup>) / (2 + p(0)<sup>4</sup> + p(1)<sup>4</sup>)) dp.

Then I(x) → *answer to Putnam 2021 A4* as x → ∞.

[Lean declaration](../PutnamBench/Decade2020A.lean#L131) · `PutnamBench.putnam_2021_a4`

## `putnam_2021_a5`

Let j ∈ ℕ. Let A be a finite set of natural numbers. Let S be a sequence of natural numbers.

Suppose that A = {n ∈ ℕ : 1 ≤ n ≤ 2021 and *gcd*(n, 2021) = 1}. Suppose that S(j') = (the sum of (n<sup>j'</sup>) over all n ∈ A) for every j' ∈ ℕ.

Then 2021 ∣ S(j) if and only if j ∈ *answer to Putnam 2021 A5*.

[Lean declaration](../PutnamBench/Decade2020A.lean#L151) · `PutnamBench.putnam_2021_a5`

## `putnam_2021_a6`

The following holds if and only if *answer to Putnam 2021 A6* is true:
- Let P be a polynomial over ℤ. Suppose that for every n ∈ ℕ, the coefficient of degree n in P is 0 or the coefficient of degree n in P is 1. Suppose that there are polynomials Q and R over ℤ such that *degree*(Q) > 0 and *degree*(R) > 0 and P = Q · R. Then P(2) ≠ 0, P(2) ≠ 1 and (P(2) is not *a prime element*).

[Lean declaration](../PutnamBench/Decade2020A.lean#L169) · `PutnamBench.putnam_2021_a6`

## `putnam_2022_a1`

*answer to Putnam 2022 A1* equals the set of pairs (a, b) in ℝ × ℝ such that there is exactly one x ∈ ℝ such that a · x + b = *ln*(1 + x<sup>2</sup>).

[Lean declaration](../PutnamBench/Decade2020A.lean#L182) · `PutnamBench.putnam_2022_a1`

## `putnam_2022_a2`

Let n ∈ ℕ with n ≥ 2. Let S denote the set of polynomials P over ℝ such that the *natural degree* of P = n. Let negs be a function from ℝ[X] to ℕ.

Suppose that negs(P) = ∑<sub>i = 0</sub><sup>(the *natural degree* of P)</sup> (1 if the coefficient of degree i in P < 0, and 0 otherwise) for every polynomial P over ℝ.

Then *answer to Putnam 2022 A2*(n) equals the *supremum* of {x ∈ ℕ : there is P ∈ S such that negs(P<sup>2</sup>) = x}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L198) · `PutnamBench.putnam_2022_a2`

## `putnam_2022_a3`

Let p and f be natural numbers.

Suppose that p is *prime* and p > 5. Suppose that f = the *number of elements* of (the set of sequences a of elements of ℤ/p such that for every n ∈ ℕ, a(n) ≠ 0 and a(n) · a(n + 2) = 1 + a(n + 1)).

Then f ≡ 0 (mod 5) or f ≡ 2 (mod 5).

[Lean declaration](../PutnamBench/Decade2020A.lean#L216) · `PutnamBench.putnam_2022_a3`

## `putnam_2022_a4`

Let Ω be a type that is a *measure space*. Let V = *volume*(Ω). Assume that V is *a probability measure*. Let X be a sequence of functions from Ω to ℝ.

Suppose that X(i) is *measurable* for every i ∈ ℕ. Suppose that X(i) is *uniformly distributed* on [0, 1] under V relative to *volume*(ℝ) for every i ∈ ℕ. Suppose that X is *mutually independent* under V.

Let k be a function from Ω to subsets of ℕ.

Suppose that k(ω) = the *supremum* of {s ⊆ ℕ : there is m ∈ ℕ such that s = *closed ray up to*(m) and (X(l, ω) > X(l + 1, ω) for every l < m)} for every element ω of Ω.

Let S be a function from Ω to ℝ.

Suppose that S(ω) = ∑<sub>i ∈ k(ω)</sub> X(i, ω) / 2<sup>(i : ℕ) + 1</sup> for every element ω of Ω.

Then *integral*(V, (ω ↦ S(ω))) = *answer to Putnam 2022 A4*.

[Lean declaration](../PutnamBench/Decade2020A.lean#L241) · `PutnamBench.putnam_2022_a4`

## `putnam_2022_a6`

Let n ∈ ℕ with 0 < n.

Then *answer to Putnam 2022 A6*(n) is the greatest m ∈ ℕ for which there is a sequence x of real numbers such that x is *strictly increasing* and −1 < x(1) and x(2 · n) < 1 and for every k ∈ ℕ with 1 ≤ k ≤ m, (the sum of (x(2 · i)<sup>(2 · k − 1)₊</sup> − x((2 · i − 1)₊)<sup>(2 · k − 1)₊</sup>) over all i ∈ *finite set equal to*({1, 2, …, n})) = 1.

[Lean declaration](../PutnamBench/Decade2020A.lean#L268) · `PutnamBench.putnam_2022_a6`

## `putnam_2023_a1`

Let f be a sequence of functions from ℝ to ℝ.

Suppose that for every n ∈ ℕ with n > 0, f(n) = (x ↦ ∏<sub>1 ≤ i ≤ n</sub> *cos*(i · x)).

Then *answer to Putnam 2023 A1* is the least n ∈ ℕ such that 0 < n and |f(n)<sup>(2)</sup>(0)| > 2023.

[Lean declaration](../PutnamBench/Decade2020A.lean#L285) · `PutnamBench.putnam_2023_a1`

## `putnam_2023_a2`

Let n ∈ ℕ.

Suppose that n > 0 and n is *even*.

Let p be a polynomial over ℝ.

Suppose that p is *monic* and *degree*(p) = 2 · n.

Let S denote {x ∈ ℝ : there is k ∈ ℤ such that x = k and 1 ≤ |k| ≤ n}.

Suppose that p(1 / k) = k<sup>2</sup> for every k ∈ S.

Then {x ∈ ℝ : x ≠ 0 and p(1 / x) = x<sup>2</sup>} ∖ S = *answer to Putnam 2023 A2*(n).

[Lean declaration](../PutnamBench/Decade2020A.lean#L304) · `PutnamBench.putnam_2023_a2`

## `putnam_2023_a3`

*answer to Putnam 2023 A3* equals the *infimum* of {r ∈ ℝ : r > 0 and there are functions f and g from ℝ to ℝ such that f is differentiable and g is differentiable and (for every x ∈ ℝ, |f′(x)| ≤ |g(x)| and |g′(x)| ≤ |f(x)|) and f(0) > 0 and g(0) = 0 and f(r) = 0}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L324) · `PutnamBench.putnam_2023_a3`

## `putnam_2023_a4`

Let v be a function from {0, …, 11} to ℝ<sup>3</sup>.

Suppose that there is an element g of *linear isometric isomorphism*(*identity homomorphism*(ℝ), *Euclidean space*(ℝ, the type {0, 1, 2}), *Euclidean space*(ℝ, the type {0, 1, 2})) such that g ∘ v = (√(1 + ((1 + √5) / 2)<sup>2</sup>)⁻¹) • (*inverse*(*Lp space identification*(2, the type ({0, 1, 2} → ℝ))) ∘ (the vector (the vector (1, (1 + √5) / 2, 0), the vector (−1, (1 + √5) / 2, 0), the vector (1, −((1 + √5) / 2), 0), the vector (−1, −((1 + √5) / 2), 0), the vector ((1 + √5) / 2, 0, 1), the vector ((1 + √5) / 2, 0, −1), the vector (−((1 + √5) / 2), 0, 1), the vector (−((1 + √5) / 2), 0, −1), the vector (0, 1, (1 + √5) / 2), the vector (0, −1, (1 + √5) / 2), the vector (0, 1, −((1 + √5) / 2)), the vector (0, −1, −((1 + √5) / 2))))).

Let w ∈ ℝ<sup>3</sup>. Let ε ∈ ℝ with ε > 0.

Then there is a function a from {0, …, 11} to ℤ such that ‖(∑<sub>0 ≤ i < 12</sub> (a(i) • v(i))) − w‖ < ε.

[Lean declaration](../PutnamBench/Decade2020A.lean#L346) · `PutnamBench.putnam_2023_a4`

## `putnam_2023_a5`

*answer to Putnam 2023 A5* equals {z ∈ ℂ : ∑<sub>0 ≤ k ≤ (3<sup>1010</sup> − 1)₊</sub> (−2)<sup>*number of ones*(the digits of k in base 3 from right to left)</sup> · (z + k)<sup>2023</sup> = 0}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L370) · `PutnamBench.putnam_2023_a5`

## `putnam_2023_a6`

Call a list g of natural numbers valid if g *has pairwise distinct entries* and (i ∈ {1, …, the *length* of g} for every i ∈ g). Let parity be a function from lists of natural numbers to ℤ/2.

Suppose that parity(g) = #{i ∈ {0, 1, …, (the *length* of g) − 1} : g[i]<sub>0</sub> = i + 1} for every list g of natural numbers.

For every list g of natural numbers and every function s from lists of natural numbers to ℕ, let conforms(g, s) be the statement that for every i ∈ ℕ, if i < the *length* of g and if i is *odd*, then g[i] = s(*prefix of length*(i, g)). For every function s from lists of natural numbers to ℕ, let Q(s) be the statement that for every list g of natural numbers, if the *length* of g > 0, then s(g) ∈ g. For every n ∈ ℕ and every function s from lists of natural numbers to ℕ, let winning(n, s) be the statement that Q(s) and there is p ∈ ℤ/2 such that for every list g of natural numbers, if g has length n, if g is valid and if conforms(g, s), then parity(g) = p.

Then *answer to Putnam 2023 A6* equals {n ∈ ℕ : 0 < n and there is a function s from lists of natural numbers to ℕ such that winning(n, s)}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L393) · `PutnamBench.putnam_2023_a6`

## `putnam_2024_a1`

*answer to Putnam 2024 A1* equals {n ∈ ℕ : 0 < n and there are a, b, c ∈ ℕ such that a, b, c > 0 and 2 · a<sup>n</sup> + 3 · b<sup>n</sup> = 4 · c<sup>n</sup>}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L416) · `PutnamBench.putnam_2024_a1`

## `putnam_2024_a2`

*answer to Putnam 2024 A2* equals the set of polynomials p over ℝ such that there is a polynomial q over ℝ such that p(p(x)) − x = (p(x) − x)<sup>2</sup> · q(x) for every x ∈ ℝ.

[Lean declaration](../PutnamBench/Decade2020A.lean#L428) · `PutnamBench.putnam_2024_a2`

## `putnam_2024_a3`

Let S denote the set of functions T from ℕ × ℕ to ℕ such that T maps *Cartesian product*(the *underlying set* of {1, …, 3}, the *underlying set* of {1, …, 2024}) *bijectively onto* the *underlying set* of {1, …, 6072} and ((i ↦ T((i, j))) is *strictly increasing on* the closed interval [1, 3] in ℕ for every j ∈ {1, …, 2024}) and ((j ↦ T((i, j))) is *strictly increasing on* {1, 2, …, 2024} for every i ∈ {1, …, 3}) and for every pair x in ℕ × ℕ, if x ∉ *Cartesian product*({1, …, 3}, {1, …, 2024}), then T(x) = 0.

The following holds if and only if *answer to Putnam 2024 A3* is true:
- There is a ∈ ℕ with the following properties:
  - a ∈ {1, …, 3}.
  - There is b ∈ ℕ with the following properties:
    - b ∈ {1, …, 2024}.
    - There is c ∈ ℕ with the following properties:
      - c ∈ {1, …, 3}.
      - There is d ∈ {1, …, 2024} such that (in ℚ, 1 / 3 ≤ (the *number of elements* of (the set of T ∈ S such that T((a, b)) < T((c, d)))) / (the *number of elements* of S)) and in ℚ, (the *number of elements* of (the set of T ∈ S such that T((a, b)) < T((c, d)))) / (the *number of elements* of S) ≤ 2 / 3.

[Lean declaration](../PutnamBench/Decade2020A.lean#L445) · `PutnamBench.putnam_2024_a3`

## `putnam_2024_a4`

*answer to Putnam 2024 A4* equals {p ∈ ℕ : p is *prime* and 5 < p and there are a, r ∈ ℤ such that 1 ≤ r ≤ p − 1 and there is a sequence e of natural numbers such that e maps {0, 1, 2, …, (p − 5)₊} *bijectively onto* {0, 1, 2, …, (p − 5)₊} and for every n ∈ ℕ with 1 ≤ n ≤ (p − 5)₊, (p : ℤ) ∣ a<sup>e(n)</sup> − a<sup>e((n − 1)₊)</sup> − r}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L465) · `PutnamBench.putnam_2024_a4`

## `putnam_2024_a5`

For every r ∈ ℝ and all P, Q ∈ ℝ<sup>2</sup>, let intersects(r, P, Q) be the statement that (the *underlying set* of *affine span*(ℝ, {P, Q})) ∩ *sphere*(the point (r, 0), 1) ≠ ∅. Let ProbIntersect be a function from ℝ to [0, ∞].

Suppose that ProbIntersect(r) = vol(the set of pairs (a, b) in ℝ × ℝ such that a, b ∈ [0, 1] and intersects(r, the point (9 · *cos*(2 · π · a), 9 · *sin*(2 · π · a)), the point (9 · *cos*(2 · π · b), 9 · *sin*(2 · π · b)))) for every r ∈ ℝ.

Then *answer to Putnam 2024 A5* equals the set of r ∈ [0, 8] such that ProbIntersect(r) = *indexed infimum*((x ∈ ℝ ↦ *indexed infimum*((h ∈ *member*([0, 8], x) ↦ ProbIntersect(x))))).

[Lean declaration](../PutnamBench/Decade2020A.lean#L492) · `PutnamBench.putnam_2024_a5`

## `putnam_2024_a6`

Let c be a sequence of real numbers. Let n ∈ ℕ.

Suppose that for all x ∈ ℝ sufficiently close to 0, ∑<sub>k = 0</sub><sup>∞</sup> c(k) · x<sup>k</sup> converges absolutely to (1 − 3 · x − √(1 − 14 · x + 9 · x<sup>2</sup>)) / 4. Suppose that 0 < n.

Then *answer to Putnam 2024 A6*(n) equals the *determinant* of *matrix with entries*((i ∈ {0, …, n − 1} ↦ (j ∈ {0, …, n − 1} ↦ c(i + j + 1)))).

[Lean declaration](../PutnamBench/Decade2020A.lean#L519) · `PutnamBench.putnam_2024_a6`

## `putnam_2025_a1`

Let m and n be sequences of natural numbers.

Suppose that 0 < m(k) for every k ∈ ℕ. Suppose that 0 < n(k) for every k ∈ ℕ. Suppose that m(0) ≠ n(0). Suppose that for every k ∈ ℕ with 0 < k, m(k) and n(k) are *coprime*. Suppose that for every k ∈ ℕ, in ℚ, m(k + 1) / n(k + 1) = (2 · m(k) + 1) / (2 · n(k) + 1).

Then {k ∈ ℕ : 2 · m(k) + 1 and 2 · n(k) + 1 are not *coprime*} is *a finite set*.

[Lean declaration](../PutnamBench/Decade2020A.lean#L539) · `PutnamBench.putnam_2025_a1`

## `putnam_2025_a2`

Let a and b be real numbers.

(a, b) = *answer to Putnam 2025 A2* if and only if the following holds:
- (a is the greatest a' ∈ ℝ such that a' · x · (π − x) ≤ *sin*(x) for every x ∈ [0, π]) and b is the least b' ∈ ℝ such that *sin*(x) ≤ b' · x · (π − x) for every x ∈ [0, π].

[Lean declaration](../PutnamBench/Decade2020A.lean#L558) · `PutnamBench.putnam_2025_a2`

## `putnam_2025_a4`

*answer to Putnam 2025 A4* is the least k ∈ ℕ such that there is a function A from {0, …, 2024} to matrices of size k × k over ℝ such that for all i, j ∈ {0, …, 2024}, if i ≤ j, then A(i) · A(j) = A(j) · A(i) if and only if (j − i)₊ ∈ {0, 1, 2024}.

[Lean declaration](../PutnamBench/Decade2020A.lean#L572) · `PutnamBench.putnam_2025_a4`

## `putnam_2025_a5`

Let n ≥ 1. Let s be a function from {0, …, n − 1} to ℤ<sup>×</sup>.

The following holds if and only if s ∈ *answer to Putnam 2025 A5*(n):
- Let t be a function from {0, …, n − 1} to ℤ<sup>×</sup>. Then *f*(n, t) ≤ *f*(n, s).

[Lean declaration](../PutnamBench/Decade2020A.lean#L591) · `PutnamBench.putnam_2025_a5`

## `putnam_2025_a6`

Let k ≥ 1. Let K = *b*(2<sup>k + 1</sup>).

Then 2<sup>2 · k + 2</sup> ∣ K − 2 · *b*(2<sup>k</sup>) and 2<sup>2 · k + 3</sup> ∤ K − 2 · *b*(2<sup>k</sup>).

[Lean declaration](../PutnamBench/Decade2020A.lean#L606) · `PutnamBench.putnam_2025_a6`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X and Y are *coprime*” stands for *coprime*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *determinant* of X” stands for *determinant*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *Cartesian product* | `SProd.sprod` |
| *Euclidean space* | `EuclideanSpace` |
| *Fibonacci number* | `Nat.fib` |
| *Lp space identification* | `WithLp.equiv` |
| *a finite set* | `Set.Finite` |
| *a prime element* | `Prime` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *affine span* | `affineSpan` |
| *answer to Putnam 2020 A1* | `PutnamBench.putnam_2020_a1_solution` |
| *answer to Putnam 2020 A2* | `PutnamBench.putnam_2020_a2_solution` |
| *answer to Putnam 2020 A3* | `PutnamBench.putnam_2020_a3_solution` |
| *answer to Putnam 2020 A5* | `PutnamBench.putnam_2020_a5_solution` |
| *answer to Putnam 2020 A6* | `PutnamBench.putnam_2020_a6_solution` |
| *answer to Putnam 2021 A2* | `PutnamBench.putnam_2021_a2_solution` |
| *answer to Putnam 2021 A3* | `PutnamBench.putnam_2021_a3_solution` |
| *answer to Putnam 2021 A4* | `PutnamBench.putnam_2021_a4_solution` |
| *answer to Putnam 2021 A5* | `PutnamBench.putnam_2021_a5_solution` |
| *answer to Putnam 2021 A6* | `PutnamBench.putnam_2021_a6_solution` |
| *answer to Putnam 2022 A1* | `PutnamBench.putnam_2022_a1_solution` |
| *answer to Putnam 2022 A2* | `PutnamBench.putnam_2022_a2_solution` |
| *answer to Putnam 2022 A4* | `PutnamBench.putnam_2022_a4_solution` |
| *answer to Putnam 2022 A6* | `PutnamBench.putnam_2022_a6_solution` |
| *answer to Putnam 2023 A1* | `PutnamBench.putnam_2023_a1_solution` |
| *answer to Putnam 2023 A2* | `PutnamBench.putnam_2023_a2_solution` |
| *answer to Putnam 2023 A3* | `PutnamBench.putnam_2023_a3_solution` |
| *answer to Putnam 2023 A5* | `PutnamBench.putnam_2023_a5_solution` |
| *answer to Putnam 2023 A6* | `PutnamBench.putnam_2023_a6_solution` |
| *answer to Putnam 2024 A1* | `PutnamBench.putnam_2024_a1_solution` |
| *answer to Putnam 2024 A2* | `PutnamBench.putnam_2024_a2_solution` |
| *answer to Putnam 2024 A3* | `PutnamBench.putnam_2024_a3_solution` |
| *answer to Putnam 2024 A4* | `PutnamBench.putnam_2024_a4_solution` |
| *answer to Putnam 2024 A5* | `PutnamBench.putnam_2024_a5_solution` |
| *answer to Putnam 2024 A6* | `PutnamBench.putnam_2024_a6_solution` |
| *answer to Putnam 2025 A2* | `PutnamBench.putnam_2025_a2_solution` |
| *answer to Putnam 2025 A4* | `PutnamBench.putnam_2025_a4_solution` |
| *answer to Putnam 2025 A5* | `PutnamBench.putnam_2025_a5_solution` |
| *b* | `PutnamBench.b` |
| *bijectively onto* | `Set.BijOn` |
| *closed ray up to* | `Set.Iic` |
| *coprime* | `Nat.Coprime` |
| *cos* | `Real.cos` |
| *degree* | `Polynomial.degree` |
| *determinant* | `Matrix.det` |
| *distance* | `Dist.dist` |
| *even* | `Even` |
| *f* | `PutnamBench.f` |
| *finite set equal to* | `Set.toFinset` |
| *gcd* | `Nat.gcd` |
| *has pairwise distinct entries* | `List.Nodup` |
| *identity homomorphism* | `RingHom.id` |
| *indexed infimum* | `iInf` |
| *infimum* | `InfSet.sInf` |
| *integer logarithm* | `Nat.log` |
| *integral* | `MeasureTheory.integral` |
| *inverse* | `Equiv.symm` |
| *length* | `List.length` |
| *linear isometric isomorphism* | `LinearIsometryEquiv` |
| *ln* | `Real.log` |
| *matrix with entries* | `Matrix.of` |
| *measurable* | `Measurable` |
| *measure space* | `MeasureTheory.MeasureSpace` |
| *member* | `Membership.mem` |
| *monic* | `Polynomial.Monic` |
| *mutually independent* | `ProbabilityTheory.iIndepFun` |
| *natural degree* | `Polynomial.natDegree` |
| *nearest integer* | `round` |
| *number of elements* | `Set.ncard` |
| *number of ones* | `PutnamBench.num_ones` |
| *odd* | `Odd` |
| *open ball* | `Metric.ball` |
| *prefix of length* | `List.take` |
| *prime* | `Nat.Prime` |
| *sin* | `Real.sin` |
| *sphere* | `Metric.sphere` |
| *strictly increasing* | `StrictMono` |
| *strictly increasing on* | `StrictMonoOn` |
| *supremum* | `SupSet.sSup` |
| *underlying set* | `SetLike.coe` |
| *uniformly distributed* | `MeasureTheory.pdf.IsUniform` |
| *volume* | `MeasureTheory.MeasureSpace.volume` |
