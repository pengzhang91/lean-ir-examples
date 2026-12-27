# Test set: AIME and IMO, 35 problems

Declarations: MiniF2F/Test.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## aime_1983_p1

Let x, y, z and w be natural numbers. Let L = *log*(w).

Suppose that x, y, z > 1. Suppose that 0 ≤ w. Suppose that L / *log*(x) = 24. Suppose that L / *log*(y) = 40. Suppose that L / *log*(x · y · z) = 12.

Then L / *log*(z) = 60.

[Lean declaration](../MiniF2F/Test.lean#L789) · `MiniF2F.Test.aime_1983_p1`

## aime_1983_p2

Let p ∈ ℝ. Let f be a function from ℝ to ℝ.

Suppose that 0 < p < 15. Suppose that f(x) = |x − p| + |x − 15| + |x − p − 15| for every x ∈ ℝ.

Then 15 is the *least element* of (the image of the closed interval [p, 15] under f).

[Lean declaration](../MiniF2F/Test.lean#L1725) · `MiniF2F.Test.aime_1983_p2`

## aime_1983_p3

Let f be a function from ℝ to ℝ.

Suppose that f(x) = x<sup>2</sup> + (18 · x + 30) − 2 · √(x<sup>2</sup> + (18 · x + 45)) for every x ∈ ℝ.

Let h₁ be a *finite enumeration* over (members of (the preimage of {0} under f)).

Then (the product of x over all x ∈ *finite set of*((the preimage of {0} under f))) = 20.

[Lean declaration](../MiniF2F/Test.lean#L1531) · `MiniF2F.Test.aime_1983_p3`

## aime_1984_p1

Let u be a sequence of rational numbers.

Suppose that u(n + 1) = u(n) + 1 for every n ∈ ℕ. Suppose that (the sum of u(k + 1) over all k ∈ {0, 1, …, 97}) = 137.

Then (the sum of u(2 · (k + 1)) over all k ∈ {0, 1, …, 48}) = 93.

[Lean declaration](../MiniF2F/Test.lean#L1322) · `MiniF2F.Test.aime_1984_p1`

## aime_1984_p7

Let f be a function from ℤ to ℤ.

Suppose that for every n ∈ ℤ with 1000 ≤ n, f(n) = n − 3. Suppose that for every n ∈ ℤ with n < 1000, f(n) = f(f(n + 5)).

Then f(84) = 997.

[Lean declaration](../MiniF2F/Test.lean#L1523) · `MiniF2F.Test.aime_1984_p7`

## aime_1987_p5

Let x and y be integers.

Suppose that y<sup>2</sup> + 3 · (x<sup>2</sup> · y<sup>2</sup>) = 30 · x<sup>2</sup> + 517.

Then 3 · (x<sup>2</sup> · y<sup>2</sup>) = 588.

[Lean declaration](../MiniF2F/Test.lean#L1015) · `MiniF2F.Test.aime_1987_p5`

## aime_1988_p8

Let f be a sequence of sequences of real numbers.

Suppose that for every x ∈ ℕ with 0 < x, f(x, x) = x. Suppose that for all natural numbers x and y, if (x, y > 0), then f(x, y) = f(y, x). Suppose that for all natural numbers x and y, if (x, y > 0), then (x + y) · f(x, y) = y · f(x, x + y).

Then f(14, 52) = 364.

[Lean declaration](../MiniF2F/Test.lean#L1499) · `MiniF2F.Test.aime_1988_p8`

## aime_1989_p8

Let a, b, c, d, e, f and g be real numbers.

Suppose that a + 4 · b + 9 · c + 16 · d + 25 · e + 36 · f + 49 · g = 1. Suppose that 4 · a + 9 · b + 16 · c + 25 · d + 36 · e + 49 · f + 64 · g = 12. Suppose that 9 · a + 16 · b + 25 · c + 36 · d + 49 · e + 64 · f + 81 · g = 123.

Then 16 · a + 25 · b + 36 · c + 49 · d + 64 · e + 81 · f + 100 · g = 334.

[Lean declaration](../MiniF2F/Test.lean#L1747) · `MiniF2F.Test.aime_1989_p8`

## aime_1990_p4

Let x ∈ ℝ.

Suppose that 0 < x. Suppose that x<sup>2</sup> − 10 · x − 29 ≠ 0. Suppose that x<sup>2</sup> − 10 · x − 45 ≠ 0. Suppose that x<sup>2</sup> − 10 · x − 69 ≠ 0. Suppose that 1 / (x<sup>2</sup> − 10 · x − 29) + 1 / (x<sup>2</sup> − 10 · x − 45) − 2 / (x<sup>2</sup> − 10 · x − 69) = 0.

Then x = 13.

[Lean declaration](../MiniF2F/Test.lean#L1705) · `MiniF2F.Test.aime_1990_p4`

## aime_1990_p15

Let a, b, x and y be real numbers.

Suppose that a · x + b · y = 3. Suppose that a · x<sup>2</sup> + b · y<sup>2</sup> = 7. Suppose that a · x<sup>3</sup> + b · y<sup>3</sup> = 16. Suppose that a · x<sup>4</sup> + b · y<sup>4</sup> = 42.

Then a · x<sup>5</sup> + b · y<sup>5</sup> = 20.

[Lean declaration](../MiniF2F/Test.lean#L1630) · `MiniF2F.Test.aime_1990_p15`

## aime_1991_p9

Let x ∈ ℝ. Let m ∈ ℚ.

Suppose that 1 / *cos*(x) + *tan*(x) = 22 / 7. Suppose that 1 / *sin*(x) + 1 / *tan*(x) = *rational as real*(m).

Then (the *denominator* of m) + (the *numerator* of m) = 44.

[Lean declaration](../MiniF2F/Test.lean#L1688) · `MiniF2F.Test.aime_1991_p9`

## aime_1994_p3

Let f be a function from ℤ to ℤ.

Suppose that f(x) + f(x − 1) = x<sup>2</sup> for every x ∈ ℤ. Suppose that f(19) = 94.

Then f(94) mod 1000 = 561.

[Lean declaration](../MiniF2F/Test.lean#L1045) · `MiniF2F.Test.aime_1994_p3`

## aime_1995_p7

Let k, m and n be natural numbers. Let t ∈ ℝ.

Suppose that k, m, n > 0. Suppose that *gcd*(m, n) = 1. Suppose that (1 + *sin*(t)) · (1 + *cos*(t)) = 5 / 4. Suppose that (1 − *sin*(t)) · (1 − *cos*(t)) = m / n − √k.

Then k + m + n = 27.

[Lean declaration](../MiniF2F/Test.lean#L1767) · `MiniF2F.Test.aime_1995_p7`

## aime_1997_p9

Let a ∈ ℝ.

Suppose that 0 < a. Suppose that 1 / a − ⌊(1 / a)⌋ = a<sup>2</sup> − ⌊a<sup>2</sup>⌋. Suppose that 2 < a<sup>2</sup>. Suppose that a<sup>2</sup> < 3.

Then a<sup>12</sup> − 144 · (1 / a) = 233.

[Lean declaration](../MiniF2F/Test.lean#L965) · `MiniF2F.Test.aime_1997_p9`

## aime_1999_p11

Let m ∈ ℚ.

Suppose that 0 < m. Suppose that (the sum of *sin*(5 · (k : ℝ) · *π* / 180) over all k ∈ ℕ with 1 ≤ k ≤ 35) = *tan*(*rational as real*(m) · *π* / 180). Suppose that in ℝ, (the *numerator* of m) / (the *denominator* of m) < 90.

Then in ℤ, (the *denominator* of m) + (the *numerator* of m) = 177.

[Lean declaration](../MiniF2F/Test.lean#L1661) · `MiniF2F.Test.aime_1999_p11`

## imo_1959_p1

Let n ∈ ℕ.

Suppose that 0 < n.

Then *gcd*(21 · n + 4, 14 · n + 3) = 1.

[Lean declaration](../MiniF2F/Test.lean#L989) · `MiniF2F.Test.imo_1959_p1`

## imo_1960_p2

{x ∈ ℝ : 0 ≤ 1 + 2 · x and (1 − √(1 + 2 · x))<sup>2</sup> ≠ 0 and 4 · x<sup>2</sup> / (1 − √(1 + 2 · x))<sup>2</sup> < 2 · x + 9} = the interval [−(1 / 2), 45 / 8) ∖ {0}.

[Lean declaration](../MiniF2F/Test.lean#L856) · `MiniF2F.Test.imo_1960_p2`

## imo_1962_p2

{x ∈ ℝ : 0 ≤ 3 − x and 0 ≤ x + 1 and 1 / 2 < √(3 − x) − √(x + 1)} = the interval [−1, 1 − √31 / 8).

[Lean declaration](../MiniF2F/Test.lean#L1206) · `MiniF2F.Test.imo_1962_p2`

## imo_1963_p5

*cos*(*π* / 7) − *cos*(2 · *π* / 7) + *cos*(3 · *π* / 7) = 1 / 2.

[Lean declaration](../MiniF2F/Test.lean#L878) · `MiniF2F.Test.imo_1963_p5`

## imo_1964_p2

Let a, b and c be real numbers.

Suppose that a, b, c > 0. Suppose that c < a + b. Suppose that b < a + c. Suppose that a < b + c.

Then a<sup>2</sup> · (b + c − a) + b<sup>2</sup> · (c + a − b) + c<sup>2</sup> · (a + b − c) ≤ 3 · a · b · c.

[Lean declaration](../MiniF2F/Test.lean#L1591) · `MiniF2F.Test.imo_1964_p2`

## imo_1965_p2

Let x, y and z be real numbers. Let a be a sequence of real numbers.

Suppose that 0 < a(0) and 0 < a(4) and 0 < a(8). Suppose that a(1) < 0 and a(2) < 0. Suppose that a(3) < 0 and a(5) < 0. Suppose that a(6) < 0 and a(7) < 0. Suppose that 0 < a(0) + a(1) + a(2). Suppose that 0 < a(3) + a(4) + a(5). Suppose that 0 < a(6) + a(7) + a(8). Suppose that a(0) · x + a(1) · y + a(2) · z = 0. Suppose that a(3) · x + a(4) · y + a(5) · z = 0. Suppose that a(6) · x + a(7) · y + a(8) · z = 0.

Then x = 0, y = 0 and z = 0.

[Lean declaration](../MiniF2F/Test.lean#L1669) · `MiniF2F.Test.imo_1965_p2`

## imo_1968_p5_1

Let a ∈ ℝ. Let f be a function from ℝ to ℝ.

Suppose that 0 < a. Suppose that f(x + a) = 1 / 2 + √(f(x) − f(x)<sup>2</sup>) for every x ∈ ℝ.

Then there is b ∈ ℝ with the following properties:
- b > 0.
- f(x + b) = f(x) for every x ∈ ℝ.

[Lean declaration](../MiniF2F/Test.lean#L1626) · `MiniF2F.Test.imo_1968_p5_1`

## imo_1969_p2

Let m and n be real numbers. Let k ∈ ℕ. Let a be a sequence of real numbers. Let y be a function from ℝ to ℝ.

Suppose that 0 < k. Suppose that y(x) = (the sum of (*cos*(a(i) + x) / 2<sup>i</sup>) over all i ∈ {0, 1, …, k − 1}) for every x ∈ ℝ. Suppose that y(m) = 0. Suppose that y(n) = 0.

Then there is t ∈ ℤ such that m − n = t · *π*.

[Lean declaration](../MiniF2F/Test.lean#L806) · `MiniF2F.Test.imo_1969_p2`

## imo_1974_p3

Let n ∈ ℕ.

Then it is not the case that 5 ∣ (the sum of ((2 · n + 1 choose 2 · k + 1) · 2<sup>3 · k</sup>) over all k ∈ {0, 1, …, n}).

[Lean declaration](../MiniF2F/Test.lean#L1684) · `MiniF2F.Test.imo_1974_p3`

## imo_1977_p6

Let f be a sequence of natural numbers.

Suppose that 0 < f(n) for every n ∈ ℕ. Suppose that for every n ∈ ℕ with 0 < n, f(f(n)) < f(n + 1).

Let n ∈ ℕ.

Suppose that 0 < n.

Then f(n) = n.

[Lean declaration](../MiniF2F/Test.lean#L844) · `MiniF2F.Test.imo_1977_p6`

## imo_1981_p6

Let f be a sequence of sequences of natural numbers.

Suppose that f(0, y) = y + 1 for every y ∈ ℕ. Suppose that f(x + 1, 0) = f(x, 1) for every x ∈ ℕ. Suppose that for all natural numbers x and y, f(x + 1, y + 1) = f(x, f(x + 1, y)).

Let y ∈ ℕ.

Then f(4, y + 1) = (2<sup>f(4, y) + 3</sup> − 3)₊.

[Lean declaration](../MiniF2F/Test.lean#L1187) · `MiniF2F.Test.imo_1981_p6`

## imo_1982_p1

Let f be a sequence of natural numbers.

Suppose that for all natural numbers m and n, if (m, n > 0), then (in ℤ, f(m + n) − f(m) − f(n) = 0) or in ℤ, f(m + n) − f(m) − f(n) = 1. Suppose that f(2) = 0. Suppose that 0 < f(3). Suppose that f(9999) = 3333.

Then f(1982) = 660.

[Lean declaration](../MiniF2F/Test.lean#L1010) · `MiniF2F.Test.imo_1982_p1`

## imo_1983_p6

Let a, b and c be real numbers.

Suppose that a, b, c > 0. Suppose that c < a + b. Suppose that b < a + c. Suppose that a < b + c.

Then 0 ≤ a<sup>2</sup> · b · (a − b) + b<sup>2</sup> · c · (b − c) + c<sup>2</sup> · a · (c − a).

[Lean declaration](../MiniF2F/Test.lean#L818) · `MiniF2F.Test.imo_1983_p6`

## imo_1984_p6

Let a, b, c, d, k and m be natural numbers.

Suppose that a, b, c, d > 0. Suppose that a is *odd* and b is *odd* and c is *odd* and d is *odd*. Suppose that a < b < c and c < d. Suppose that a · d = b · c. Suppose that a + d = 2<sup>k</sup>. Suppose that b + c = 2<sup>m</sup>.

Then a = 1.

[Lean declaration](../MiniF2F/Test.lean#L1282) · `MiniF2F.Test.imo_1984_p6`

## imo_1985_p6

Let f be a sequence of functions from [0, ∞) to ℝ.

Suppose that f(1, x) = *real value*(x) for every x ∈ [0, ∞). Suppose that for every x ∈ [0, ∞), f(n + 1, x) = f(n, x) · (f(n, x) + 1 / n) for every n ∈ ℕ.

Then (the property a ↦ for every n ∈ ℕ with 0 < n, 0 < f(n, a) < f(n + 1, a) and f(n + 1, a) < 1) is *uniquely satisfied*.

[Lean declaration](../MiniF2F/Test.lean#L1463) · `MiniF2F.Test.imo_1985_p6`

## imo_1992_p1

(the set of tuples p in ℤ × ℤ × ℤ such that there are p_1, q, r ∈ ℤ with (1 < p_1 < q and q < r) and (p_1 − 1) · (q − 1) · (r − 1) ∣ p_1 · q · r − 1 such that (p_1, q, r) = p) = {(2, 4, 8), (3, 5, 15)}.

[Lean declaration](../MiniF2F/Test.lean#L1004) · `MiniF2F.Test.imo_1992_p1`

## imo_1997_p5

(the set of pairs p in ℕ × ℕ such that there are x, y ∈ ℕ with (x, y > 0) and x<sup>y<sup>2</sup></sup> = y<sup>x</sup> such that (x, y) = p) = {(1, 1), (16, 2), (27, 3)}.

[Lean declaration](../MiniF2F/Test.lean#L901) · `MiniF2F.Test.imo_1997_p5`

## imo_2001_p6

Let a, b, c and d be integers.

Suppose that a, b, c, d > 0. Suppose that d < c. Suppose that c < b. Suppose that b < a. Suppose that a · c + b · d = (b + d + a − c) · (b + d − a + c).

Then a · b + c · d is not *prime*.

[Lean declaration](../MiniF2F/Test.lean#L1287) · `MiniF2F.Test.imo_2001_p6`

## imo_2019_p1

Let f be a function from ℤ to ℤ.

The following are equivalent:
- Let a and b be integers. Then f(2 · a) + 2 · f(b) = f(f(a + b)).
- Let z ∈ ℤ. At least one of the following holds:
  - f(z) = 0.
  - There is c ∈ ℤ, depending only on f and z, with the following property. Let z_1 ∈ ℤ. Then f(z_1) = 2 · z_1 + c.

[Lean declaration](../MiniF2F/Test.lean#L1508) · `MiniF2F.Test.imo_2019_p1`

## imoshortlist_2007_algebra_p6

Let a be a sequence of nonnegative real numbers.

Suppose that (the sum of (a(x + 1)<sup>2</sup>) over all x ∈ {0, 1, …, 99}) = 1.

Then (the sum of (a(x + 1)<sup>2</sup> · a(x + 2)) over all x ∈ {0, 1, …, 98}) + a(100)<sup>2</sup> · a(1) < 12 / 25.

[Lean declaration](../MiniF2F/Test.lean#L869) · `MiniF2F.Test.imoshortlist_2007_algebra_p6`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is the *least element* of X” stands for *least element*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *denominator* of X” stands for *denominator*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *cos* | `Real.cos` |
| *denominator* | `Rat.den` |
| *finite enumeration* | `Fintype` |
| *finite set of* | `Set.toFinset` |
| *gcd* | `Nat.gcd` |
| *least element* | `IsLeast` |
| *log* | `Real.log` |
| *numerator* | `Rat.num` |
| *odd* | `Odd` |
| *prime* | `Prime` |
| *rational as real* | `Rat.cast` |
| *real value* | `NNReal.toReal` |
| *sin* | `Real.sin` |
| *tan* | `Real.tan` |
| *uniquely satisfied* | `ExistsUnique` |
| *π* | `Real.pi` |
