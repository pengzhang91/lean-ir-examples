# The 1960s, B problems (45 problems)

Declarations: PutnamBench/Decade1960B.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_1962_b1`

Let p be a sequence of functions from ℝ to ℝ. Let x and y be real numbers. Let n ∈ ℕ.

Suppose that p(0) = (the constant function 1). Suppose that for every m ∈ ℕ with m > 0, p(m) = (t ↦ ∏<sub>i = 0</sub><sup>m − 1</sup> (t − (i : ℝ))).

Then p(n, x + y) = ∑<sub>k = 0</sub><sup>n</sup> (n choose k) · p(k, x) · p((n − k)₊, y).

[Lean declaration](../PutnamBench/Decade1960B.lean#L21) · `PutnamBench.putnam_1962_b1`

## `putnam_1962_b2`

There is a function f from ℝ to sets of positive natural numbers with the following property.

Let a and b be real numbers.

Suppose that a < b.

Then f(a) ⊊ f(b).

[Lean declaration](../PutnamBench/Decade1960B.lean#L35) · `PutnamBench.putnam_1962_b2`

## `putnam_1962_b3`

Let S be a set of vectors in ℝ<sup>2</sup>.

Suppose that S is a convex set and 0 ∈ S. Suppose that 0 ∈ *interior*(S) or S *is closed*. Suppose that for every P ∈ ℝ<sup>2</sup> with P ≠ 0, there is Q ∈ ℝ<sup>2</sup> such that P and Q are on the *same ray* from the origin over ℝ and Q ∉ S.

Then S *is bounded*.

[Lean declaration](../PutnamBench/Decade1960B.lean#L48) · `PutnamBench.putnam_1962_b3`

## `putnam_1962_b5`

Let n ∈ ℤ with n > 1.

Then (in ℝ, (3 · n + 1) / (2 · n + 2) < ∑<sub>i : i ∈ {1, …, n}</sub> (i / n)<sup>n</sup>) and ∑<sub>i : i ∈ {1, …, n}</sub> ((i : ℝ) / n)<sup>n</sup> < 2.

[Lean declaration](../PutnamBench/Decade1960B.lean#L63) · `PutnamBench.putnam_1962_b5`

## `putnam_1962_b6`

Let n ∈ ℕ. Let a and b be sequences of real numbers. Let xs be a set of real numbers. Let f be the function from ℝ to ℝ defined by f(x) = ∑<sub>0 ≤ k ≤ n</sub> (a(k) · *sin*(k · x) + b(k) · *cos*(k · x)).

Suppose that |f(x)| ≤ 1 for every x ∈ [0, 2 · π]. Suppose that the *number of elements* of xs = 2 · n and xs ⊆ [0, 2 · π). Suppose that |f(x)| = 1 for every x ∈ xs. Suppose that there is no c ∈ ℝ such that f is given by f(x) = c for x ∈ ℝ.

Then there is d ∈ ℝ such that f is given by f(x) = *cos*(n · x + d) for x ∈ ℝ.

[Lean declaration](../PutnamBench/Decade1960B.lean#L82) · `PutnamBench.putnam_1962_b6`

## `putnam_1963_b1`

Let a ∈ ℤ.

Then X<sup>2</sup> − X + (a : ℤ[X]) ∣ X<sup>13</sup> + X + 90 if and only if a = *answer to Putnam 1963 B1*.

[Lean declaration](../PutnamBench/Decade1960B.lean#L100) · `PutnamBench.putnam_1963_b1`

## `putnam_1963_b2`

Let S denote {r ∈ ℝ : there are m, n ∈ ℤ such that 2<sup>m</sup> · 3<sup>n</sup> = r}.

Then (0, ∞) ⊆ *closure*(S) if and only if *answer to Putnam 1963 B2* is true.

[Lean declaration](../PutnamBench/Decade1960B.lean#L112) · `PutnamBench.putnam_1963_b2`

## `putnam_1963_b3`

Let f be a function from ℝ to ℝ.

f ∈ *answer to Putnam 1963 B3* if and only if all of the following hold:
- f is continuously differentiable.
- f′ is differentiable.
- For all x, y ∈ ℝ, f(x)<sup>2</sup> − f(y)<sup>2</sup> = f(x + y) · f(x − y).

[Lean declaration](../PutnamBench/Decade1960B.lean#L127) · `PutnamBench.putnam_1963_b3`

## `putnam_1963_b5`

Let a be a function from ℤ to ℝ.

Suppose that for every n ∈ ℤ with n ≥ 1, for every k ∈ ℤ with n ≤ k ≤ 2 · n, 0 ≤ a(k) ≤ 100 · a(n). Suppose that there is S ∈ ℝ such that ∑<sub>0 ≤ n < N</sub> a(n) → S as N → ∞.

Then n · a(n) → 0 as n → ∞ in ℤ.

[Lean declaration](../PutnamBench/Decade1960B.lean#L142) · `PutnamBench.putnam_1963_b5`

## `putnam_1963_b6`

Let d ∈ ℕ. Let S be the function from (sets of functions from {0, …, d − 1} to ℝ) to (sets of functions from {0, …, d − 1} to ℝ) defined by S(A) = (the union of (the union of (the segment from p to q) over all q ∈ A) over all p ∈ A). Let A be a sequence of sets of functions from {0, …, d − 1} to ℝ.

Suppose that 1 ≤ d ≤ 3. Suppose that A(0) is nonempty. Suppose that for every n ≥ 1, A(n) = S(A((n − 1)₊)).

Let n ∈ ℕ with n ≥ 2.

Then A(n) = A(n + 1).

[Lean declaration](../PutnamBench/Decade1960B.lean#L161) · `PutnamBench.putnam_1963_b6`

## `putnam_1964_b1`

Let a and b be sequences of natural numbers.

Suppose that 0 < a(n) for every n ∈ ℕ. Suppose that ∑<sub>n = 0</sub><sup>∞</sup> 1 / a(n) converges absolutely. Suppose that b(n) = the *number of elements* of {k ∈ ℕ : a(k) ≤ n} for every n ∈ ℕ.

Then b(n) / n → 0 as n → ∞.

[Lean declaration](../PutnamBench/Decade1960B.lean#L181) · `PutnamBench.putnam_1964_b1`

## `putnam_1964_b2`

Let S be a finite type. Assume that S is *nonempty*. Let P be a finite set of subsets of S.

Suppose that T ∩ U ≠ ∅ for all T, U ∈ P. Suppose that there is no T ⊆ S such that T ∉ P and (T ∩ U ≠ ∅ for every U ∈ P).

Then #P = 2<sup>((the number of elements of S) − 1)₊</sup>.

[Lean declaration](../PutnamBench/Decade1960B.lean#L198) · `PutnamBench.putnam_1964_b2`

## `putnam_1964_b3`

Let f be a function from ℝ to ℝ.

Suppose that f is *continuous* and for every α ∈ ℝ with α > 0, f(n · α) → 0 as n → ∞.

Then f(x) → 0 as x → ∞.

[Lean declaration](../PutnamBench/Decade1960B.lean#L213) · `PutnamBench.putnam_1964_b3`

## `putnam_1964_b4`

Let W = *sphere*(0, 1). Let n ∈ ℕ with 0 < n. Let C be a function from {0, …, n − 1} to sets of vectors in ℝ<sup>3</sup>. Let v be a function from {0, …, n − 1} to ℝ<sup>3</sup>.

Suppose that C(i) = W ∩ {x ∈ ℝ<sup>3</sup> : *inner product*(ℝ, v(i), x) = 0} for every i ∈ {0, …, n − 1}. Suppose that v(i) ≠ 0 for every i ∈ {0, …, n − 1}. Suppose that C is injective. Suppose that (the number of i ∈ {0, …, n − 1} such that {x, y} ⊆ C(i)) ≤ 2 for all x, y ∈ W.

For every set R of vectors in ℝ<sup>3</sup>, let region(R) be the statement that R is *a nonempty set* and there is a function sign from {0, …, n − 1} to *sign type* such that (sign(i) ≠ 0 for every i ∈ {0, …, n − 1}) and R = W ∩ {x ∈ ℝ<sup>3</sup> : *sign homomorphism*(*inner product*(ℝ, v(i), x)) = sign(i) for every i ∈ {0, …, n − 1}}.

Then *answer to Putnam 1964 B4*(n) equals the *number of elements* of (the set of sets R of vectors in ℝ<sup>3</sup> such that region(R)).

[Lean declaration](../PutnamBench/Decade1960B.lean#L237) · `PutnamBench.putnam_1964_b4`

## `putnam_1964_b5`

Let a and b be sequences of natural numbers.

Suppose that a is *strictly increasing* and (a(n) > 0 for every n ∈ ℕ). Suppose that b(0) = a(0) and (b(n + 1) = *lcm*(b(n), a(n + 1)) for every n ∈ ℕ).

Then there is L ∈ ℝ such that ∑<sub>n = 0</sub><sup>N − 1</sup> 1 / b(n) → L as N → ∞.

[Lean declaration](../PutnamBench/Decade1960B.lean#L260) · `PutnamBench.putnam_1964_b5`

## `putnam_1964_b6`

Let D denote {v ∈ ℝ<sup>2</sup> : *distance*(0, v) ≤ 1}. For all sets A and B of vectors in ℝ<sup>2</sup>, let congruent(A, B) be the statement that there is a function f from ℝ<sup>2</sup> to ℝ<sup>2</sup> such that B = (the image of A under f) and for all v, w ∈ ℝ<sup>2</sup>, *distance*(v, w) = *distance*(f(v), f(w)).

Then there are no sets A and B of vectors in ℝ<sup>2</sup> such that congruent(A, B) and A ∩ B = ∅ and A ∪ B = D.

[Lean declaration](../PutnamBench/Decade1960B.lean#L276) · `PutnamBench.putnam_1964_b6`

## `putnam_1965_b1`

∫<sub>x ∈ (the set of functions x from {0, …, n} to ℝ such that x(k) ∈ [0, 1] for every k ∈ {0, …, n})</sub> *cos*((π / (2 · (n + 1))) · (∑<sub>0 ≤ k < n + 1</sub> x(k)))<sup>2</sup> dx → *answer to Putnam 1965 B1* as n → ∞.

[Lean declaration](../PutnamBench/Decade1960B.lean#L290) · `PutnamBench.putnam_1965_b1`

## `putnam_1965_b2`

Let n ∈ ℕ with n > 1. Let won be a function from {0, …, n − 1} and {0, …, n − 1} to Bool.

Suppose that won(i, i) = *false* for every i ∈ {0, …, n − 1}. Suppose that for all i, j ∈ {0, …, n − 1}, if i ≠ j, then the statements won(i, j) = *true* and won(j, i) ≠ *true* are equivalent.

Let w and l be functions from {0, …, n − 1} to ℤ.

Suppose that w is given by w(r) = ∑<sub>0 ≤ j < n</sub> (1 if won(r, j) = *true*, and 0 otherwise) for r ∈ {0, …, n − 1}. Suppose that l is given by l(r) = n − 1 − w(r) for r ∈ {0, …, n − 1}.

Then ∑<sub>0 ≤ r < n</sub> w(r)<sup>2</sup> = ∑<sub>0 ≤ r < n</sub> l(r)<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade1960B.lean#L307) · `PutnamBench.putnam_1965_b2`

## `putnam_1965_b3`

(the set of tuples (a, b, c) in ℤ × ℤ × ℤ such that 0 < a ≤ b and c > 0 and a<sup>2</sup> + b<sup>2</sup> = c<sup>2</sup> and in ℚ, a · b / 2 = 2 · (a + b + c)) has exactly 3 elements.

[Lean declaration](../PutnamBench/Decade1960B.lean#L324) · `PutnamBench.putnam_1965_b3`

## `putnam_1965_b4`

Let f, u and v be sequences of functions from ℝ to ℝ.

Suppose that for every n ∈ ℕ with n > 0, u(n, x) = ∑<sub>0 ≤ i ≤ ⌊n / 2⌋</sub> (n choose 2 · i) · x<sup>i</sup> for every x ∈ ℝ. Suppose that for every n ∈ ℕ with n > 0, v(n, x) = ∑<sub>0 ≤ i ≤ ⌊(n − 1)₊ / 2⌋</sub> (n choose 2 · i + 1) · x<sup>i</sup> for every x ∈ ℝ. Suppose that for every n ∈ ℕ with n > 0, f(n, x) = u(n, x) / v(n, x) for every x ∈ ℝ.

Let n ∈ ℕ with 0 < n.

Then with ((p, q), s, g) = *two operators and a set and a function answering Putnam 1965 B4*, (for every x ∈ ℝ, if v(n, x) ≠ 0, if v(n + 1, x) ≠ 0 and if q(f(n), x) ≠ 0, then f(n + 1, x) = p(f(n), x) / q(f(n), x)) and s = {x ∈ ℝ : there is l ∈ ℝ such that f(m, x) → l as m → ∞} and (f(m, x) → g(x) as m → ∞ for every x ∈ s).

[Lean declaration](../PutnamBench/Decade1960B.lean#L343) · `PutnamBench.putnam_1965_b4`

## `putnam_1965_b5`

Let K be a finite type. Let V and E be natural numbers.

Suppose that V = *number of elements of type*(K). Suppose that 4 · E ≤ V<sup>2</sup>.

Then there is a *simple graph* G on K with the following properties:
- the *number of elements* of *edge set*(G) = E.
- Let a be an element of K. Let w be an element of *walk*(G, a, a). Then *length*(w) ≠ 3.

[Lean declaration](../PutnamBench/Decade1960B.lean#L366) · `PutnamBench.putnam_1965_b5`

## `putnam_1965_b6`

Let A, B, C and D be vectors in ℝ<sup>2</sup>. Let S be a set of vectors in ℝ<sup>2</sup> equal to {A, B, C, D}.

Suppose that S has exactly 4 elements.

For every pair (r, P) in ℝ × ℝ<sup>2</sup> and every Q ∈ ℝ<sup>2</sup>, write through((r, P), Q) for the statement that *distance*(P, Q) = r.

Suppose that for all r, s ∈ ℝ, for all P, Q ∈ ℝ<sup>2</sup>, if (through((r, P), A) and through((r, P), B) and through((s, Q), C) and through((s, Q), D)), then there is I ∈ ℝ<sup>2</sup> such that through((r, P), I) and through((s, Q), I).

At least one of the following holds:
- The points of S are collinear.
- There are r ∈ ℝ and P ∈ ℝ<sup>2</sup>, depending only on A, B, C, D, S and through, with the following property. Let Q ∈ S. Then through((r, P), Q).

[Lean declaration](../PutnamBench/Decade1960B.lean#L389) · `PutnamBench.putnam_1965_b6`

## `putnam_1966_b1`

Let n ∈ ℕ with n ≥ 3. Let L be a function from ℤ/n to ℝ<sup>2</sup>.

Suppose that for every i ∈ ℤ/n, L(i)(0) ∈ [0, 1] and L(i)(1) ∈ [0, 1]. Suppose that for all i, j, k ∈ ℤ/n, if (i ≠ j and j ≠ k and k ≠ i), then the points of {L(i), L(j), L(k)} are not collinear. Suppose that (the segment from L(i) to L(i + 1)) ∩ *interior*(the convex hull of {w ∈ ℝ<sup>2</sup> : there is j ∈ ℤ/n such that L(j) = w}) = ∅ for every i ∈ ℤ/n.

Then ∑<sub>0 ≤ i < n</sub> *distance*(L(i), L(i + 1))<sup>2</sup> ≤ 4.

[Lean declaration](../PutnamBench/Decade1960B.lean#L413) · `PutnamBench.putnam_1966_b1`

## `putnam_1966_b2`

Let S be the function from ℤ to sets of integers defined by S(n) = {n, n + 1, n + 2, n + 3, n + 4, n + 5, n + 6, n + 7, n + 8, n + 9}. Let n ∈ ℤ with n > 0.

There is k ∈ ℤ with the following properties:
- k ∈ S(n).
- Let m ∈ S(n). Suppose that k ≠ m. Then m and k are *coprime*.

[Lean declaration](../PutnamBench/Decade1960B.lean#L429) · `PutnamBench.putnam_1966_b2`

## `putnam_1966_b3`

Let p be a sequence of real numbers.

Suppose that p(n) > 0 for every n ∈ ℕ. Suppose that there is r ∈ ℝ such that ∑<sub>1 ≤ n ≤ m</sub> 1 / p(n) → r as m → ∞.

Then there is r ∈ ℝ such that ∑<sub>1 ≤ n ≤ m</sub> p(n) · n<sup>2</sup> / (∑<sub>1 ≤ i ≤ n</sub> p(i))<sup>2</sup> → r as m → ∞.

[Lean declaration](../PutnamBench/Decade1960B.lean#L443) · `PutnamBench.putnam_1966_b3`

## `putnam_1966_b4`

Let m and n be natural numbers. Let S be a finite set of natural numbers.

Suppose that (i > 0 for every i ∈ S) and #S = m · n + 1.

Then there is a finite set T of natural numbers with the following properties:
- T ⊆ S.
- At least one of the following holds:
  - All of the following hold:
    - #T = m + 1.
    - Let j ∈ T. Let i ∈ T. Suppose that i ≠ j. Then j ∤ i.
  - All of the following hold:
    - #T = n + 1.
    - Let i ∈ T. Let j ∈ T. Suppose that j < i. Then j ∣ i.

[Lean declaration](../PutnamBench/Decade1960B.lean#L458) · `PutnamBench.putnam_1966_b4`

## `putnam_1966_b5`

Let S be a finite set of vectors in ℝ<sup>2</sup>.

Suppose that #S ≥ 3. Suppose that for every finite set s of vectors in ℝ<sup>2</sup>, if s ⊆ S and if #s = 3, then the points of (the *underlying set* of s) are not collinear.

Then there is a function L from ℤ/#S to ℝ<sup>2</sup> with the following properties:
- For every p ∈ S, there is exactly one i ∈ ℤ/#S such that p = L(i).
- Let i and j be elements of ℤ/#S. Suppose that i ≠ j. Let I ∈ ℝ<sup>2</sup>. Suppose that I is in the segment from L(i) to L(i + 1) and I is in the segment from L(j) to L(j + 1). At least one of the following holds:
  - I = L(i).
  - At least one of the following holds:
    - I = L(i + 1).
    - I = L(j) or I = L(j + 1).

[Lean declaration](../PutnamBench/Decade1960B.lean#L476) · `PutnamBench.putnam_1966_b5`

## `putnam_1966_b6`

Let y be a function from ℝ to ℝ.

Suppose that y is differentiable and y′ is differentiable. Suppose that (y′)′ + *exp* · y = 0.

Then there are r, s, N ∈ ℝ, depending only on y, with the following property.

Let x ∈ ℝ with x > N.

Then r ≤ y(x) ≤ s.

[Lean declaration](../PutnamBench/Decade1960B.lean#L494) · `PutnamBench.putnam_1966_b6`

## `putnam_1967_b1`

Let r ∈ ℝ. Let L be a function from ℤ/6 to ℝ<sup>2</sup>. Let P, Q and R be vectors in ℝ<sup>2</sup>.

Suppose that P = the midpoint of L(1) and L(2). Suppose that Q = the midpoint of L(3) and L(4). Suppose that R = the midpoint of L(5) and L(0). Suppose that r > 0. Suppose that there is O ∈ ℝ<sup>2</sup> such that *distance*(O, L(i)) = r for every i ∈ ℤ/6. Suppose that for all i, j ∈ ℤ/6, if i ≠ j, then i + 1 = j or i = j + 1 or (the segment from L(i) to L(j)) ∩ *interior*(the convex hull of {w ∈ ℝ<sup>2</sup> : there is k ∈ ℤ/6 such that L(k) = w}) ≠ ∅. Suppose that *distance*(L(0), L(1)) = r and *distance*(L(2), L(3)) = r and *distance*(L(4), L(5)) = r. Suppose that L(1) ≠ L(2) and L(3) ≠ L(4) and L(5) ≠ L(0).

Then *distance*(P, Q) = *distance*(R, P) and *distance*(Q, R) = *distance*(P, Q).

[Lean declaration](../PutnamBench/Decade1960B.lean#L517) · `PutnamBench.putnam_1967_b1`

## `putnam_1967_b2`

Let p, r, A, B, C, α, β and γ be real numbers.

Suppose that 0 ≤ p ≤ 1 and 0 ≤ r ≤ 1. Suppose that for all x, y ∈ ℝ, (p · x + (1 − p) · y)<sup>2</sup> = A · x<sup>2</sup> + B · x · y + C · y<sup>2</sup>. Suppose that for all x, y ∈ ℝ, (p · x + (1 − p) · y) · (r · x + (1 − r) · y) = α · x<sup>2</sup> + β · x · y + γ · y<sup>2</sup>.

Then max(max(A, B), C) ≥ 4 / 9 and max(max(α, β), γ) ≥ 4 / 9.

[Lean declaration](../PutnamBench/Decade1960B.lean#L541) · `PutnamBench.putnam_1967_b2`

## `putnam_1967_b3`

Let f and g be functions from ℝ to ℝ.

Suppose that f is *continuous* and g is *continuous*. Suppose that f is *periodic* with period 1 and g is *periodic* with period 1.

Then ∫<sub>(0, 1)</sub> f(x) · g(n · x) dx → ∫<sub>(0, 1)</sub> f(x) dx · ∫<sub>(0, 1)</sub> g(x) dx as n → ∞ in ℤ.

[Lean declaration](../PutnamBench/Decade1960B.lean#L557) · `PutnamBench.putnam_1967_b3`

## `putnam_1967_b4`

Let n ∈ ℕ. Let lockers be a sequence of functions from {1, 2, …, n} to Bool.

Suppose that n ≥ 1. Suppose that lockers(0, i) = *false* for every element i of {1, 2, …, n}. Suppose that for every k ∈ ℕ with 1 ≤ k ≤ n, lockers(k, i) = (¬lockers((k − 1)₊, i) if k ∣ i, and lockers((k − 1)₊, i) otherwise) for every element i of {1, 2, …, n}.

Let i be an element of {1, 2, …, n}.

lockers(n, i) = *true* if and only if the following holds:
- There is j ∈ ℤ such that j<sup>2</sup> = i.

[Lean declaration](../PutnamBench/Decade1960B.lean#L574) · `PutnamBench.putnam_1967_b4`

## `putnam_1967_b5`

Let n ∈ ℕ with n > 0.

Then 1 / 2 = ∑<sub>i = 0</sub><sup>n − 1</sup> (((n + i − 1)₊ choose i) : ℚ) · 2<sup>−(n : ℤ) − i</sup>.

[Lean declaration](../PutnamBench/Decade1960B.lean#L590) · `PutnamBench.putnam_1967_b5`

## `putnam_1967_b6`

Let f be a function from ℝ and ℝ to ℝ.

Suppose that ((x ↦ f(x, y)) is differentiable for every y ∈ ℝ) and ((y ↦ f(x, y)) is differentiable for every x ∈ ℝ). Suppose that ((p₁, p₂) ↦ f(p₁, p₂)) is *continuous on* (the set of pairs p in ℝ × ℝ such that p<sub>1</sub><sup>2</sup> + p<sub>2</sub><sup>2</sup> ≤ 1). Suppose that for all x, y ∈ ℝ, if x<sup>2</sup> + y<sup>2</sup> ≤ 1, then |f(x, y)| ≤ 1.

Then there are x₀, y₀ ∈ ℝ such that x₀<sup>2</sup> + y₀<sup>2</sup> < 1 and (x ↦ f(x, y₀))′(x₀)<sup>2</sup> + (y ↦ f(x₀, y))′(y₀)<sup>2</sup> ≤ 16.

[Lean declaration](../PutnamBench/Decade1960B.lean#L605) · `PutnamBench.putnam_1967_b6`

## `putnam_1968_b1`

Let Ω be a type that is a *measure space*. Let W = *volume*(Ω). Assume that W is *a probability measure*. Let X and Y be functions from Ω to ℤ.

Suppose that X is *measurable*. Suppose that Y is *measurable*. Suppose that (the image of (all of Ω) under X) is *a finite set*. Suppose that (the image of (all of Ω) under Y) is *a finite set*.

Let k ∈ ℤ.

Then *answer to Putnam 1968 B1*(the *real value* of W(the preimage of {k} under X), the *real value* of W(the preimage of {k} under Y), the *real value* of W(the set of elements ω of Ω such that max(X(ω), Y(ω)) = k)) equals the *real value* of W(the set of elements ω of Ω such that min(X(ω), Y(ω)) = k).

[Lean declaration](../PutnamBench/Decade1960B.lean#L631) · `PutnamBench.putnam_1968_b1`

## `putnam_1968_b2`

Let G be a type that is a *group*.

Suppose that G is *finite*.

Let A ⊆ G.

Suppose that in ℚ, the *number of elements* of A > *number of elements of type*(G) / 2.

Let g be an element of G.

There is an element x of G with the following properties:
- x ∈ A.
- There is y ∈ A such that g = x · y.

[Lean declaration](../PutnamBench/Decade1960B.lean#L656) · `PutnamBench.putnam_1968_b2`

## `putnam_1968_b4`

Let f be a function from ℝ to ℝ.

Suppose that f is *continuous* and there is r ∈ ℝ such that ∫<sub>x ∈ *open ball*(0, y)</sub> f(x) dx → r as y → ∞.

Then there is r ∈ ℝ such that ∫<sub>x ∈ *open ball*(0, y) ∖ *open ball*(0, 1 / y)</sub> f(x − 1 / x) dx → r as y → ∞ and ∫<sub>x ∈ *open ball*(0, y)</sub> f(x) dx → r as y → ∞.

[Lean declaration](../PutnamBench/Decade1960B.lean#L672) · `PutnamBench.putnam_1968_b4`

## `putnam_1968_b5`

Let p ∈ ℕ.

Suppose that p is *a prime element*.

Then *answer to Putnam 1968 B5*(p) equals the *number of elements* of (the set of matrices M of size 2 × 2 over ℤ/p such that M(0, 0) + M(1, 1) = 1 and M(0, 0) · M(1, 1) − M(0, 1) · M(1, 0) = 0).

[Lean declaration](../PutnamBench/Decade1960B.lean#L686) · `PutnamBench.putnam_1968_b5`

## `putnam_1968_b6`

There is no sequence K of sets of rational numbers such that (K(n) *is compact* for every n ∈ ℕ) and for every set S of rational numbers, if S *is compact*, then there is n ∈ ℕ such that S ⊆ K(n).

[Lean declaration](../PutnamBench/Decade1960B.lean#L697) · `PutnamBench.putnam_1968_b6`

## `putnam_1969_b1`

Let n ∈ ℕ with n > 0.

Suppose that 24 ∣ n + 1.

Then 24 ∣ (the sum of d over all d ∈ *divisors*(n)).

[Lean declaration](../PutnamBench/Decade1960B.lean#L709) · `PutnamBench.putnam_1969_b1`

## `putnam_1969_b2`

For every n ∈ ℕ, let P(n) be the statement that for every type G that is a *group*, if G is *finite*, then for every function H from {0, …, n − 1} to *subgroups* of G, if (H(i) < ⊤ for every i ∈ {0, …, n − 1}), then (the union of (the *underlying set* of H(i)) over all i ∈ {0, …, n − 1}) ⊊ all of G.

All of the following hold:
- P(2).
- P(3) if and only if *answer to Putnam 1969 B2* is true.

[Lean declaration](../PutnamBench/Decade1960B.lean#L725) · `PutnamBench.putnam_1969_b2`

## `putnam_1969_b3`

Let T be a sequence of real numbers.

Suppose that for every n ≥ 1, T(n) · T(n + 1) = n. Suppose that T(n) / T(n + 1) → 1 as n → ∞.

Then π · T(1)<sup>2</sup> = 2.

[Lean declaration](../PutnamBench/Decade1960B.lean#L740) · `PutnamBench.putnam_1969_b3`

## `putnam_1969_b5`

Let a be a sequence of real numbers.

Suppose that a is *strictly increasing* and (a(x) > 0 for every x ∈ ℕ). Suppose that there is C ∈ ℝ such that ∑<sub>0 ≤ i < n</sub> 1 / a(i) → C as n → ∞.

Let k be the function from ℝ to ℕ defined by k(x) = the *number of elements* of {n ∈ ℕ : a(n) ≤ x}.

Then k(t) / t → 0 as t → ∞.

[Lean declaration](../PutnamBench/Decade1960B.lean#L782) · `PutnamBench.putnam_1969_b5`

## `putnam_1969_b6`

Let A be a matrix of size 3 × 2 over ℝ. Let B be a matrix of size 2 × 3 over ℝ. Let p be a function from {0, 1, 2} and {0, 1, 2} to ℝ.

Suppose that p(0, 0) = 8 and p(0, 1) = 2 and p(0, 2) = −2 and p(1, 0) = 2 and p(1, 1) = 5 and p(1, 2) = 4 and p(2, 0) = −2 and p(2, 1) = 4 and p(2, 2) = 5. Suppose that A · B = *matrix with entries*(p).

Then B · A = 9 · 1.

[Lean declaration](../PutnamBench/Decade1960B.lean#L803) · `PutnamBench.putnam_1969_b6`

## Declarations without a checked reading

- `PutnamBench.putnam_1969_b4`: no checked reading yet (Lean: elaboration error: failed to synthesize instance of type class)

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *continuous on* Y” stands for *continuous on*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *number of elements* of X” stands for *number of elements*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *a finite set* | `Set.Finite` |
| *a nonempty set* | `Set.Nonempty` |
| *a prime element* | `Prime` |
| *a probability measure* | `MeasureTheory.IsProbabilityMeasure` |
| *answer to Putnam 1963 B1* | `PutnamBench.putnam_1963_b1_solution` |
| *answer to Putnam 1963 B2* | `PutnamBench.putnam_1963_b2_solution` |
| *answer to Putnam 1963 B3* | `PutnamBench.putnam_1963_b3_solution` |
| *answer to Putnam 1964 B4* | `PutnamBench.putnam_1964_b4_solution` |
| *answer to Putnam 1965 B1* | `PutnamBench.putnam_1965_b1_solution` |
| *answer to Putnam 1968 B1* | `PutnamBench.putnam_1968_b1_solution` |
| *answer to Putnam 1968 B5* | `PutnamBench.putnam_1968_b5_solution` |
| *answer to Putnam 1969 B2* | `PutnamBench.putnam_1969_b2_solution` |
| *closure* | `closure` |
| *continuous* | `Continuous` |
| *continuous on* | `ContinuousOn` |
| *coprime* | `IsCoprime` |
| *cos* | `Real.cos` |
| *distance* | `Dist.dist` |
| *divisors* | `Nat.divisors` |
| *edge set* | `SimpleGraph.edgeSet` |
| *exp* | `Real.exp` |
| *false* | `Bool.false` |
| *finite* | `Finite` |
| *group* | `Group` |
| *inner product* | `Inner.inner` |
| *interior* | `interior` |
| *is bounded* | `Bornology.IsBounded` |
| *is closed* | `IsClosed` |
| *is compact* | `IsCompact` |
| *lcm* | `GCDMonoid.lcm` |
| *length* | `SimpleGraph.Walk.length` |
| *matrix with entries* | `Matrix.of` |
| *measurable* | `Measurable` |
| *measure space* | `MeasureTheory.MeasureSpace` |
| *nonempty* | `Nonempty` |
| *number of elements* | `Set.ncard` |
| *number of elements of type* | `Nat.card` |
| *open ball* | `Metric.ball` |
| *periodic* | `Function.Periodic` |
| *real value* | `ENNReal.toReal` |
| *same ray* | `SameRay` |
| *sign homomorphism* | `signHom` |
| *sign type* | `SignType` |
| *simple graph* | `SimpleGraph` |
| *sin* | `Real.sin` |
| *sphere* | `Metric.sphere` |
| *strictly increasing* | `StrictMono` |
| *subgroup* | `Subgroup` |
| *true* | `Bool.true` |
| *two operators and a set and a function answering Putnam 1965 B4* | `PutnamBench.putnam_1965_b4_solution` |
| *underlying set* | `SetLike.coe` |
| *volume* | `MeasureTheory.MeasureSpace.volume` |
| *walk* | `SimpleGraph.Walk` |
