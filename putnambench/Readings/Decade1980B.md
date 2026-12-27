# The 1980s, B problems (50 problems)

Declarations: PutnamBench/Decade1980B.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_1980_b1`

Let c ∈ ℝ.

The following holds if and only if c ∈ *answer to Putnam 1980 B1*:
- Let x ∈ ℝ. Then (exp(x) + exp(−x)) / 2 ≤ exp(c · x<sup>2</sup>).

[Lean declaration](../PutnamBench/Decade1980B.lean#L19) · `PutnamBench.putnam_1980_b1`

## `putnam_1980_b3`

Let a ∈ ℝ. Let u be a sequence of real numbers.

Suppose that u(0) = a and (u(n + 1) = 2 · u(n) − n<sup>2</sup> for every n ∈ ℕ).

The following holds if and only if a ∈ *answer to Putnam 1980 B3*:
- Let n ∈ ℕ. Then u(n) > 0.

[Lean declaration](../PutnamBench/Decade1980B.lean#L32) · `PutnamBench.putnam_1980_b3`

## `putnam_1980_b4`

Let T be a type. Let X be a finite set of elements of T. Let A be a function from {0, …, 1065} to finite sets of elements of T.

Suppose that #X ≥ 10. Suppose that for every i ∈ {0, …, 1065}, A(i) ⊆ X and in ℚ, #A(i) > (1 / 2) · #X.

Then there is a finite set Y of elements of T with the following properties:
- Y ⊆ X.
- #Y = 10.
- Let i ∈ {0, …, 1065}. Then there is y ∈ Y such that y ∈ A(i).

[Lean declaration](../PutnamBench/Decade1980B.lean#L48) · `PutnamBench.putnam_1980_b4`

## `putnam_1980_b5`

Let T be a set of real numbers equal to [0, 1]. Let P be a relation between real numbers and functions from ℝ to ℝ. Let convex be a property of functions from ℝ to ℝ. Let S be a function from ℝ to (sets of functions from ℝ to ℝ).

Suppose that for every t ∈ ℝ, for every function f from ℝ to ℝ, P(t, f) if and only if f(1) − 2 · f(2 / 3) + f(1 / 3) ≥ t · (f(2 / 3) − 2 · f(1 / 3) + f(0)). Suppose that for every function f from ℝ to ℝ, convex(f) if and only if (f(s · u + (1 − s) · v) ≤ s · f(u) + (1 − s) · f(v) for all u, v, s ∈ T). Suppose that S is given by S(t) = (the set of functions f from ℝ to ℝ such that (f(x) ≥ 0 for every x ∈ T) and f is *strictly increasing on* T and convex(f) and f is *continuous on* T and P(t, f)) for t ∈ ℝ.

Let t ∈ ℝ with t ≥ 0.

t is *an answer to Putnam 1980 B5* if and only if the following holds:
- Let f ∈ S(t). Let g ∈ S(t). Then f · g ∈ S(t).

[Lean declaration](../PutnamBench/Decade1980B.lean#L72) · `PutnamBench.putnam_1980_b5`

## `putnam_1980_b6`

Let G be a function from ℤ × ℤ to ℚ.

Suppose that for all d, n ∈ ℕ, if d ≤ n, then (if d = 1, then G((d, n)) = 1 / n) and (if d > 1, then G((d, n)) = (d / n) · (∑<sub>d ≤ i ≤ n</sub> G((d − 1, i − 1)))).

Let d and p be natural numbers.

Suppose that 1 < d ≤ p and p is *a prime element*.

Then p ∤ the *denominator* of G((d, p)).

[Lean declaration](../PutnamBench/Decade1980B.lean#L92) · `PutnamBench.putnam_1980_b6`

## `putnam_1981_b1`

Let f be the sequence of real numbers defined by f(n) = (1 / n<sup>5</sup>) · (∑<sub>1 ≤ h ≤ n</sub> ∑<sub>1 ≤ k ≤ n</sub> (5 · (h : ℝ)<sup>4</sup> − 18 · h<sup>2</sup> · k<sup>2</sup> + 5 · k<sup>4</sup>)).

Then f(m) → *answer to Putnam 1981 B1* as m → ∞.

[Lean declaration](../PutnamBench/Decade1980B.lean#L106) · `PutnamBench.putnam_1981_b1`

## `putnam_1981_b2`

For every tuple (r, s, t) in ℝ × ℝ × ℝ, write P((r, s, t)) for the statement that 1 ≤ r ≤ s and s ≤ t ≤ 4. Let f be the function from ℝ × ℝ × ℝ to ℝ defined by f(p) = ((r − 1)<sup>2</sup> + (s / r − 1)<sup>2</sup> + (t / s − 1)<sup>2</sup> + (4 / t − 1)<sup>2</sup>, where p = (r, s, t)).

Then *answer to Putnam 1981 B2* is the least y ∈ ℝ for which there are r, s, t ∈ ℝ such that P((r, s, t)) and f((r, s, t)) = y.

[Lean declaration](../PutnamBench/Decade1980B.lean#L122) · `PutnamBench.putnam_1981_b2`

## `putnam_1981_b3`

For every n ∈ ℕ, let P(n) be the statement that for every p ∈ ℕ, if (p is *prime* and p ∣ n<sup>2</sup> + 3), then there is k ∈ ℕ such that p ∣ k<sup>2</sup> + 3 and k<sup>2</sup> < n. Let n ∈ ℕ.

Then there is m ∈ ℕ such that m > n and P(m).

[Lean declaration](../PutnamBench/Decade1980B.lean#L139) · `PutnamBench.putnam_1981_b3`

## `putnam_1981_b4`

Let VAB be a property of sets of matrices of size 5 × 7 over ℝ. Let Vrank be a relation between sets of matrices of size 5 × 7 over ℝ and natural numbers.

Suppose that for every set V of matrices of size 5 × 7 over ℝ, VAB(V) means that (for all A, B ∈ V, for all r, s ∈ ℝ, (r • A) + (s • B) ∈ V). Suppose that for every set V of matrices of size 5 × 7 over ℝ, for every k ∈ ℕ, Vrank(V, k) means that (there is A ∈ V such that the *rank* of A = k).

*answer to Putnam 1981 B4* is true if and only if the following holds:
- Let V be a set of matrices of size 5 × 7 over ℝ. Suppose that VAB(V). Suppose that Vrank(V, 0). Suppose that Vrank(V, 1). Suppose that Vrank(V, 2). Suppose that Vrank(V, 4). Suppose that Vrank(V, 5). Then Vrank(V, 3).

[Lean declaration](../PutnamBench/Decade1980B.lean#L161) · `PutnamBench.putnam_1981_b4`

## `putnam_1981_b5`

Let sumbits be a function from lists of natural numbers to ℤ. Let B be a sequence of integers.

Suppose that sumbits(bits) = ∑<sub>0 ≤ i < the *length* of bits</sub> bits[i] for every list bits of natural numbers. Suppose that for every n ∈ ℕ with n > 0, B(n) = sumbits(the digits of n in base 2 from right to left).

The following holds if and only if *answer to Putnam 1981 B5* is true:
- There is q ∈ ℚ such that exp(∑<sub>n ≥ 1</sub> B(n) / (n · (n + 1))) = q.

[Lean declaration](../PutnamBench/Decade1980B.lean#L183) · `PutnamBench.putnam_1981_b5`

## `putnam_1982_b2`

Let A be a function from ℝ × ℝ to ℕ. Let g and I be real numbers.

Suppose that A is given by A((x, y)) = the *number of elements* of (the set of pairs (m, n) in ℤ × ℤ such that m<sup>2</sup> + n<sup>2</sup> ≤ x<sup>2</sup> + y<sup>2</sup>) for a pair (x, y) in ℝ × ℝ. Suppose that g = ∑<sub>k = 0</sub><sup>∞</sup> exp(−(k<sup>2</sup>)). Suppose that I = ∫<sub>ℝ</sub> ∫<sub>ℝ</sub> A((x, y)) · exp(−(x<sup>2</sup>) − y<sup>2</sup>) dx dy.

Then I = *polynomial answer to Putnam 1982 B2*(g).

[Lean declaration](../PutnamBench/Decade1980B.lean#L202) · `PutnamBench.putnam_1982_b2`

## `putnam_1982_b3`

Let p be the sequence of real numbers defined by p(n) = (the *number of elements* of (the set of pairs (c, d) in {1, …, n} × {1, …, n} such that there is m ∈ ℕ such that m<sup>2</sup> = c + d)) / n<sup>2</sup>.

Then p(n) · √n → *answer to Putnam 1982 B3* as n → ∞.

[Lean declaration](../PutnamBench/Decade1980B.lean#L219) · `PutnamBench.putnam_1982_b3`

## `putnam_1982_b4`

For every finite set n of integers, let P(n) be the statement that n *has at least one element* and ((the product of i over all i ∈ n) ∣ (the product of (i + k) over all i ∈ n) for every k ∈ ℤ).

All of the following hold:
- The following holds if and only if *answer to Putnam 1982 B4* *holds in its first component*:
  - Let n be a finite set of integers. Suppose that P(n). Then 1 ∈ n or −1 ∈ n.
- The following holds if and only if *answer to Putnam 1982 B4* *holds in its second component*:
  - Let n be a finite set of integers. Suppose that P(n). Suppose that 0 < i for every i ∈ n. Then n = {1, …, (#n : ℤ)}.

[Lean declaration](../PutnamBench/Decade1980B.lean#L234) · `PutnamBench.putnam_1982_b4`

## `putnam_1982_b5`

Let T be a set of real numbers equal to (exp(exp(1)), ∞). Let S be a function from ℝ and ℕ to ℝ.

Suppose that for every x ∈ T, S(x, 0) = exp(1) and (S(x, n + 1) = log<sub>S(x, n)</sub>(x) for every n ∈ ℕ).

Let g be a function from ℝ to ℝ. Let x ∈ T.

Suppose that (there is L ∈ ℝ such that S(x, m) → L as m → ∞) and (S(t, m) → g(t) as m → ∞ for every t ∈ T).

Then g is *continuous on* T.

[Lean declaration](../PutnamBench/Decade1980B.lean#L252) · `PutnamBench.putnam_1982_b5`

## `putnam_1983_b2`

Let f be the function from ℕ<sup>+</sup> to ℕ defined by f(n) = the *number of elements* of (the set of *finite multisets* M over ℕ such that (for every m ∈ M, there is k ∈ ℕ such that m = 2<sup>k</sup>) and (*multiplicity*(m, M) ≤ 3 for every m ∈ M) and *sum of the elements*(M) = n).

*answer to Putnam 1983 B2* is true if and only if the following holds:
- There is a polynomial p over ℝ, depending only on f, with the following property. Let n ∈ ℕ<sup>+</sup>. Then ⌊p(↑↑n)⌋ = f(n).

[Lean declaration](../PutnamBench/Decade1980B.lean#L275) · `PutnamBench.putnam_1983_b2`

## `putnam_1983_b4`

Let f be a sequence of integers. Let a be a sequence of natural numbers.

Suppose that f is given by f(n) = n + ⌊√n⌋ for n ∈ ℕ. Suppose that a(0) > 0. Suppose that a(n + 1) = f(a(n)) for every n ∈ ℕ.

Then there are i ∈ ℕ and s ∈ ℤ such that a(i) = s<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade1980B.lean#L296) · `PutnamBench.putnam_1983_b4`

## `putnam_1983_b5`

Let dist_fun be the function from ℝ to ℝ defined by dist_fun(x) = min(x − ⌊x⌋, ⌈x⌉ − x).

Suppose that ∏<sub>1 ≤ n ≤ N</sub> ((2 · n / (2 · n − 1)) · (2 · n / (2 · n + 1))) → π / 2 as N → ∞.

Then (1 / n) · ∫<sub>1</sub><sup>n</sup> dist_fun(n / x) dx → *answer to Putnam 1983 B5* as n → ∞.

[Lean declaration](../PutnamBench/Decade1980B.lean#L314) · `PutnamBench.putnam_1983_b5`

## `putnam_1983_b6`

Let n ∈ ℕ with n > 0. Let α ∈ ℂ.

Suppose that α<sup>2<sup>n</sup> + 1</sup> − 1 = 0 and α ≠ 1.

Then there are polynomials p and q over ℤ such that p(α)<sup>2</sup> + q(α)<sup>2</sup> = −1.

[Lean declaration](../PutnamBench/Decade1980B.lean#L330) · `PutnamBench.putnam_1983_b6`

## `putnam_1984_b1`

Let f be a sequence of integers.

Suppose that for every n ∈ ℕ with n > 0, f(n) = ∑<sub>i : 1 ≤ i ≤ n</sub> i!.

Then with (P, Q) = *pair of polynomials answering Putnam 1984 B1*, for every n ≥ 1, f(n + 2) = P((n : ℝ)) · f(n + 1) + Q((n : ℝ)) · f(n).

[Lean declaration](../PutnamBench/Decade1980B.lean#L346) · `PutnamBench.putnam_1984_b1`

## `putnam_1984_b2`

Let f be a function from ℝ and ℝ to ℝ.

Suppose that for all u, v ∈ ℝ, f(u, v) = (u − v)<sup>2</sup> + (√(2 − u<sup>2</sup>) − 9 / v)<sup>2</sup>.

Then *answer to Putnam 1984 B2* is the least y ∈ ℝ for which there are a member u of the open interval (0, √2) and v ∈ ℝ such that v > 0 and f(u, v) = y.

[Lean declaration](../PutnamBench/Decade1980B.lean#L360) · `PutnamBench.putnam_1984_b2`

## `putnam_1984_b3`

The following holds if and only if *answer to Putnam 1984 B3* is true:
- Let F be a finite type. Suppose that (the number of elements of F) ≥ 2. Then there is a function mul from F and F to F, depending only on F, with the following property. Let x, y and z be elements of F. All of the following hold:
  - Suppose that mul(x, z) = mul(y, z). Then x = y.
  - mul(x, mul(y, z)) ≠ mul(mul(x, y), z).

[Lean declaration](../PutnamBench/Decade1980B.lean#L372) · `PutnamBench.putnam_1984_b3`

## `putnam_1984_b5`

Let m ∈ ℕ with m > 0. Let d be a sequence of natural numbers. Let sumbits be a function from lists of natural numbers to ℕ.

Suppose that sumbits(bits) = ∑<sub>0 ≤ i < the *length* of bits</sub> bits[i] for every list bits of natural numbers. Suppose that d(k) = sumbits(the digits of k in base 2 from right to left) for every k ∈ ℕ.

Then with (a, f, g) = *integer and two polynomials answering Putnam 1984 B5*, in ℝ, ∑<sub>k : 0 ≤ k ≤ (2<sup>m</sup> − 1)₊</sub> (−1)<sup>d(k)</sup> · k<sup>m</sup> = (−1)<sup>m</sup> · a<sup>f((m : ℝ))</sup> · g(m)!.

[Lean declaration](../PutnamBench/Decade1980B.lean#L388) · `PutnamBench.putnam_1984_b5`

## `putnam_1985_b1`

Let p be the function from ({0, …, 4} → ℤ) to ℝ[X] defined by p(m) = ∏<sub>0 ≤ i < 5</sub> (X − m(i)). Let numnzcoeff be the function from ℝ[X] to ℕ defined by numnzcoeff(q) = #{j ∈ {0, 1, …, (the *natural degree* of q)} : the coefficient of degree j in q ≠ 0}.

All of the following hold:
- *answer to Putnam 1985 B1* is *injective*.
- Let m be a function from {0, …, 4} to ℤ. Suppose that m is injective. Then numnzcoeff(p(*answer to Putnam 1985 B1*)) ≤ numnzcoeff(p(m)).

[Lean declaration](../PutnamBench/Decade1980B.lean#L408) · `PutnamBench.putnam_1985_b1`

## `putnam_1985_b2`

Let f be a sequence of polynomials over ℕ.

Suppose that f(0) = 1. Suppose that for every n ≥ 1, (the value of f(n) at 0) = 0. Suppose that the derivative of f(n + 1) = (n + 1) · *composition*(f(n), X + 1) for every n ∈ ℕ.

Then *factorization*(the value of f(100) at 1) = *answer to Putnam 1985 B2*.

[Lean declaration](../PutnamBench/Decade1980B.lean#L426) · `PutnamBench.putnam_1985_b2`

## `putnam_1985_b3`

Let a be a sequence of sequences of natural numbers.

Suppose that for all m, n ∈ ℕ, a(m, n) > 0. Suppose that for every k ∈ ℕ with k > 0, the *cardinality* of (the set of pairs (m, n) in ℕ × ℕ such that m, n > 0 and a(m, n) = k) is 8.

Then there are m, n ∈ ℕ such that m, n > 0 and a(m, n) > m · n.

[Lean declaration](../PutnamBench/Decade1980B.lean#L442) · `PutnamBench.putnam_1985_b3`

## `putnam_1985_b5`

Suppose that ∫<sub>x ∈ all of ℝ</sub> exp(−(x<sup>2</sup>)) dx = √π.

Then ∫<sub>t ∈ (0, ∞)</sub> t<sup>−(1 : ℝ) / 2</sup> · exp(−1985 · (t + t<sup>−(1 : ℝ)</sup>)) dt = *answer to Putnam 1985 B5*.

[Lean declaration](../PutnamBench/Decade1980B.lean#L456) · `PutnamBench.putnam_1985_b5`

## `putnam_1985_b6`

Let n ∈ ℕ with n > 0. Let G be a finite set of matrices of size n × n over ℝ.

Suppose that (g · h ∈ G for all g, h ∈ G) and 1 ∈ G and for every g ∈ G, there is h ∈ G such that g · h = 1. Suppose that (the sum of (the *trace* of M) over all M ∈ G) = 0.

Then (the sum of M over all M ∈ G) = 0.

[Lean declaration](../PutnamBench/Decade1980B.lean#L471) · `PutnamBench.putnam_1985_b6`

## `putnam_1986_b1`

Let b and h be real numbers.

Suppose that b, h > 0 and b<sup>2</sup> + h<sup>2</sup> = 2<sup>2</sup>. Suppose that b · h = 0.5 · b · (1 − h / 2).

Then h = *answer to Putnam 1986 B1*.

[Lean declaration](../PutnamBench/Decade1980B.lean#L489) · `PutnamBench.putnam_1986_b1`

## `putnam_1986_b2`

(the set of tuples T in ℂ × ℂ × ℂ such that there are x, y, z ∈ ℂ such that T = (x − y, y − z, z − x) and x · (x − 1) + 2 · y · z = y · (y − 1) + 2 · z · x and y · (y − 1) + 2 · z · x = z · (z − 1) + 2 · x · y) = *answer to Putnam 1986 B2*.

[Lean declaration](../PutnamBench/Decade1980B.lean#L502) · `PutnamBench.putnam_1986_b2`

## `putnam_1986_b3`

Let n and p be natural numbers.

Suppose that n, p > 0. Suppose that p is *prime*.

For all polynomials f and g over ℤ and every m ∈ ℤ, let cong(f, g, m) be the statement that m ∣ the coefficient of degree i in (f − g) for every i ∈ ℕ. Let f, g, h, r and s be polynomials over ℤ.

Suppose that cong(r · f + s · g, 1, p). Suppose that cong(f · g, h, p).

Then there are polynomials F and G over ℤ such that cong(F, f, p) and cong(G, g, p) and cong(F · G, h, p<sup>n</sup>).

[Lean declaration](../PutnamBench/Decade1980B.lean#L519) · `PutnamBench.putnam_1986_b3`

## `putnam_1986_b4`

Let G be a function from ℝ to ℝ.

Suppose that for every r ∈ ℝ, there are m, n ∈ ℤ such that G(r) = |r − √(m<sup>2</sup> + 2 · n<sup>2</sup>)|. Suppose that for every r ∈ ℝ, for all m, n ∈ ℤ, G(r) ≤ |r − √(m<sup>2</sup> + 2 · n<sup>2</sup>)|.

Then G(x) → 0 as x → ∞ if and only if *answer to Putnam 1986 B4* is true.

[Lean declaration](../PutnamBench/Decade1980B.lean#L540) · `PutnamBench.putnam_1986_b4`

## `putnam_1986_b5`

Let f be a polynomial in 3 variables over ℝ. Let perms be a set of sets of polynomials in 3 variables over ℝ.

Suppose that f = X<sub>0</sub><sup>2</sup> + X<sub>1</sub><sup>2</sup> + X<sub>2</sub><sup>2</sup> + X<sub>0</sub> · X<sub>1</sub> · X<sub>2</sub>. Suppose that perms = {{X<sub>0</sub>, X<sub>1</sub>, X<sub>2</sub>}, {X<sub>0</sub>, −X<sub>1</sub>, −X<sub>2</sub>}, {−X<sub>0</sub>, X<sub>1</sub>, −X<sub>2</sub>}, {−X<sub>0</sub>, −X<sub>1</sub>, X<sub>2</sub>}}.

*answer to Putnam 1986 B5* is true if and only if the following holds:
- Let pqr be a function from {0, 1, 2} to polynomials in 3 variables over ℝ. Suppose that f((i ↦ *evaluation at the point*(xyz)(pqr(i)))) = f(xyz) for every function xyz from {0, 1, 2} to ℝ. Then {pqr(0), pqr(1), pqr(2)} ∈ perms.

[Lean declaration](../PutnamBench/Decade1980B.lean#L559) · `PutnamBench.putnam_1986_b5`

## `putnam_1986_b6`

Let n ∈ ℕ with n > 0. Let F be a type that is a *field*. Let A, B, C and D be matrices of size n × n over F.

Suppose that A · *transpose*(B) is *symmetric* and C · *transpose*(D) is *symmetric*. Suppose that A · *transpose*(D) − B · *transpose*(C) = 1.

Then *transpose*(A) · D − *transpose*(C) · B = 1.

[Lean declaration](../PutnamBench/Decade1980B.lean#L580) · `PutnamBench.putnam_1986_b6`

## `putnam_1987_b1`

∫<sub>2</sub><sup>4</sup> √*ln*(9 − x) / (√*ln*(9 − x) + √*ln*(x + 3)) dx = *answer to Putnam 1987 B1*.

[Lean declaration](../PutnamBench/Decade1980B.lean#L596) · `PutnamBench.putnam_1987_b1`

## `putnam_1987_b2`

Let r and s be natural numbers.

For every t ≥ r + s, in ℚ, ∑<sub>i : i ∈ {0, 1, …, s}</sub> (s choose i) / (t choose r + i) = (t + 1) / ((t + 1 − s) · ((t − s)₊ choose r)).

[Lean declaration](../PutnamBench/Decade1980B.lean#L607) · `PutnamBench.putnam_1987_b2`

## `putnam_1987_b3`

Let F be a type that is a *field*.

Suppose that (1 : F) + 1 ≠ 0.

Then (the set of pairs (x, y) in F × F such that x<sup>2</sup> + y<sup>2</sup> = 1) = {(1, 0)} ∪ (the set of pairs p in F × F such that there is r ∈ (the set of elements r' of F such that r'<sup>2</sup> ≠ −1) such that ((r<sup>2</sup> − 1) / (r<sup>2</sup> + 1), 2 · r / (r<sup>2</sup> + 1)) = p).

[Lean declaration](../PutnamBench/Decade1980B.lean#L620) · `PutnamBench.putnam_1987_b3`

## `putnam_1987_b4`

Let x be a sequence of real numbers. Let y be a sequence of real numbers.

Suppose that (x(1), y(1)) = (0.8, 0.6). Suppose that for every n ≥ 1, x(n + 1) = x(n) · *cos*(y(n)) − y(n) · *sin*(y(n)). Suppose that for every n ≥ 1, y(n + 1) = x(n) · *sin*(y(n)) + y(n) · *cos*(y(n)).

Then with (existsx, limx, existsy, limy) = *answer to Putnam 1987 B4*, (if (there is c ∈ ℝ such that x(m) → c as m → ∞), then existsx holds) and (if existsx holds, then x(m) → limx as m → ∞) and (if (there is c ∈ ℝ such that y(m) → c as m → ∞), then existsy holds) and (if existsy holds, then y(m) → limy as m → ∞).

[Lean declaration](../PutnamBench/Decade1980B.lean#L640) · `PutnamBench.putnam_1987_b4`

## `putnam_1987_b5`

Let n ∈ ℕ with n > 0. Let M be a matrix of size (2 · n) × n over ℂ.

Suppose that for every matrix z of size 1 × (2 · n) over ℂ, if z · M = 0 and if (it is not the case that z(0, i) = 0 for every i ∈ {0, …, 2 · n − 1}), then there is i ∈ {0, …, 2 · n − 1} such that Im(z(0, i)) ≠ 0.

Let r be a matrix of size (2 · n) × 1 over ℝ.

There is a matrix w of size n × 1 over ℂ, depending only on n, M and r, with the following property.

Let i ∈ {0, …, 2 · n − 1}.

Then Re((M · w)(i, 0)) = r(i, 0).

[Lean declaration](../PutnamBench/Decade1980B.lean#L661) · `PutnamBench.putnam_1987_b5`

## `putnam_1987_b6`

Let p ∈ ℕ. Let F be a finite type that is a *field*. Let S ⊆ F.

Suppose that p is *odd* and *prime*. Suppose that (the number of elements of F) = p<sup>2</sup>. Suppose that x ≠ 0 for every x ∈ S. Suppose that the *number of elements* of S = ((p<sup>2</sup> − 1) / 2 rounded down). Suppose that for every element a of F with a ≠ 0, either a ∈ S or −a ∈ S, but not both.

Then the *number of elements* of (S ∩ (the set of elements x of F such that there is a ∈ S such that x = 2 · a)) is *even*.

[Lean declaration](../PutnamBench/Decade1980B.lean#L682) · `PutnamBench.putnam_1987_b6`

## `putnam_1988_b1`

Let a ∈ ℤ with a ≥ 2. Let b ∈ ℤ with b ≥ 2.

Then there are x, y, z ∈ ℤ such that x, y, z > 0 and a · b = x · y + x · z + y · z + 1.

[Lean declaration](../PutnamBench/Decade1980B.lean#L699) · `PutnamBench.putnam_1988_b1`

## `putnam_1988_b2`

The following holds if and only if *answer to Putnam 1988 B2* is true:
- Let x and y be real numbers. Suppose that y ≥ 0 and y · (y + 1) ≤ (x + 1)<sup>2</sup>. Then y · (y − 1) ≤ x<sup>2</sup>.

[Lean declaration](../PutnamBench/Decade1980B.lean#L709) · `PutnamBench.putnam_1988_b2`

## `putnam_1988_b3`

Let r be a function from ℤ to ℝ.

Suppose that for every n ∈ ℤ with n ≥ 1, (there are c, d ∈ ℤ such that (c, d ≥ 0) and c + d = n and r(n) = |c − d · √3|) and for all c, d ∈ ℤ, if (c, d ≥ 0 and c + d = n), then |c − d · √3| ≥ r(n).

Then *answer to Putnam 1988 B3* is the least g ∈ ℝ such that g > 0 and for every n ∈ ℤ with n ≥ 1, r(n) ≤ g.

[Lean declaration](../PutnamBench/Decade1980B.lean#L725) · `PutnamBench.putnam_1988_b3`

## `putnam_1988_b4`

Let a be a sequence of real numbers. For every sequence a' of real numbers, let IsPosConv(a') be the statement that (for every n ≥ 1, a'(n) > 0) and there is s ∈ ℝ such that ∑<sub>n : 1 ≤ n ≤ N</sub> a'(n) → s as N → ∞.

Suppose that IsPosConv(a).

Then IsPosConv((n ↦ a(n)<sup>(n : ℝ) / (n + 1)</sup>)).

[Lean declaration](../PutnamBench/Decade1980B.lean#L745) · `PutnamBench.putnam_1988_b4`

## `putnam_1988_b5`

Let n ∈ ℕ with n > 0. Let Mₙ be a matrix of size (2 · n + 1) × (2 · n + 1) over ℝ.

Suppose that for all i, j ∈ {0, …, (2 · n)}, Mₙ(i, j) = −Mₙ(j, i). Suppose that for all i, j ∈ {0, …, (2 · n)}, if ((in ℤ, 1 ≤ i − j) and in ℤ, i − j ≤ n), then Mₙ(i, j) = 1. Suppose that for all i, j ∈ {0, …, (2 · n)}, if (in ℤ, i − j > n), then Mₙ(i, j) = −1.

Then *answer to Putnam 1988 B5*(n) equals the *rank* of Mₙ.

[Lean declaration](../PutnamBench/Decade1980B.lean#L765) · `PutnamBench.putnam_1988_b5`

## `putnam_1988_b6`

Let trinums denote {t ∈ ℤ : there is n ∈ ℤ such that t ≥ 0 and t = (n · (n + 1) / 2 rounded down)}.

Then the *cardinality* of (the set of pairs (m, n) in ℤ × ℤ such that for every t ∈ ℤ with t > 0, m · t + n ∈ trinums if and only if t ∈ trinums) = ⊤.

[Lean declaration](../PutnamBench/Decade1980B.lean#L781) · `PutnamBench.putnam_1988_b6`

## `putnam_1989_b1`

Let square, Scloser and perimeter be sets of vectors in ℝ<sup>2</sup>. Let K be the area of Scloser. Let U be the area of square. Let center ∈ ℝ<sup>2</sup>.

Suppose that square = {p ∈ ℝ<sup>2</sup> : p(i) ∈ [0, 1] for every element i of {0, 1}}. Suppose that perimeter = (the set of p ∈ square such that p(0) = 0 or p(0) = 1 or p(1) = 0 or p(1) = 1). Suppose that center = *vector with Lp norm*(2, the constant function (1 / 2)). Suppose that Scloser = (the set of p ∈ square such that *distance*(p, center) < *distance*(p, q) for every q ∈ perimeter).

Then with (a, b, c, d) = *four integers answering Putnam 1989 B1*, b, d > 0 and (there is no n ∈ ℤ such that n<sup>2</sup> = b) and K / U = (a · √b + c) / d.

[Lean declaration](../PutnamBench/Decade1980B.lean#L801) · `PutnamBench.putnam_1989_b1`

## `putnam_1989_b2`

The following holds if and only if *answer to Putnam 1989 B2* is true:
- Let S be a type that is *nonempty*. Assume that S is a *semigroup*. Assume that S is *cancellative*. Suppose that (the set of elements s of S such that there is n ∈ ℕ such that ((t ↦ a · t) applied n times to a) = s) is *a finite set* for every element a of S. Then there is an element e of S, depending only on S, with the following property. Let x be an element of S. All of the following hold:
  - e · x = x.
  - x · e = x.
  - There is an element y of S such that x · y = e and y · x = e.

[Lean declaration](../PutnamBench/Decade1980B.lean#L822) · `PutnamBench.putnam_1989_b2`

## `putnam_1989_b3`

Let f be a function from ℝ to ℝ.

Suppose that f is differentiable. Suppose that for every x ∈ ℝ with x > 0, f′(x) = −3 · f(x) + 6 · f(2 · x). Suppose that for every x ∈ ℝ with x ≥ 0, |f(x)| ≤ exp(−√x).

Let μ be a sequence of real numbers.

Suppose that μ(n) = ∫<sub>x ∈ (0, ∞)</sub> x<sup>n</sup> · f(x) dx for every n ∈ ℕ.

All of the following hold:
- μ(n) = *answer to Putnam 1989 B3*(n, μ(0)) for every n ∈ ℕ.
- There is L ∈ ℝ such that μ(n) · 3<sup>n</sup> / n! → L as n → ∞.
- Suppose that μ(n) · 3<sup>n</sup> / n! → 0 as n → ∞. Then μ(0) = 0.

[Lean declaration](../PutnamBench/Decade1980B.lean#L843) · `PutnamBench.putnam_1989_b3`

## `putnam_1989_b4`

The following holds if and only if *answer to Putnam 1989 B4* is true:
- There is a type S with the following properties:
  - S is *countable*.
  - S is an infinite type.
  - There is a set C of subsets of S with the following properties:
    - C is not *set countable*.
    - R ≠ ∅ for every R ∈ C.
    - Let A ∈ C. Let B ∈ C. Suppose that A ≠ B. Then A ∩ B is *a finite set*.

[Lean declaration](../PutnamBench/Decade1980B.lean#L867) · `PutnamBench.putnam_1989_b4`

## `putnam_1989_b6`

Let n ∈ ℕ. Assume that n is *nonzero*. Let I be a function from ({0, …, n − 1} → ℝ) to ({0, …, (n + 1)} → ℝ).

Suppose that I(x) = *prepend*(0, *append*(x, 1)) for every function x from {0, …, n − 1} to ℝ.

Let X be a set of functions from {0, …, n − 1} to ℝ.

Suppose that for every function x from {0, …, n − 1} to ℝ, x ∈ X if and only if (0 < x(0) and x(−1 (mod n)) < 1 and x is *strictly increasing*).

Let S be a function from (ℝ → ℝ) and ({0, …, (n + 1)} → ℝ) to ℝ.

Suppose that for every function f from ℝ to ℝ, S(f, x) = ∑<sub>0 ≤ i < n + 1</sub> (x(*successor*(i)) − x(*inclusion*(i))) · f(x(*successor*(i))) for every function x from {0, …, (n + 1)} to ℝ.

Then there is a polynomial P over ℝ with the following properties:
- *degree*(P) = n.
- P(t) ∈ [0, 1] for every t ∈ [0, 1].
- Let f be a function from ℝ to ℝ. Suppose that f(1) = 0. Suppose that f is *continuous on* [0, 1]. Then *integral*(*conditional measure*(*volume*, X), (x ↦ S(f, I(x)))) = ∫<sub>0</sub><sup>1</sup> f(t) · P(t) dt.

[Lean declaration](../PutnamBench/Decade1980B.lean#L893) · `PutnamBench.putnam_1989_b6`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *continuous on* Y” stands for *continuous on*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *a finite set* | `Set.Finite` |
| *a prime element* | `Prime` |
| *an answer to Putnam 1980 B5* | `PutnamBench.putnam_1980_b5_solution` |
| *answer to Putnam 1980 B1* | `PutnamBench.putnam_1980_b1_solution` |
| *answer to Putnam 1980 B3* | `PutnamBench.putnam_1980_b3_solution` |
| *answer to Putnam 1981 B1* | `PutnamBench.putnam_1981_b1_solution` |
| *answer to Putnam 1981 B2* | `PutnamBench.putnam_1981_b2_solution` |
| *answer to Putnam 1981 B4* | `PutnamBench.putnam_1981_b4_solution` |
| *answer to Putnam 1981 B5* | `PutnamBench.putnam_1981_b5_solution` |
| *answer to Putnam 1982 B3* | `PutnamBench.putnam_1982_b3_solution` |
| *answer to Putnam 1982 B4* | `PutnamBench.putnam_1982_b4_solution` |
| *answer to Putnam 1983 B2* | `PutnamBench.putnam_1983_b2_solution` |
| *answer to Putnam 1983 B5* | `PutnamBench.putnam_1983_b5_solution` |
| *answer to Putnam 1984 B2* | `PutnamBench.putnam_1984_b2_solution` |
| *answer to Putnam 1984 B3* | `PutnamBench.putnam_1984_b3_solution` |
| *answer to Putnam 1985 B1* | `PutnamBench.putnam_1985_b1_solution` |
| *answer to Putnam 1985 B2* | `PutnamBench.putnam_1985_b2_solution` |
| *answer to Putnam 1985 B5* | `PutnamBench.putnam_1985_b5_solution` |
| *answer to Putnam 1986 B1* | `PutnamBench.putnam_1986_b1_solution` |
| *answer to Putnam 1986 B2* | `PutnamBench.putnam_1986_b2_solution` |
| *answer to Putnam 1986 B4* | `PutnamBench.putnam_1986_b4_solution` |
| *answer to Putnam 1986 B5* | `PutnamBench.putnam_1986_b5_solution` |
| *answer to Putnam 1987 B1* | `PutnamBench.putnam_1987_b1_solution` |
| *answer to Putnam 1987 B4* | `PutnamBench.putnam_1987_b4_solution` |
| *answer to Putnam 1988 B2* | `PutnamBench.putnam_1988_b2_solution` |
| *answer to Putnam 1988 B3* | `PutnamBench.putnam_1988_b3_solution` |
| *answer to Putnam 1988 B5* | `PutnamBench.putnam_1988_b5_solution` |
| *answer to Putnam 1989 B2* | `PutnamBench.putnam_1989_b2_solution` |
| *answer to Putnam 1989 B3* | `PutnamBench.putnam_1989_b3_solution` |
| *answer to Putnam 1989 B4* | `PutnamBench.putnam_1989_b4_solution` |
| *append* | `Fin.snoc` |
| *cancellative* | `IsCancelMul` |
| *cardinality* | `Set.encard` |
| *composition* | `Polynomial.comp` |
| *conditional measure* | `ProbabilityTheory.cond` |
| *continuous on* | `ContinuousOn` |
| *cos* | `Real.cos` |
| *countable* | `Countable` |
| *degree* | `Polynomial.degree` |
| *denominator* | `Rat.den` |
| *distance* | `Dist.dist` |
| *evaluation at the point* | `MvPolynomial.eval` |
| *even* | `Even` |
| *factorization* | `Nat.factorization` |
| *field* | `Field` |
| *finite multiset* | `Multiset` |
| *four integers answering Putnam 1989 B1* | `PutnamBench.putnam_1989_b1_solution` |
| *has at least one element* | `Finset.Nonempty` |
| *holds in its first component* | `Prod.fst` |
| *holds in its second component* | `Prod.snd` |
| *inclusion* | `Fin.castSucc` |
| *injective* | `Function.Injective` |
| *integer and two polynomials answering Putnam 1984 B5* | `PutnamBench.putnam_1984_b5_solution` |
| *integral* | `MeasureTheory.integral` |
| *length* | `List.length` |
| *ln* | `Real.log` |
| *multiplicity* | `Multiset.count` |
| *natural degree* | `Polynomial.natDegree` |
| *nonempty* | `Nonempty` |
| *nonzero* | `NeZero` |
| *number of elements* | `Set.ncard` |
| *odd* | `Odd` |
| *pair of polynomials answering Putnam 1984 B1* | `PutnamBench.putnam_1984_b1_solution` |
| *polynomial answer to Putnam 1982 B2* | `PutnamBench.putnam_1982_b2_solution` |
| *prepend* | `Fin.cons` |
| *prime* | `Nat.Prime` |
| *rank* | `Matrix.rank` |
| *semigroup* | `Semigroup` |
| *set countable* | `Set.Countable` |
| *sin* | `Real.sin` |
| *strictly increasing* | `StrictMono` |
| *strictly increasing on* | `StrictMonoOn` |
| *successor* | `Fin.succ` |
| *sum of the elements* | `Multiset.sum` |
| *symmetric* | `Matrix.IsSymm` |
| *trace* | `Matrix.trace` |
| *transpose* | `Matrix.transpose` |
| *vector with Lp norm* | `WithLp.toLp` |
| *volume* | `MeasureTheory.MeasureSpace.volume` |
