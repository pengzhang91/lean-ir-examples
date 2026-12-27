# Test set: AMC 12, 45 problems

Declarations: MiniF2F/Test.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## amc12_2000_p1

671 is the greatest x ∈ ℕ for which there are i, m, o ∈ ℕ with (i ≠ 0 and m ≠ 0 and o ≠ 0 and i ≠ m and i ≠ o and m ≠ o) and i · m · o = 2001 such that i + m + o = x.

[Lean declaration](../MiniF2F/Test.lean#L1410) · `MiniF2F.Test.amc12_2000_p1`

## amc12_2000_p6

Let p and q be natural numbers.

Suppose that p is *prime* and q is *prime*. Suppose that 4 ≤ p ≤ 18. Suppose that 4 ≤ q ≤ 18.

Then in ℤ, p · q − (p + q) ≠ 194.

[Lean declaration](../MiniF2F/Test.lean#L1495) · `MiniF2F.Test.amc12_2000_p6`

## amc12_2000_p12

112 is the greatest x ∈ ℕ for which there are a, m, c ∈ ℕ with a + m + c = 12 such that a · m · c + a · m + m · c + a · c = x.

[Lean declaration](../MiniF2F/Test.lean#L1162) · `MiniF2F.Test.amc12_2000_p12`

## amc12_2000_p20

Let x, y and z be real numbers.

Suppose that x, y, z > 0. Suppose that x + 1 / y = 4. Suppose that y + 1 / z = 1. Suppose that z + 1 / x = 7 / 3.

Then x · y · z = 1.

[Lean declaration](../MiniF2F/Test.lean#L1718) · `MiniF2F.Test.amc12_2000_p20`

## amc12_2001_p5

(the product of a over all a ∈ {x ∈ {0, 1, …, 9999} : x is not *even*}) = ⌊10000! / (2<sup>5000</sup> · 5000!)⌋.

[Lean declaration](../MiniF2F/Test.lean#L794) · `MiniF2F.Test.amc12_2001_p5`

## amc12_2001_p21

Let a, b, c and d be natural numbers.

Suppose that a · b · c · d = 8!. Suppose that a · b + a + b = 524. Suppose that b · c + b + c = 146. Suppose that c · d + c + d = 104.

Then in ℤ, a − d = 10.

[Lean declaration](../MiniF2F/Test.lean#L1543) · `MiniF2F.Test.amc12_2001_p21`

## amc12a_2002_p6

Let n ∈ ℕ.

Suppose that 0 < n.

Then there is m ∈ ℕ with the following properties:
- m > n.
- There is p ∈ ℕ such that m · p ≤ m + p.

[Lean declaration](../MiniF2F/Test.lean#L1348) · `MiniF2F.Test.amc12a_2002_p6`

## amc12a_2002_p13

Let a and b be real numbers.

Suppose that a, b > 0. Suppose that a ≠ b. Suppose that |a − 1 / a| = 1. Suppose that |b − 1 / b| = 1.

Then a + b = √5.

[Lean declaration](../MiniF2F/Test.lean#L1587) · `MiniF2F.Test.amc12a_2002_p13`

## amc12a_2003_p5

Let A, M and C be natural numbers.

Suppose that A, M, C ≤ 9. Suppose that *number with digits least significant first*(10, [0, 1, C, M, A]) + *number with digits least significant first*(10, [2, 1, C, M, A]) = 123422.

Then A + M + C = 14.

[Lean declaration](../MiniF2F/Test.lean#L1084) · `MiniF2F.Test.amc12a_2003_p5`

## amc12a_2003_p23

Let S be a finite set of natural numbers.

Suppose that for every k ∈ ℕ, k ∈ S if and only if (0 < k and k · k ∣ (the product of (i!) over all i ∈ ℕ with 1 ≤ i ≤ 9)).

Then #S = 672.

[Lean declaration](../MiniF2F/Test.lean#L1351) · `MiniF2F.Test.amc12a_2003_p23`

## amc12a_2008_p25

Let a and b be sequences of real numbers.

Suppose that a(n + 1) = √3 · a(n) − b(n) for every n ∈ ℕ. Suppose that b(n + 1) = √3 · b(n) + a(n) for every n ∈ ℕ. Suppose that a(100) = 2. Suppose that b(100) = 4.

Then a(1) + b(1) = 1 / 2<sup>98</sup>.

[Lean declaration](../MiniF2F/Test.lean#L1605) · `MiniF2F.Test.amc12a_2008_p25`

## amc12a_2009_p6

Let m, n, p and q be real numbers.

Suppose that p = 2<sup>m</sup>. Suppose that q = 3<sup>n</sup>.

Then p<sup>2 · n</sup> · q<sup>m</sup> = 12<sup>m · n</sup>.

[Lean declaration](../MiniF2F/Test.lean#L1692) · `MiniF2F.Test.amc12a_2009_p6`

## amc12a_2009_p7

Let x ∈ ℝ. Let n ∈ ℕ. Let a be a sequence of real numbers.

Suppose that a(m + 1) − a(m) = a(m + 2) − a(m + 1) for every m ∈ ℕ. Suppose that a(1) = 2 · x − 3. Suppose that a(2) = 5 · x − 11. Suppose that a(3) = 3 · x + 1. Suppose that a(n) = 2009.

Then n = 502.

[Lean declaration](../MiniF2F/Test.lean#L1565) · `MiniF2F.Test.amc12a_2009_p7`

## amc12a_2013_p4

In ℝ, (2<sup>2014</sup> + 2<sup>2012</sup>) / (2<sup>2014</sup> − 2<sup>2012</sup>) = 5 / 3.

[Lean declaration](../MiniF2F/Test.lean#L1130) · `MiniF2F.Test.amc12a_2013_p4`

## amc12a_2019_p12

Let x and y be real numbers.

Suppose that x ≠ 1 and y ≠ 1. Suppose that *log*(x) / *log*(2) = *log*(16) / *log*(y). Suppose that x · y = 64.

Then (*log*(x / y) / *log*(2))<sup>2</sup> = 20.

[Lean declaration](../MiniF2F/Test.lean#L1451) · `MiniF2F.Test.amc12a_2019_p12`

## amc12a_2020_p4

Let S be a finite set of natural numbers.

Suppose that for every n ∈ ℕ, n ∈ S if and only if (1000 ≤ n ≤ 9999 and (d is *even* for every d ∈ *digits least significant first*(10, n)) and 5 ∣ n).

Then #S = 100.

[Lean declaration](../MiniF2F/Test.lean#L1244) · `MiniF2F.Test.amc12a_2020_p4`

## amc12a_2020_p9

Let S be a finite set of real numbers.

Suppose that for every x ∈ ℝ, x ∈ S if and only if (0 ≤ x ≤ 2 · *π* and *tan*(2 · x) = *cos*(x / 2)).

Then #S = 5.

[Lean declaration](../MiniF2F/Test.lean#L1405) · `MiniF2F.Test.amc12a_2020_p9`

## amc12a_2020_p10

Let n ∈ ℕ.

Suppose that 1 < n. Suppose that log_2(log_16(n)) = log_4(log_4(n)).

Then *sum*(*digits least significant first*(10, n)) = 13.

[Lean declaration](../MiniF2F/Test.lean#L851) · `MiniF2F.Test.amc12a_2020_p10`

## amc12a_2020_p15

2 · √21 is the greatest r ∈ ℝ for which there are a, b ∈ ℂ with a<sup>3</sup> − 8 = 0 and b<sup>3</sup> − 8 · b<sup>2</sup> − 8 · b + 64 = 0 such that ‖a − b‖ = r.

[Lean declaration](../MiniF2F/Test.lean#L1468) · `MiniF2F.Test.amc12a_2020_p15`

## amc12a_2020_p25

Let a ∈ ℚ. Let S be a finite set of real numbers.

Suppose that for every x ∈ ℝ, x ∈ S if and only if ⌊x⌋ · (x − ⌊x⌋) = *rational as real*(a) · x<sup>2</sup>. Suppose that (the sum of k over all k ∈ S) = 420.

Then (the *denominator* of a) + (the *numerator* of a) = 929.

[Lean declaration](../MiniF2F/Test.lean#L1739) · `MiniF2F.Test.amc12a_2020_p25`

## amc12a_2021_p3

Let x and y be natural numbers.

Suppose that x + y = 17402. Suppose that 10 ∣ x. Suppose that ⌊x / 10⌋ = y.

Then in ℤ, x − y = 14238.

[Lean declaration](../MiniF2F/Test.lean#L1601) · `MiniF2F.Test.amc12a_2021_p3`

## amc12a_2021_p8

Let d be a sequence of natural numbers.

Suppose that d(0) = 0. Suppose that d(1) = 0. Suppose that d(2) = 1. Suppose that for every n ≥ 3, d(n) = d((n − 1)₊) + d((n − 3)₊).

Then d(2021) is *even*, d(2022) is *odd* and d(2023) is *even*.

[Lean declaration](../MiniF2F/Test.lean#L1372) · `MiniF2F.Test.amc12a_2021_p8`

## amc12a_2021_p9

(the product of (2<sup>2<sup>k</sup></sup> + 3<sup>2<sup>k</sup></sup>) over all k ∈ {0, 1, …, 6}) = (3<sup>128</sup> − 2<sup>128</sup>)₊.

[Lean declaration](../MiniF2F/Test.lean#L1319) · `MiniF2F.Test.amc12a_2021_p9`

## amc12a_2021_p12

Let a, b, c and d be real numbers. Let f be a function from ℂ to ℂ.

Suppose that f(z) = z<sup>6</sup> − 10 · z<sup>5</sup> + a · z<sup>4</sup> + b · z<sup>3</sup> + c · z<sup>2</sup> + d · z + 16 for every z ∈ ℂ. Suppose that for every z ∈ ℂ, if f(z) = 0, then Im(z) = 0 and 0 < Re(z) and ⌊Re(z)⌋ = Re(z).

Then b = −88.

[Lean declaration](../MiniF2F/Test.lean#L1574) · `MiniF2F.Test.amc12a_2021_p12`

## amc12a_2021_p14

(the sum of log_(5<sup>k</sup>)(3<sup>k<sup>2</sup></sup>) over all k ∈ ℕ with 1 ≤ k ≤ 20) · (the sum of log_(9<sup>k</sup>)(25<sup>k</sup>) over all k ∈ ℕ with 1 ≤ k ≤ 100) = 21000.

[Lean declaration](../MiniF2F/Test.lean#L1230) · `MiniF2F.Test.amc12a_2021_p14`

## amc12a_2021_p18

Let f be a function from ℚ to ℝ.

Suppose that for every x ∈ ℚ with x > 0, for every y ∈ ℚ with y > 0, f(x · y) = f(x) + f(y). Suppose that for every p ∈ ℕ, if p is *prime*, then f(p) = p.

Then f(25 / 11) < 0.

[Lean declaration](../MiniF2F/Test.lean#L1309) · `MiniF2F.Test.amc12a_2021_p18`

## amc12a_2021_p19

Let S be a finite set of real numbers.

Suppose that for every x ∈ ℝ, x ∈ S if and only if (0 ≤ x ≤ *π* and *sin*((*π* / 2) · *cos*(x)) = *cos*((*π* / 2) · *sin*(x))).

Then #S = 2.

[Lean declaration](../MiniF2F/Test.lean#L1419) · `MiniF2F.Test.amc12a_2021_p19`

## amc12a_2021_p22

Let a, b and c be real numbers. Let f be a function from ℝ to ℝ.

Suppose that f(x) = x<sup>3</sup> + a · x<sup>2</sup> + b · x + c for every x ∈ ℝ. Suppose that (the preimage of {0} under f) = {*cos*(2 · *π* / 7), *cos*(4 · *π* / 7), *cos*(6 · *π* / 7)}.

Then a · b · c = 1 / 32.

[Lean declaration](../MiniF2F/Test.lean#L1326) · `MiniF2F.Test.amc12a_2021_p22`

## amc12a_2021_p25

Let N ∈ ℕ.

Suppose that 0 < N.

Let f be a sequence of real numbers.

Suppose that for every n ∈ ℕ with 0 < n, in ℝ, f(n) = #*positive divisors*(n) / n<sup>(1 : ℝ) / 3</sup>. Suppose that for every n ∈ ℕ with n ≠ N and 0 < n, f(n) < f(N).

Then *sum*(*digits least significant first*(10, N)) = 9.

[Lean declaration](../MiniF2F/Test.lean#L1734) · `MiniF2F.Test.amc12a_2021_p25`

## amc12b_2002_p2

Let x ∈ ℤ be 4.

Then (3 · x − 2) · (4 · x + 1) − (3 · x − 2) · (4 · x) + 1 = 11.

[Lean declaration](../MiniF2F/Test.lean#L1550) · `MiniF2F.Test.amc12b_2002_p2`

## amc12b_2002_p4

Let n ∈ ℕ.

Suppose that 0 < n. Suppose that the *denominator* of (1 / 2 + 1 / 3 + 1 / 7 + 1 / n) = 1.

Then n = 42.

[Lean declaration](../MiniF2F/Test.lean#L1344) · `MiniF2F.Test.amc12b_2002_p4`

## amc12b_2002_p7

Let a, b and c be natural numbers.

Suppose that a, b, c > 0. Suppose that b = a + 1. Suppose that c = b + 1. Suppose that a · b · c = 8 · (a + b + c).

Then a<sup>2</sup> + (b<sup>2</sup> + c<sup>2</sup>) = 77.

[Lean declaration](../MiniF2F/Test.lean#L1152) · `MiniF2F.Test.amc12b_2002_p7`

## amc12b_2002_p19

Let a, b and c be real numbers.

Suppose that a, b, c > 0. Suppose that a · (b + c) = 152. Suppose that b · (c + a) = 162. Suppose that c · (a + b) = 170.

Then a · b · c = 720.

[Lean declaration](../MiniF2F/Test.lean#L1379) · `MiniF2F.Test.amc12b_2002_p19`

## amc12b_2020_p2

In ℝ, ((100<sup>2</sup> − 7<sup>2</sup>) / (70<sup>2</sup> − 11<sup>2</sup>)) · ((70 − 11) · (70 + 11) / ((100 − 7) · (100 + 7))) = 1.

[Lean declaration](../MiniF2F/Test.lean#L835) · `MiniF2F.Test.amc12b_2020_p2`

## amc12b_2020_p6

Let n ≥ 9.

Then there is x ∈ ℕ such that in ℝ, x<sup>2</sup> = ((n + 2)! − (n + 1)!) / n!.

[Lean declaration](../MiniF2F/Test.lean#L1249) · `MiniF2F.Test.amc12b_2020_p6`

## amc12b_2020_p13

√(*log*(6) / *log*(2) + *log*(6) / *log*(3)) = √(*log*(3) / *log*(2)) + √(*log*(2) / *log*(3)).

[Lean declaration](../MiniF2F/Test.lean#L1638) · `MiniF2F.Test.amc12b_2020_p13`

## amc12b_2020_p21

Let S be a finite set of natural numbers.

Suppose that for every n ∈ ℕ, n ∈ S if and only if (0 < n and in ℝ, (n + 1000) / 70 = ⌊√n⌋).

Then #S = 6.

[Lean declaration](../MiniF2F/Test.lean#L1080) · `MiniF2F.Test.amc12b_2020_p21`

## amc12b_2020_p22

1 / 12 is the greatest r ∈ ℝ for which there is t ∈ ℝ such that (2<sup>t</sup> − 3 · t) · t / 4<sup>t</sup> = r.

[Lean declaration](../MiniF2F/Test.lean#L1396) · `MiniF2F.Test.amc12b_2020_p22`

## amc12b_2021_p1

Let S be a finite set of integers.

Suppose that for every x ∈ ℤ, x ∈ S if and only if |x| < 3 · *π*.

Then #S = 19.

[Lean declaration](../MiniF2F/Test.lean#L1618) · `MiniF2F.Test.amc12b_2021_p1`

## amc12b_2021_p3

Let x ∈ ℝ.

Suppose that 2 + 1 / (1 + 1 / (2 + 2 / (3 + x))) = 144 / 53.

Then x = 3 / 4.

[Lean declaration](../MiniF2F/Test.lean#L829) · `MiniF2F.Test.amc12b_2021_p3`

## amc12b_2021_p4

Let m and a be natural numbers.

Suppose that m, a > 0. Suppose that in ℝ, m / a = 3 / 4.

Then in ℝ, (84 · m + 70 · a) / (m + a) = 76.

[Lean declaration](../MiniF2F/Test.lean#L1202) · `MiniF2F.Test.amc12b_2021_p4`

## amc12b_2021_p9

Let L = *log*(2).

Then (*log*(80) / L) / (L / *log*(40)) − (*log*(160) / L) / (L / *log*(20)) = 2.

[Lean declaration](../MiniF2F/Test.lean#L1039) · `MiniF2F.Test.amc12b_2021_p9`

## amc12b_2021_p13

Let S be a finite set of real numbers.

Suppose that for every x ∈ ℝ, x ∈ S if and only if (0 < x ≤ 2 · *π* and 1 − 3 · *sin*(x) + 5 · *cos*(3 · x) = 0).

Then #S = 6.

[Lean declaration](../MiniF2F/Test.lean#L1643) · `MiniF2F.Test.amc12b_2021_p13`

## amc12b_2021_p18

Let z ∈ ℂ.

Suppose that 12 · (*squared modulus*)(z) = 2 · (*squared modulus*)(z + 2) + (*squared modulus*)(z<sup>2</sup> + 1) + 31.

Then z + 6 / z = −2.

[Lean declaration](../MiniF2F/Test.lean#L1358) · `MiniF2F.Test.amc12b_2021_p18`

## Declarations without a checked reading

- `MiniF2F.Test.amc12a_2020_p7`: no checked reading yet (Lean: elaboration error: failed to synthesize instance of type class)

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some functions read as a noun phrase: “the *denominator* of X” stands for *denominator*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *cos* | `Real.cos` |
| *denominator* | `Rat.den` |
| *digits least significant first* | `Nat.digits` |
| *even* | `Even` |
| *log* | `Real.log` |
| *number with digits least significant first* | `Nat.ofDigits` |
| *numerator* | `Rat.num` |
| *odd* | `Odd` |
| *positive divisors* | `Nat.divisors` |
| *prime* | `Nat.Prime` |
| *rational as real* | `Rat.cast` |
| *sin* | `Real.sin` |
| *squared modulus* | `Complex.normSq` |
| *sum* | `List.sum` |
| *tan* | `Real.tan` |
| *π* | `Real.pi` |
