# Valid set: AIME and IMO, 35 problems

Declarations: MiniF2F/Valid.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## aimeII_2001_p3

Let x be a sequence of integers.

Suppose that x(1) = 211. Suppose that x(2) = 375. Suppose that x(3) = 420. Suppose that x(4) = 523. Suppose that for every n ≥ 5, x(n) = x((n − 1)₊) − x((n − 2)₊) + x((n − 3)₊) − x((n − 4)₊).

Then x(531) + x(753) + x(975) = 898.

[Lean declaration](../MiniF2F/Valid.lean#L1320) · `MiniF2F.Valid.aimeII_2001_p3`

## aimeII_2020_p6

Let t be a sequence of rational numbers.

Suppose that t(1) = 20. Suppose that t(2) = 21. Suppose that for every n ≥ 3, t(n) = (5 · t((n − 1)₊) + 1) / (25 · t((n − 2)₊)).

Then (the *denominator* of t(2020)) + (the *numerator* of t(2020)) = 626.

[Lean declaration](../MiniF2F/Valid.lean#L1064) · `MiniF2F.Valid.aimeII_2020_p6`

## aimeI_2000_p7

Let x, y and z be real numbers. Let m ∈ ℚ.

Suppose that x, y, z > 0. Suppose that x · y · z = 1. Suppose that x + 1 / z = 5. Suppose that y + 1 / x = 29. Suppose that z + 1 / y = *rational as real*(m). Suppose that 0 < m.

Then (the *denominator* of m) + (the *numerator* of m) = 5.

[Lean declaration](../MiniF2F/Valid.lean#L1557) · `MiniF2F.Valid.aimeI_2000_p7`

## aime_1983_p9

Let x ∈ ℝ.

Suppose that 0 < x < *π*.

Then 12 is the least r ∈ ℝ for which there is x_1 ∈ ℝ with (0 < x_1 < *π*) such that (9 · (x_1<sup>2</sup> · *sin*(x_1)<sup>2</sup>) + 4) / (x_1 · *sin*(x_1)) = r.

[Lean declaration](../MiniF2F/Valid.lean#L1364) · `MiniF2F.Valid.aime_1983_p9`

## aime_1984_p5

Let a and b be real numbers.

Suppose that a, b > 0. Suppose that log_8(a) + log_4(b<sup>2</sup>) = 5. Suppose that log_8(b) + log_4(a<sup>2</sup>) = 7.

Then a · b = 512.

[Lean declaration](../MiniF2F/Valid.lean#L799) · `MiniF2F.Valid.aime_1984_p5`

## aime_1984_p15

Let x, y, z and w be real numbers.

Suppose that x<sup>2</sup> / (2<sup>2</sup> − 1) + y<sup>2</sup> / (2<sup>2</sup> − 3<sup>2</sup>) + z<sup>2</sup> / (2<sup>2</sup> − 5<sup>2</sup>) + w<sup>2</sup> / (2<sup>2</sup> − 7<sup>2</sup>) = 1. Suppose that x<sup>2</sup> / (4<sup>2</sup> − 1) + y<sup>2</sup> / (4<sup>2</sup> − 3<sup>2</sup>) + z<sup>2</sup> / (4<sup>2</sup> − 5<sup>2</sup>) + w<sup>2</sup> / (4<sup>2</sup> − 7<sup>2</sup>) = 1. Suppose that x<sup>2</sup> / (6<sup>2</sup> − 1) + y<sup>2</sup> / (6<sup>2</sup> − 3<sup>2</sup>) + z<sup>2</sup> / (6<sup>2</sup> − 5<sup>2</sup>) + w<sup>2</sup> / (6<sup>2</sup> − 7<sup>2</sup>) = 1. Suppose that x<sup>2</sup> / (8<sup>2</sup> − 1) + y<sup>2</sup> / (8<sup>2</sup> − 3<sup>2</sup>) + z<sup>2</sup> / (8<sup>2</sup> − 5<sup>2</sup>) + w<sup>2</sup> / (8<sup>2</sup> − 7<sup>2</sup>) = 1.

Then x<sup>2</sup> + y<sup>2</sup> + z<sup>2</sup> + w<sup>2</sup> = 36.

[Lean declaration](../MiniF2F/Valid.lean#L1093) · `MiniF2F.Valid.aime_1984_p15`

## aime_1987_p8

112 is the greatest n ∈ ℕ such that 0 < n and (the property k ∈ ℤ ↦ (in ℝ, 8 / 15 < n / (n + k)) and in ℝ, n / (n + k) < 7 / 13) is *uniquely satisfied*.

[Lean declaration](../MiniF2F/Valid.lean#L1329) · `MiniF2F.Valid.aime_1987_p8`

## aime_1988_p3

Let x ∈ ℝ.

Suppose that 1 < x. Suppose that log_2(log_8(x)) = log_8(log_2(x)).

Then log_2(x)<sup>2</sup> = 27.

[Lean declaration](../MiniF2F/Valid.lean#L1471) · `MiniF2F.Valid.aime_1988_p3`

## aime_1988_p4

20 is the least n ∈ ℕ for which there is a function a from {0, …, n − 1} to ℝ such that (|a(n_1)| < 1 for every n_1 ∈ {0, …, n − 1}) and (the sum of |a(k)| over all k ∈ {0, …, n − 1}) = 19 + |(the sum of a(k) over all k ∈ {0, …, n − 1})|.

[Lean declaration](../MiniF2F/Valid.lean#L1562) · `MiniF2F.Valid.aime_1988_p4`

## aime_1990_p2

In ℝ, (52 + 6 · √43)<sup>(3 : ℝ) / 2</sup> − (52 − 6 · √43)<sup>(3 : ℝ) / 2</sup> = 828.

[Lean declaration](../MiniF2F/Valid.lean#L1425) · `MiniF2F.Valid.aime_1990_p2`

## aime_1991_p1

Let x and y be natural numbers.

Suppose that x, y > 0. Suppose that x · y + (x + y) = 71. Suppose that x<sup>2</sup> · y + x · y<sup>2</sup> = 880.

Then x<sup>2</sup> + y<sup>2</sup> = 146.

[Lean declaration](../MiniF2F/Valid.lean#L1208) · `MiniF2F.Valid.aime_1991_p1`

## aime_1991_p6

Let r ∈ ℝ.

Suppose that (the sum of ⌊r + k / 100⌋ over all k ∈ ℕ with 19 ≤ k ≤ 91) = 546.

Then ⌊100 · r⌋ = 743.

[Lean declaration](../MiniF2F/Valid.lean#L837) · `MiniF2F.Valid.aime_1991_p6`

## aime_1994_p4

Let n ∈ ℕ.

Suppose that n > 0. Suppose that (the sum of ⌊log_2(k)⌋ over all k ∈ ℕ with 1 ≤ k ≤ n) = 1994.

Then n = 312.

[Lean declaration](../MiniF2F/Valid.lean#L1020) · `MiniF2F.Valid.aime_1994_p4`

## aime_1996_p5

Let a, b, c, r, s and t be complex numbers. Let f and g be functions from ℂ to ℂ.

Suppose that f(x) = x<sup>3</sup> + 3 · x<sup>2</sup> + 4 · x − 11 for every x ∈ ℂ. Suppose that g(x) = x<sup>3</sup> + r · x<sup>2</sup> + s · x + t for every x ∈ ℂ. Suppose that (the preimage of {0} under f) = {a, b, c}. Suppose that (the preimage of {0} under g) = {a + b, b + c, c + a}.

Then t = 23.

[Lean declaration](../MiniF2F/Valid.lean#L1220) · `MiniF2F.Valid.aime_1996_p5`

## aime_1997_p11

Let x ∈ ℝ be (the sum of *cos*(n · *π* / 180) over all n ∈ ℕ with 1 ≤ n ≤ 44) / (the sum of *sin*(n · *π* / 180) over all n ∈ ℕ with 1 ≤ n ≤ 44).

Then ⌊100 · x⌋ = 241.

[Lean declaration](../MiniF2F/Valid.lean#L1551) · `MiniF2F.Valid.aime_1997_p11`

## imo_1961_p1

Let x, y, z, a and b be real numbers.

Suppose that x + y + z = a. Suppose that x<sup>2</sup> + y<sup>2</sup> + z<sup>2</sup> = b<sup>2</sup>. Suppose that x · y = z<sup>2</sup>.

The following are equivalent:
- All of the following hold:
  - 0 < x.
  - 0 < y.
  - 0 < z.
  - x ≠ y.
  - y ≠ z.
  - z ≠ x.
- 0 < a and b<sup>2</sup> < a<sup>2</sup> < 3 · b<sup>2</sup>.

[Lean declaration](../MiniF2F/Valid.lean#L1592) · `MiniF2F.Valid.imo_1961_p1`

## imo_1962_p4

Let S be a set of real numbers equal to {x ∈ ℝ : *cos*(x)<sup>2</sup> + *cos*(2 · x)<sup>2</sup> + *cos*(3 · x)<sup>2</sup> = 1}.

Then S = {x ∈ ℝ : there is m ∈ ℤ such that x = *π* / 2 + m · *π* or x = *π* / 4 + m · *π* / 2 or x = *π* / 6 + m · *π* or x = 5 · *π* / 6 + m · *π*}.

[Lean declaration](../MiniF2F/Valid.lean#L970) · `MiniF2F.Valid.imo_1962_p4`

## imo_1964_p1_1

Let n ∈ ℕ.

Suppose that 7 ∣ (2<sup>n</sup> − 1)₊.

Then 3 ∣ n.

[Lean declaration](../MiniF2F/Valid.lean#L1655) · `MiniF2F.Valid.imo_1964_p1_1`

## imo_1964_p1_2

Let n ∈ ℕ.

Then it is not the case that 7 ∣ 2<sup>n</sup> + 1.

[Lean declaration](../MiniF2F/Valid.lean#L862) · `MiniF2F.Valid.imo_1964_p1_2`

## imo_1965_p1

{x ∈ ℝ : 0 ≤ x ≤ 2 · *π* and 2 · *cos*(x) ≤ |√(1 + *sin*(2 · x)) − √(1 − *sin*(2 · x))| ≤ √2} = the closed interval [*π* / 4, 7 · *π* / 4].

[Lean declaration](../MiniF2F/Valid.lean#L890) · `MiniF2F.Valid.imo_1965_p1`

## imo_1966_p4

Let n ∈ ℕ. Let x ∈ ℝ.

Suppose that for every t ∈ ℕ with t ≤ n, x ≠ k · *π* / 2<sup>t</sup> for every k ∈ ℤ. Suppose that 0 < n.

Then (the sum of (1 / *sin*(2<sup>i</sup> · x)) over all i ∈ ℕ with 1 ≤ i ≤ n) = 1 / *tan*(x) − 1 / *tan*(2<sup>n</sup> · x).

[Lean declaration](../MiniF2F/Valid.lean#L1625) · `MiniF2F.Valid.imo_1966_p4`

## imo_1966_p5

Let x be a sequence of real numbers. Let a be a sequence of real numbers.

Suppose that a(1) ≠ a(2). Suppose that a(1) ≠ a(3). Suppose that a(1) ≠ a(4). Suppose that a(2) ≠ a(3). Suppose that a(2) ≠ a(4). Suppose that a(3) ≠ a(4). Suppose that |a(1) − a(2)| · x(2) + |a(1) − a(3)| · x(3) + |a(1) − a(4)| · x(4) = 1. Suppose that |a(2) − a(1)| · x(1) + |a(2) − a(3)| · x(3) + |a(2) − a(4)| · x(4) = 1. Suppose that |a(3) − a(1)| · x(1) + |a(3) − a(2)| · x(2) + |a(3) − a(4)| · x(4) = 1. Suppose that |a(4) − a(1)| · x(1) + |a(4) − a(2)| · x(2) + |a(4) − a(3)| · x(3) = 1. Suppose that a(1) > a(2) > a(3) and a(3) > a(4).

Then x(2) = 0, x(3) = 0, x(1) = 1 / |a(1) − a(4)| and x(4) = 1 / |a(1) − a(4)|.

[Lean declaration](../MiniF2F/Valid.lean#L1612) · `MiniF2F.Valid.imo_1966_p5`

## imo_1967_p3

Let k, m and n be natural numbers. Let c be a sequence of natural numbers.

Suppose that k, m, n > 0. Suppose that c(s) = s · (s + 1) for every s ∈ ℕ. Suppose that k + m + 1 is *prime*. Suppose that n + 1 < k + m + 1.

Then (the product of (c(i) : ℤ) over all i ∈ ℕ with 1 ≤ i ≤ n) ∣ (the product of ((c(m + i) : ℤ) − (c(k) : ℤ)) over all i ∈ ℕ with 1 ≤ i ≤ n).

[Lean declaration](../MiniF2F/Valid.lean#L1483) · `MiniF2F.Valid.imo_1967_p3`

## imo_1973_p3

4 / 5 is the least r ∈ ℝ for which there are a, b ∈ ℝ with (there is x ∈ ℝ such that x<sup>4</sup> + a · x<sup>3</sup> + b · x<sup>2</sup> + a · x + 1 = 0) such that a<sup>2</sup> + b<sup>2</sup> = r.

[Lean declaration](../MiniF2F/Valid.lean#L1290) · `MiniF2F.Valid.imo_1973_p3`

## imo_1974_p5

{s ∈ ℝ : there are a, b, c, d ∈ ℝ with 0 < a, 0 < b, 0 < c and 0 < d such that s = a / (a + b + d) + b / (a + b + c) + c / (b + c + d) + d / (a + c + d)} = the open interval (1, 2).

[Lean declaration](../MiniF2F/Valid.lean#L1464) · `MiniF2F.Valid.imo_1974_p5`

## imo_1977_p5

(the set of pairs p in ℕ × ℕ such that there are a, b, q, r ∈ ℕ with r < a + b, a<sup>2</sup> + b<sup>2</sup> = (a + b) · q + r and q<sup>2</sup> + r = 1977 such that (a, b) = p) = {(37, 50), (7, 50), (50, 37), (50, 7)}.

[Lean declaration](../MiniF2F/Valid.lean#L1698) · `MiniF2F.Valid.imo_1977_p5`

## imo_1978_p5

Let n ∈ ℕ. Let a be a sequence of natural numbers.

Suppose that a is injective. Suppose that a(0) = 0. Suppose that 0 < n.

Then (the sum of (1 / (k : ℝ)) over all k ∈ ℕ with 1 ≤ k ≤ n) ≤ (the sum of ((a(k) : ℝ) / (k : ℝ)<sup>2</sup>) over all k ∈ ℕ with 1 ≤ k ≤ n).

[Lean declaration](../MiniF2F/Valid.lean#L1132) · `MiniF2F.Valid.imo_1978_p5`

## imo_1979_p1

Let p and q be natural numbers.

Suppose that 0 < q. Suppose that in ℝ, (the sum of ((−1)<sup>k + 1</sup> · (1 / (k : ℝ))) over all k ∈ ℕ with 1 ≤ k ≤ 1319) = p / q.

Then 1979 ∣ p.

[Lean declaration](../MiniF2F/Valid.lean#L1792) · `MiniF2F.Valid.imo_1979_p1`

## imo_1984_p2

Let a and b be natural numbers.

Suppose that a, b > 0. Suppose that it is not the case that 7 ∣ a. Suppose that it is not the case that 7 ∣ b. Suppose that it is not the case that 7 ∣ a + b. Suppose that 7<sup>7</sup> ∣ (((a + b)<sup>7</sup> − a<sup>7</sup>)₊ − b<sup>7</sup>)₊.

Then 19 ≤ a + b.

[Lean declaration](../MiniF2F/Valid.lean#L845) · `MiniF2F.Valid.imo_1984_p2`

## imo_1987_p4

Let f be a sequence of natural numbers.

Then there is n ∈ ℕ such that f(f(n)) ≠ n + 1987.

[Lean declaration](../MiniF2F/Valid.lean#L872) · `MiniF2F.Valid.imo_1987_p4`

## imo_1987_p6

Let p ≥ 2. Let f be a sequence of natural numbers.

Suppose that f(x) = x<sup>2</sup> + x + p for every x ∈ ℕ. Suppose that for every k ∈ ℕ with k ≤ *natural floor*(√(p / 3)), f(k) is *prime*.

Let i ∈ ℕ with i ≤ (p − 2)₊.

Then f(i) is *prime*.

[Lean declaration](../MiniF2F/Valid.lean#L1583) · `MiniF2F.Valid.imo_1987_p6`

## imo_1988_p6

Let a and b be natural numbers.

Suppose that a, b > 0. Suppose that a · b + 1 ∣ a<sup>2</sup> + b<sup>2</sup>.

Then there is x ∈ ℕ such that in ℝ, x<sup>2</sup> = (a<sup>2</sup> + b<sup>2</sup>) / (a · b + 1).

[Lean declaration](../MiniF2F/Valid.lean#L1216) · `MiniF2F.Valid.imo_1988_p6`

## imo_1990_p3

{n ∈ ℕ : 1 < n and n<sup>2</sup> ∣ 2<sup>n</sup> + 1} = {3}.

[Lean declaration](../MiniF2F/Valid.lean#L1658) · `MiniF2F.Valid.imo_1990_p3`

## imo_1993_p5

There is a sequence f of natural numbers with the following properties:
- f(1) = 2.
- Let n ∈ ℕ. All of the following hold:
  - f(f(n)) = f(n) + n.
  - f(n_1) < f(n_1 + 1) for every n_1 ∈ ℕ.

[Lean declaration](../MiniF2F/Valid.lean#L1648) · `MiniF2F.Valid.imo_1993_p5`

## imo_2006_p3

9 · √2 / 32 is the least M ∈ ℝ such that for all real numbers a, b and c, |a · b · (a<sup>2</sup> − b<sup>2</sup>) + b · c · (b<sup>2</sup> − c<sup>2</sup>) + c · a · (c<sup>2</sup> − a<sup>2</sup>)| ≤ M · (a<sup>2</sup> + b<sup>2</sup> + c<sup>2</sup>)<sup>2</sup>.

[Lean declaration](../MiniF2F/Valid.lean#L852) · `MiniF2F.Valid.imo_2006_p3`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some functions read as a noun phrase: “the *denominator* of X” stands for *denominator*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *cos* | `Real.cos` |
| *denominator* | `Rat.den` |
| *natural floor* | `Nat.floor` |
| *numerator* | `Rat.num` |
| *prime* | `Nat.Prime` |
| *rational as real* | `Rat.cast` |
| *sin* | `Real.sin` |
| *tan* | `Real.tan` |
| *uniquely satisfied* | `ExistsUnique` |
| *π* | `Real.pi` |
