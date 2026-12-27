# Test set: MATH dataset, number theory (2 of 2), 30 problems

Declarations: MiniF2F/Test.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## mathd_numbertheory_320

Let n ∈ ℕ.

Suppose that n < 101. Suppose that 101 ∣ (123456 − n)₊.

Then n = 34.

[Lean declaration](../MiniF2F/Test.lean#L1436) · `MiniF2F.Test.mathd_numbertheory_320`

## mathd_numbertheory_321

Let n be an element of *integers modulo*(1399) equal to 160⁻¹.

Then n = 1058.

[Lean declaration](../MiniF2F/Test.lean#L1292) · `MiniF2F.Test.mathd_numbertheory_321`

## mathd_numbertheory_328

(5<sup>999999</sup>) mod 7 = 6.

[Lean declaration](../MiniF2F/Test.lean#L954) · `MiniF2F.Test.mathd_numbertheory_328`

## mathd_numbertheory_341

Let A, B and C be natural numbers.

Suppose that A, B, C ≤ 9. Suppose that *digits least significant first*(10, (5<sup>100</sup>) mod 1000) = [C, B, A].

Then A + B + C = 13.

[Lean declaration](../MiniF2F/Test.lean#L1383) · `MiniF2F.Test.mathd_numbertheory_341`

## mathd_numbertheory_342

54 mod 6 = 0.

[Lean declaration](../MiniF2F/Test.lean#L1073) · `MiniF2F.Test.mathd_numbertheory_342`

## mathd_numbertheory_343

(the product of (2 · k + 1) over all k ∈ {0, 1, …, 5}) mod 10 = 5.

[Lean declaration](../MiniF2F/Test.lean#L1146) · `MiniF2F.Test.mathd_numbertheory_343`

## mathd_numbertheory_345

(2000 + 2001 + 2002 + 2003 + 2004 + 2005 + 2006) mod 7 = 0.

[Lean declaration](../MiniF2F/Test.lean#L947) · `MiniF2F.Test.mathd_numbertheory_345`

## mathd_numbertheory_353

Let S ∈ ℕ be the sum of k over all k ∈ ℕ with 2010 ≤ k ≤ 4018.

Then S mod 2009 = 0.

[Lean declaration](../MiniF2F/Test.lean#L931) · `MiniF2F.Test.mathd_numbertheory_353`

## mathd_numbertheory_427

Let A ∈ ℕ be the sum of k over all k ∈ *positive divisors*(500).

Then (the sum of k over all k ∈ {x ∈ *positive divisors*(A) : x is *prime*}) = 25.

[Lean declaration](../MiniF2F/Test.lean#L862) · `MiniF2F.Test.mathd_numbertheory_427`

## mathd_numbertheory_430

Let A, B and C be natural numbers.

Suppose that 1 ≤ A ≤ 9. Suppose that 1 ≤ B ≤ 9. Suppose that 1 ≤ C ≤ 9. Suppose that A ≠ B. Suppose that A ≠ C. Suppose that B ≠ C. Suppose that A + B = C. Suppose that (10 · A + A − B)₊ = 2 · C. Suppose that C · B = 10 · A + A + A.

Then A + B + C = 8.

[Lean declaration](../MiniF2F/Test.lean#L881) · `MiniF2F.Test.mathd_numbertheory_430`

## mathd_numbertheory_435

Let k ∈ ℕ.

Suppose that 0 < k. Suppose that *greatest common divisor*(6 · n + k, 6 · n + 3) = 1 for every n ∈ ℕ. Suppose that *greatest common divisor*(6 · n + k, 6 · n + 2) = 1 for every n ∈ ℕ. Suppose that *greatest common divisor*(6 · n + k, 6 · n + 1) = 1 for every n ∈ ℕ.

Then 5 ≤ k.

[Lean declaration](../MiniF2F/Test.lean#L1252) · `MiniF2F.Test.mathd_numbertheory_435`

## mathd_numbertheory_447

(the sum of (k mod 10) over all k ∈ {x ∈ *closed integer interval*(1, 49) : 3 ∣ x}) = 78.

[Lean declaration](../MiniF2F/Test.lean#L950) · `MiniF2F.Test.mathd_numbertheory_447`

## mathd_numbertheory_451

Let S be a finite set of natural numbers.

Suppose that for every n ∈ ℕ, n ∈ S if and only if (2010 ≤ n ≤ 2019 and there is m ∈ ℕ such that #*positive divisors*(m) = 4 and (the sum of p over all p ∈ *positive divisors*(m)) = n).

Then (the sum of k over all k ∈ S) = 2016.

[Lean declaration](../MiniF2F/Test.lean#L957) · `MiniF2F.Test.mathd_numbertheory_451`

## mathd_numbertheory_457

17 is the least n ∈ ℕ such that 0 < n and 80325 ∣ n!.

[Lean declaration](../MiniF2F/Test.lean#L1159) · `MiniF2F.Test.mathd_numbertheory_457`

## mathd_numbertheory_483

Let A be a sequence of natural numbers.

Suppose that A(1) = 1. Suppose that A(2) = 1. Suppose that A(n + 2) = A(n + 1) + A(n) for every n ∈ ℕ.

Then A(100) mod 4 = 3.

[Lean declaration](../MiniF2F/Test.lean#L1076) · `MiniF2F.Test.mathd_numbertheory_483`

## mathd_numbertheory_495

108 is the least x ∈ ℕ for which there are A, B ∈ ℕ with (A, B > 0), A mod 10 = 2, B mod 10 = 4 and *gcd*(A, B) = 6 such that *lcm*(A, B) = x.

[Lean declaration](../MiniF2F/Test.lean#L1089) · `MiniF2F.Test.mathd_numbertheory_495`

## mathd_numbertheory_517

(121 · 122 · 123) mod 4 = 2.

[Lean declaration](../MiniF2F/Test.lean#L1562) · `MiniF2F.Test.mathd_numbertheory_517`

## mathd_numbertheory_521

Let m and n be natural numbers.

Suppose that m is *even*. Suppose that n is *even*. Suppose that (m − n)₊ = 2. Suppose that m · n = 288.

Then m = 18.

[Lean declaration](../MiniF2F/Test.lean#L1583) · `MiniF2F.Test.mathd_numbertheory_521`

## mathd_numbertheory_541

Let m and n be natural numbers.

Suppose that 1 < m. Suppose that 1 < n. Suppose that m · n = 2005.

Then m + n = 406.

[Lean declaration](../MiniF2F/Test.lean#L1711) · `MiniF2F.Test.mathd_numbertheory_541`

## mathd_numbertheory_551

1529 mod 6 = 5.

[Lean declaration](../MiniF2F/Test.lean#L1366) · `MiniF2F.Test.mathd_numbertheory_551`

## mathd_numbertheory_552

Let f, g and h be functions from ℕ<sup>+</sup> to ℕ.

Suppose that f(x) = 12 · *underlying natural number*(x) + 7 for every x ∈ ℕ<sup>+</sup>. Suppose that g(x) = 5 · *underlying natural number*(x) + 2 for every x ∈ ℕ<sup>+</sup>. Suppose that h(x) = *gcd*(f(x), g(x)) for every x ∈ ℕ<sup>+</sup>.

Let h₃ be a *finite enumeration* over (members of *range*(h)).

Then (the sum of k over all k ∈ *finite set of*(*range*(h))) = 12.

[Lean declaration](../MiniF2F/Test.lean#L1034) · `MiniF2F.Test.mathd_numbertheory_552`

## mathd_numbertheory_559

14 is the least x ∈ ℕ such that 0 < x and x mod 3 = 2 and there is y ∈ ℕ such that y mod 5 = 4 and x mod 10 = y mod 10.

[Lean declaration](../MiniF2F/Test.lean#L912) · `MiniF2F.Test.mathd_numbertheory_559`

## mathd_numbertheory_582

Let n ∈ ℕ.

Suppose that 0 < n. Suppose that 3 ∣ n.

Then (n + 4 + (n + 6) + (n + 8)) mod 9 = 0.

[Lean declaration](../MiniF2F/Test.lean#L1779) · `MiniF2F.Test.mathd_numbertheory_582`

## mathd_numbertheory_618

Let n ∈ ℕ. Let p be a sequence of natural numbers.

Suppose that p(x) = (x<sup>2</sup> − x)₊ + 41 for every x ∈ ℕ. Suppose that n > 0. Suppose that 1 < *gcd*(p(n), p(n + 1)).

Then 41 ≤ n.

[Lean declaration](../MiniF2F/Test.lean#L1240) · `MiniF2F.Test.mathd_numbertheory_618`

## mathd_numbertheory_711

72 is the least x ∈ ℕ for which there are m, n ∈ ℕ with (m, n > 0), *greatest common divisor*(m, n) = 8 and *least common multiple*(m, n) = 112 such that m + n = x.

[Lean declaration](../MiniF2F/Test.lean#L1387) · `MiniF2F.Test.mathd_numbertheory_711`

## mathd_numbertheory_728

(29<sup>13</sup> − 5<sup>13</sup>)₊ mod 7 = 3.

[Lean declaration](../MiniF2F/Test.lean#L1027) · `MiniF2F.Test.mathd_numbertheory_728`

## mathd_numbertheory_764

Let p ∈ ℕ.

Suppose that p is *prime*. Suppose that 7 ≤ p.

Then (the sum of (((k : *integers modulo*(p))⁻¹) · (((k : *integers modulo*(p)) + 1)⁻¹)) over all k ∈ ℕ with 1 ≤ k ≤ (p − 2)₊) = 2.

[Lean declaration](../MiniF2F/Test.lean#L1198) · `MiniF2F.Test.mathd_numbertheory_764`

## mathd_numbertheory_765

−449 is the greatest x ∈ ℤ such that x < 0 and (24 · x) mod 1199 = 15.

[Lean declaration](../MiniF2F/Test.lean#L986) · `MiniF2F.Test.mathd_numbertheory_765`

## mathd_numbertheory_769

(129<sup>34</sup> + 96<sup>38</sup>) mod 11 = 9.

[Lean declaration](../MiniF2F/Test.lean#L1059) · `MiniF2F.Test.mathd_numbertheory_769`

## mathd_numbertheory_1124

Let n ∈ ℕ with n ≤ 9.

Suppose that 18 ∣ 374 · 10 + n.

Then n = 4.

[Lean declaration](../MiniF2F/Test.lean#L815) · `MiniF2F.Test.mathd_numbertheory_1124`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *closed integer interval* | `Finset.Icc` |
| *digits least significant first* | `Nat.digits` |
| *even* | `Even` |
| *finite enumeration* | `Fintype` |
| *finite set of* | `Set.toFinset` |
| *gcd* | `Nat.gcd` |
| *greatest common divisor* | `GCDMonoid.gcd` |
| *integers modulo* | `ZMod` |
| *lcm* | `Nat.lcm` |
| *least common multiple* | `GCDMonoid.lcm` |
| *positive divisors* | `Nat.divisors` |
| *prime* | `Nat.Prime` |
| *range* | `Set.range` |
| *underlying natural number* | `PNat.val` |
