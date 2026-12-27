# Valid set: AMC 12, 49 problems

Declarations: MiniF2F/Valid.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## amc12_2000_p5

Let x and p be real numbers.

Suppose that x < 2. Suppose that |x − 2| = p.

Then x − p = 2 − 2 · p.

[Lean declaration](../MiniF2F/Valid.lean#L997) · `MiniF2F.Valid.amc12_2000_p5`

## amc12_2000_p11

Let a and b be real numbers.

Suppose that a ≠ 0 and b ≠ 0. Suppose that a · b = a − b.

Then a / b + b / a − a · b = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1337) · `MiniF2F.Valid.amc12_2000_p11`

## amc12_2000_p15

Let f be a function from ℂ to ℂ.

Suppose that f(x / 3) = x<sup>2</sup> + x + 1 for every x ∈ ℂ.

Let h₁ be a *finite enumeration* over (members of (the preimage of {7} under f)).

Then (the sum of (y / 3) over all y ∈ *finite set of*((the preimage of {7} under f))) = −1 / 9.

[Lean declaration](../MiniF2F/Valid.lean#L914) · `MiniF2F.Valid.amc12_2000_p15`

## amc12_2000_p15.variants.Polynomial

Let f be a *polynomial* over ℂ.

Suppose that *composition*(f, ((1 : ℂ) / 3) • *X*) = *X*<sup>2</sup> + *X* + (1 : *polynomial* over ℂ).

Then in ℂ, (the sum of y over all y ∈ *finite set of*(*set of roots*(*composition*(f, (3 : *polynomial* over ℂ) · *X*) − (7 : *polynomial* over ℂ), ℂ))) = −1 / 9.

[Lean declaration](../MiniF2F/Valid.lean#L918) · `MiniF2F.Valid.amc12_2000_p15.variants.Polynomial`

## amc12_2001_p2

Let a, b and n be natural numbers.

Suppose that 1 ≤ a ≤ 9. Suppose that 0 ≤ b ≤ 9. Suppose that n = 10 · a + b. Suppose that n = a · b + a + b.

Then b = 9.

[Lean declaration](../MiniF2F/Valid.lean#L1245) · `MiniF2F.Valid.amc12_2001_p2`

## amc12_2001_p2.variants.digits

Let P and S be sequences of natural numbers.

Suppose that P = (n ↦ *product*(*digits least significant first*(10, n))). Suppose that S = (n ↦ *sum*(*digits least significant first*(10, n))).

Let N ∈ ℕ with N = P(N) + S(N).

Then *first entry*(*digits least significant first*(10, N)) = 9.

[Lean declaration](../MiniF2F/Valid.lean#L1249) · `MiniF2F.Valid.amc12_2001_p2.variants.digits`

## amc12_2001_p9

Let f be a function from ℝ to ℝ.

Suppose that for every x ∈ ℝ with x > 0, for every y ∈ ℝ with y > 0, f(x · y) = f(x) / y. Suppose that f(500) = 3.

Then f(600) = 5 / 2.

[Lean declaration](../MiniF2F/Valid.lean#L886) · `MiniF2F.Valid.amc12_2001_p9`

## amc12a_2002_p1

Let f be a function from ℂ to ℂ.

Suppose that f(x) = (2 · x + 3) · (x − 4) + (2 · x + 3) · (x − 6) for every x ∈ ℂ.

Let h₁ be a *finite enumeration* over (members of (the preimage of {0} under f)).

Then (the sum of y over all y ∈ *finite set of*((the preimage of {0} under f))) = 7 / 2.

[Lean declaration](../MiniF2F/Valid.lean#L1718) · `MiniF2F.Valid.amc12a_2002_p1`

## amc12a_2002_p1.variants.Polynomial

Let f be a *polynomial* over ℂ equal to (2 · *X* + 3) · (*X* − 4) + (2 · *X* + 3) · (*X* − 6).

Then (the sum of y over all y ∈ *finite set of*(*set of roots*(f, ℂ))) = 7 / 2.

[Lean declaration](../MiniF2F/Valid.lean#L1723) · `MiniF2F.Valid.amc12a_2002_p1.variants.Polynomial`

## amc12a_2002_p12

Let f be a function from ℝ to ℝ. Let k ∈ ℝ.

Suppose that f(x) = x<sup>2</sup> − 63 · x + k for every x ∈ ℝ. Suppose that there is x ∈ ℝ such that f(x) = 0. Suppose that (the preimage of {0} under f) ≤ {x ∈ ℝ : there is n ∈ ℕ such that n = x and n is *prime*}.

Then k = 122.

[Lean declaration](../MiniF2F/Valid.lean#L1679) · `MiniF2F.Valid.amc12a_2002_p12`

## amc12a_2002_p21

Let u be a sequence of natural numbers.

Suppose that u(0) = 4. Suppose that u(1) = 7. Suppose that u(n + 2) = (u(n) + u(n + 1)) mod 10 for every n ∈ ℕ.

Then 1999 is the least n ∈ ℕ such that (the sum of u(k) over all k ∈ {0, 1, …, n − 1}) > 10000.

[Lean declaration](../MiniF2F/Valid.lean#L1105) · `MiniF2F.Valid.amc12a_2002_p21`

## amc12a_2003_p1

Let u and v be sequences of natural numbers.

Suppose that u(n) = 2 · n + 2 for every n ∈ ℕ. Suppose that v(n) = 2 · n + 1 for every n ∈ ℕ.

Then ((the sum of u(k) over all k ∈ {0, 1, …, 2002}) − (the sum of v(k) over all k ∈ {0, 1, …, 2002}))₊ = 2003.

[Lean declaration](../MiniF2F/Valid.lean#L1492) · `MiniF2F.Valid.amc12a_2003_p1`

## amc12a_2003_p24

0 is the greatest y ∈ ℝ for which there are a, b ∈ ℝ such that 1 < b ≤ a and y = log_a(a / b) + log_b(b / a).

[Lean declaration](../MiniF2F/Valid.lean#L1713) · `MiniF2F.Valid.amc12a_2003_p24`

## amc12a_2003_p25

*number of elements*({a ∈ ℝ : there are b ∈ ℝ and a function f from ℝ to ℝ with 0 < b and (f(x) = √(a · x<sup>2</sup> + b · x) for every x ∈ ℝ) such that {x ∈ ℝ : 0 ≤ a · x<sup>2</sup> + b · x} = (the image of {x ∈ ℝ : 0 ≤ a · x<sup>2</sup> + b · x} under f)}) = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1532) · `MiniF2F.Valid.amc12a_2003_p25`

## amc12a_2008_p2

Let x ∈ ℝ.

Suppose that x · (1 / 2 + 2 / 3) = 1.

Then x = 6 / 7.

[Lean declaration](../MiniF2F/Valid.lean#L1069) · `MiniF2F.Valid.amc12a_2008_p2`

## amc12a_2008_p4

(the product of ((4 · (k : ℝ) + 4) / (4 · (k : ℝ))) over all k ∈ ℕ with 1 ≤ k ≤ 501) = 502.

[Lean declaration](../MiniF2F/Valid.lean#L849) · `MiniF2F.Valid.amc12a_2008_p4`

## amc12a_2008_p8

Let x and y be real numbers.

Suppose that x, y > 0. Suppose that y<sup>3</sup> = 1. Suppose that 6 · x<sup>2</sup> = 2 · (6 · y<sup>2</sup>).

Then x<sup>3</sup> = 2 · √2.

[Lean declaration](../MiniF2F/Valid.lean#L792) · `MiniF2F.Valid.amc12a_2008_p8`

## amc12a_2008_p15

Let k ∈ ℕ be 2008<sup>2</sup> + 2<sup>2008</sup>.

Then (k<sup>2</sup> + 2<sup>k</sup>) mod 10 = 6.

[Lean declaration](../MiniF2F/Valid.lean#L1376) · `MiniF2F.Valid.amc12a_2008_p15`

## amc12a_2009_p2

(1 : ℚ) + 1 / (1 + 1 / (1 + 1)) = 5 / 3.

[Lean declaration](../MiniF2F/Valid.lean#L1268) · `MiniF2F.Valid.amc12a_2009_p2`

## amc12a_2009_p5

Let x ∈ ℝ.

Suppose that x<sup>3</sup> − (x + 1) · (x − 1) · x = 5.

Then x<sup>3</sup> = 125.

[Lean declaration](../MiniF2F/Valid.lean#L926) · `MiniF2F.Valid.amc12a_2009_p5`

## amc12a_2009_p9

Let a, b and c be real numbers. Let f be a function from ℝ to ℝ.

Suppose that f(x + 3) = 3 · x<sup>2</sup> + 7 · x + 4 for every x ∈ ℝ. Suppose that f(x) = a · x<sup>2</sup> + b · x + c for every x ∈ ℝ.

Then a + b + c = 2.

[Lean declaration](../MiniF2F/Valid.lean#L819) · `MiniF2F.Valid.amc12a_2009_p9`

## amc12a_2009_p15

Let n ∈ ℕ.

Suppose that 0 < n. Suppose that (the sum of (k · *i*<sup>k</sup>) over all k ∈ ℕ with 1 ≤ k ≤ n) = 48 + 49 · *i*.

Then n = 97.

[Lean declaration](../MiniF2F/Valid.lean#L1382) · `MiniF2F.Valid.amc12a_2009_p15`

## amc12a_2009_p25

Let a be a sequence of real numbers.

Suppose that a(1) = 1. Suppose that a(2) = 1 / √3. Suppose that for every n ≥ 1, a(n + 2) = (a(n) + a(n + 1)) / (1 − a(n) · a(n + 1)).

Then |a(2009)| = 0.

[Lean declaration](../MiniF2F/Valid.lean#L1588) · `MiniF2F.Valid.amc12a_2009_p25`

## amc12a_2010_p10

Let p and q be real numbers. Let a be a sequence of real numbers.

Suppose that a(n + 2) − a(n + 1) = a(n + 1) − a(n) for every n ∈ ℕ. Suppose that a(1) = p. Suppose that a(2) = 9. Suppose that a(3) = 3 · p − q. Suppose that a(4) = 3 · p + q.

Then a(2010) = 8041.

[Lean declaration](../MiniF2F/Valid.lean#L1539) · `MiniF2F.Valid.amc12a_2010_p10`

## amc12a_2010_p11

Let x and b be real numbers.

Suppose that in ℝ, 0 < b. Suppose that in ℝ, 7<sup>x + 7</sup> = 8<sup>x</sup>. Suppose that x = log_b((7 : ℝ)<sup>7</sup>).

Then in ℝ, b = 8 / 7.

[Lean declaration](../MiniF2F/Valid.lean#L1709) · `MiniF2F.Valid.amc12a_2010_p11`

## amc12a_2010_p22

49 is the least r ∈ ℝ for which there is x ∈ ℝ such that (the sum of |k · x − 1| over all k ∈ ℕ with 1 ≤ k ≤ 119) = r.

[Lean declaration](../MiniF2F/Valid.lean#L1121) · `MiniF2F.Valid.amc12a_2010_p22`

## amc12a_2011_p18

8 is the greatest r ∈ ℝ for which there are x, y ∈ ℝ with |x + y| + |x − y| = 2 such that x<sup>2</sup> − 6 · x + y<sup>2</sup> = r.

[Lean declaration](../MiniF2F/Valid.lean#L1183) · `MiniF2F.Valid.amc12a_2011_p18`

## amc12a_2013_p7

Let S be a sequence of real numbers.

Suppose that S(n + 2) = S(n + 1) + S(n) for every n ∈ ℕ. Suppose that S(9) = 110. Suppose that S(7) = 42.

Then S(4) = 10.

[Lean declaration](../MiniF2F/Valid.lean#L1389) · `MiniF2F.Valid.amc12a_2013_p7`

## amc12a_2013_p8

Let x and y be real numbers.

Suppose that x ≠ 0. Suppose that y ≠ 0. Suppose that x ≠ y. Suppose that x + 2 / x = y + 2 / y.

Then x · y = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1275) · `MiniF2F.Valid.amc12a_2013_p8`

## amc12a_2015_p10

Let x and y be integers.

Suppose that 0 < y. Suppose that y < x. Suppose that x + y + x · y = 80.

Then x = 26.

[Lean declaration](../MiniF2F/Valid.lean#L789) · `MiniF2F.Valid.amc12a_2015_p10`

## amc12a_2016_p2

Let x ∈ ℝ.

Suppose that in ℝ, 10<sup>x</sup> · 100<sup>2 · x</sup> = 1000<sup>5</sup>.

Then in ℝ, x = 3.

[Lean declaration](../MiniF2F/Valid.lean#L1520) · `MiniF2F.Valid.amc12a_2016_p2`

## amc12a_2016_p3

Let f be a function from ℝ and ℝ to ℝ.

Suppose that for all real numbers x and y, if y ≠ 0, then f(x, y) = x − y · ⌊(x / y)⌋.

Then f(3 / 8, −(2 / 5)) = −(1 / 40).

[Lean declaration](../MiniF2F/Valid.lean#L1762) · `MiniF2F.Valid.amc12a_2016_p3`

## amc12a_2017_p2

Let x and y be real numbers.

Suppose that x ≠ 0. Suppose that y ≠ 0. Suppose that x + y = 4 · (x · y).

Then 1 / x + 1 / y = 4.

[Lean declaration](../MiniF2F/Valid.lean#L1777) · `MiniF2F.Valid.amc12a_2017_p2`

## amc12a_2017_p7

Let f be a sequence of real numbers.

Suppose that f(1) = 2. Suppose that for every n ∈ ℕ, if (1 < n and n is *even*), then f(n) = f((n − 1)₊) + 1. Suppose that for every n ∈ ℕ, if (1 < n and n is *odd*), then f(n) = f((n − 2)₊) + 2.

Then f(2017) = 2018.

[Lean declaration](../MiniF2F/Valid.lean#L1136) · `MiniF2F.Valid.amc12a_2017_p7`

## amc12a_2019_p9

Let a be a sequence of rational numbers.

Suppose that a(1) = 1. Suppose that a(2) = 3 / 7. Suppose that for every n ≥ 3, a(n) = a((n − 2)₊) · a((n − 1)₊) / (2 · a((n − 2)₊) − a((n − 1)₊)).

Then (the *denominator* of a(2019)) + (the *numerator* of a(2019)) = 8078.

[Lean declaration](../MiniF2F/Valid.lean#L823) · `MiniF2F.Valid.amc12a_2019_p9`

## amc12a_2019_p21

Let z ∈ ℂ be (1 + *i*) / √2.

Then (the sum of (z<sup>k<sup>2</sup></sup>) over all k ∈ ℕ with 1 ≤ k ≤ 12) · (the sum of (1 / z<sup>k<sup>2</sup></sup>) over all k ∈ ℕ with 1 ≤ k ≤ 12) = 36.

[Lean declaration](../MiniF2F/Valid.lean#L785) · `MiniF2F.Valid.amc12a_2019_p21`

## amc12a_2020_p13

Let a, b and c be natural numbers. Let n ∈ ℝ.

Suppose that in ℝ, 1 < n. Suppose that a, b, c > 1. Suppose that (n · (n · n<sup>1 / (c : ℝ)</sup>)<sup>1 / (b : ℝ)</sup>)<sup>1 / (a : ℝ)</sup> = (n<sup>25</sup>)<sup>(1 : ℝ) / 36</sup>.

Then b = 3.

[Lean declaration](../MiniF2F/Valid.lean#L1690) · `MiniF2F.Valid.amc12a_2020_p13`

## amc12a_2020_p21

Let S be a finite set of natural numbers.

Suppose that for every n ∈ ℕ, n ∈ S if and only if (5 ∣ n and *lcm*(5!, n) = 5 · *gcd*(10!, n)).

Then #S = 48.

[Lean declaration](../MiniF2F/Valid.lean#L1399) · `MiniF2F.Valid.amc12a_2020_p21`

## amc12a_2021_p7

1 is the least v ∈ ℝ for which there are x, y ∈ ℝ such that (x · y − 1)<sup>2</sup> + (x + y)<sup>2</sup> = v.

[Lean declaration](../MiniF2F/Valid.lean#L1086) · `MiniF2F.Valid.amc12a_2021_p7`

## amc12b_2002_p3

Let S be a finite set of natural numbers.

Suppose that for every n ∈ ℕ, n ∈ S if and only if (0 < n and (n<sup>2</sup> + 2 − 3 · n)₊ is *prime*).

Then #S = 1.

[Lean declaration](../MiniF2F/Valid.lean#L1739) · `MiniF2F.Valid.amc12b_2002_p3`

## amc12b_2002_p6

Let a and b be real numbers.

Suppose that a ≠ 0 and b ≠ 0. Suppose that x<sup>2</sup> + a · x + b = (x − a) · (x − b) for every x ∈ ℝ.

Then (a, b) = (1, −2).

[Lean declaration](../MiniF2F/Valid.lean#L1114) · `MiniF2F.Valid.amc12b_2002_p6`

## amc12b_2002_p11

Let a and b be natural numbers.

Suppose that a is *prime*. Suppose that b is *prime*. Suppose that a + b is *prime*. Suppose that (a − b)₊ is *prime*.

Then a + b + ((a − b)₊ + (a + b)) is *prime*.

[Lean declaration](../MiniF2F/Valid.lean#L951) · `MiniF2F.Valid.amc12b_2002_p11`

## amc12b_2003_p6

Let a and r be real numbers. Let u be a sequence of real numbers.

Suppose that u(k) = a · r<sup>k</sup> for every k ∈ ℕ. Suppose that u(1) = 2. Suppose that u(3) = 6.

Let a_1 = 2 / √3.

Then u(0) = a_1 or u(0) = −a_1.

[Lean declaration](../MiniF2F/Valid.lean#L1200) · `MiniF2F.Valid.amc12b_2003_p6`

## amc12b_2003_p9

Let a and b be real numbers. Let f be a function from ℝ to ℝ.

Suppose that f(x) = a · x + b for every x ∈ ℝ. Suppose that f(6) − f(2) = 12.

Then f(12) − f(2) = 30.

[Lean declaration](../MiniF2F/Valid.lean#L1341) · `MiniF2F.Valid.amc12b_2003_p9`

## amc12b_2003_p17

Let x and y be real numbers.

Suppose that x, y > 0. Suppose that *log*(x · y<sup>3</sup>) = 1. Suppose that *log*(x<sup>2</sup> · y) = 1.

Then *log*(x · y) = 3 / 5.

[Lean declaration](../MiniF2F/Valid.lean#L1307) · `MiniF2F.Valid.amc12b_2003_p17`

## amc12b_2004_p3

Let x and y be natural numbers.

Suppose that 2<sup>x</sup> · 3<sup>y</sup> = 1296.

Then x + y = 8.

[Lean declaration](../MiniF2F/Valid.lean#L1173) · `MiniF2F.Valid.amc12b_2004_p3`

## amc12b_2020_p5

Let a and b be natural numbers.

Suppose that (5 / 8) · (b : ℚ) = (2 / 3) · (a : ℚ) + 7. Suppose that (b : ℚ) − (5 / 8) · (b : ℚ) = (a : ℚ) − (2 / 3) · (a : ℚ) + 7.

Then a = 42.

[Lean declaration](../MiniF2F/Valid.lean#L1296) · `MiniF2F.Valid.amc12b_2020_p5`

## amc12b_2021_p21

Let S be a finite set of real numbers.

Suppose that for every x ∈ ℝ, x ∈ S if and only if (0 < x and x<sup>(2 : ℝ)<sup>√(2 : ℝ)</sup></sup> = √(2 : ℝ)<sup>(2 : ℝ)<sup>x</sup></sup>).

Then (the sum of k over all k ∈ S) ∈ the closed interval [(2 : ℝ), (6 : ℝ)].

[Lean declaration](../MiniF2F/Valid.lean#L1152) · `MiniF2F.Valid.amc12b_2021_p21`

## amc12b_2021_p21.variants.tsum

Let S ∈ ℝ be *sum over all indices*((x ∈ ↥{y ∈ ℝ : 0 < y and y<sup>(2 : ℝ)<sup>√(2 : ℝ)</sup></sup> = √(2 : ℝ)<sup>(2 : ℝ)<sup>y</sup></sup>} ↦ (x : ℝ)), *unconditional summation*(the type ↥{y ∈ ℝ : 0 < y and y<sup>(2 : ℝ)<sup>√(2 : ℝ)</sup></sup> = √(2 : ℝ)<sup>(2 : ℝ)<sup>y</sup></sup>})).

Then S ∈ the interval [(2 : ℝ), (6 : ℝ)).

[Lean declaration](../MiniF2F/Valid.lean#L1157) · `MiniF2F.Valid.amc12b_2021_p21.variants.tsum`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some functions read as a noun phrase: “the *denominator* of X” stands for *denominator*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *X* | `Polynomial.X` |
| *composition* | `Polynomial.comp` |
| *denominator* | `Rat.den` |
| *digits least significant first* | `Nat.digits` |
| *even* | `Even` |
| *finite enumeration* | `Fintype` |
| *finite set of* | `Set.toFinset` |
| *first entry* | `List.headI` |
| *gcd* | `Nat.gcd` |
| *i* | `Complex.I` |
| *lcm* | `Nat.lcm` |
| *log* | `Real.log` |
| *number of elements* | `Set.encard` |
| *numerator* | `Rat.num` |
| *odd* | `Odd` |
| *polynomial* | `Polynomial` |
| *prime* | `Nat.Prime` |
| *product* | `List.prod` |
| *set of roots* | `Polynomial.rootSet` |
| *sum* | `List.sum` |
| *sum over all indices* | `tsum` |
| *unconditional summation* | `SummationFilter.unconditional` |
