# Valid set: MATH dataset, number theory (1 of 2), 33 problems

Declarations: MiniF2F/Valid.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## mathd_numbertheory_13

Let u and v be natural numbers. Let S ⊆ ℕ.

Suppose that for every n ∈ ℕ, n ∈ S if and only if (0 < n and (14 · n) mod 100 = 46). Suppose that u is the *least element* of S. Suppose that v is the *least element* of S ∖ {u}.

Then ((u : ℚ) + (v : ℚ)) / 2 = 64.

[Lean declaration](../MiniF2F/Valid.lean#L811) · `MiniF2F.Valid.mathd_numbertheory_13`

## mathd_numbertheory_22

#{b ∈ *closed integer interval*(1, 9) : 10 · b + 6 *is a square*} = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1325) · `MiniF2F.Valid.mathd_numbertheory_22`

## mathd_numbertheory_24

(the sum of (11<sup>k</sup>) over all k ∈ ℕ with 1 ≤ k ≤ 9) mod 100 = 59.

[Lean declaration](../MiniF2F/Valid.lean#L979) · `MiniF2F.Valid.mathd_numbertheory_24`

## mathd_numbertheory_24.variants.digits

*zero-indexed entry*(*digits least significant first*(10, (the sum of (11<sup>k</sup>) over all k ∈ ℕ with 1 ≤ k ≤ 9)), 1) = 5.

[Lean declaration](../MiniF2F/Valid.lean#L982) · `MiniF2F.Valid.mathd_numbertheory_24.variants.digits`

## mathd_numbertheory_30

(33818<sup>2</sup> + 33819<sup>2</sup> + 33820<sup>2</sup> + 33821<sup>2</sup> + 33822<sup>2</sup>) mod 17 = 0.

[Lean declaration](../MiniF2F/Valid.lean#L1664) · `MiniF2F.Valid.mathd_numbertheory_30`

## mathd_numbertheory_32

Let S be a finite set of natural numbers.

Suppose that for every n ∈ ℕ, n ∈ S if and only if n ∣ 36.

Then (the sum of k over all k ∈ S) = 91.

[Lean declaration](../MiniF2F/Valid.lean#L944) · `MiniF2F.Valid.mathd_numbertheory_32`

## mathd_numbertheory_33

There is n < 398 such that (n · 7) mod 398 = 1.

[Lean declaration](../MiniF2F/Valid.lean#L875) · `MiniF2F.Valid.mathd_numbertheory_33`

## mathd_numbertheory_33.variants.answer_tag

57 ∈ {n ∈ ℕ : n < 398 and (n · 7) mod 398 = 1}.

[Lean declaration](../MiniF2F/Valid.lean#L882) · `MiniF2F.Valid.mathd_numbertheory_33.variants.answer_tag`

## mathd_numbertheory_33.variants.num_eq

Let n ∈ ℕ.

Suppose that n < 398. Suppose that (n · 7) mod 398 = 1.

Then n = 57.

[Lean declaration](../MiniF2F/Valid.lean#L878) · `MiniF2F.Valid.mathd_numbertheory_33.variants.num_eq`

## mathd_numbertheory_35

(the sum of k over all k ∈ *positive divisors*(*integer square root*(196))) = 24.

[Lean declaration](../MiniF2F/Valid.lean#L1083) · `MiniF2F.Valid.mathd_numbertheory_35`

## mathd_numbertheory_37

*lcm*(9999, 100001) = 90900909.

[Lean declaration](../MiniF2F/Valid.lean#L1361) · `MiniF2F.Valid.mathd_numbertheory_37`

## mathd_numbertheory_42

Let S ⊆ ℕ. Let u and v be natural numbers.

Suppose that for every a ∈ ℕ, a ∈ S if and only if (0 < a and (27 · a) mod 40 = 17). Suppose that u is the *least element* of S. Suppose that v is the *least element* of S ∖ {u}.

Then u + v = 62.

[Lean declaration](../MiniF2F/Valid.lean#L1140) · `MiniF2F.Valid.mathd_numbertheory_42`

## mathd_numbertheory_42.variants.Nat.nth

*zero-indexed increasing enumeration*((the property a ↦ 0 < a and (27 · a) mod 40 = 17), 0) + *zero-indexed increasing enumeration*((the property a ↦ 0 < a and (27 · a) mod 40 = 17), 1) = 62.

[Lean declaration](../MiniF2F/Valid.lean#L1144) · `MiniF2F.Valid.mathd_numbertheory_42.variants.Nat.nth`

## mathd_numbertheory_43

233 is the greatest n ∈ ℕ such that 15<sup>n</sup> ∣ 942!.

[Lean declaration](../MiniF2F/Valid.lean#L1233) · `MiniF2F.Valid.mathd_numbertheory_43`

## mathd_numbertheory_45

*gcd*(6432, 132) + 11 = 23.

[Lean declaration](../MiniF2F/Valid.lean#L1017) · `MiniF2F.Valid.mathd_numbertheory_45`

## mathd_numbertheory_48

Let b ∈ ℕ.

Suppose that 0 < b. Suppose that 3 · b<sup>2</sup> + 2 · b + 1 = 57.

Then b = 4.

[Lean declaration](../MiniF2F/Valid.lean#L897) · `MiniF2F.Valid.mathd_numbertheory_48`

## mathd_numbertheory_48.variants.digits

Let b ∈ ℕ.

Suppose that 0 < b. Suppose that *number with digits least significant first*(b, [1, 2, 3]) = 57.

Then b = 4.

[Lean declaration](../MiniF2F/Valid.lean#L900) · `MiniF2F.Valid.mathd_numbertheory_48.variants.digits`

## mathd_numbertheory_64

39 is the least x ∈ ℕ such that 30 · x ≡ 42 (mod 47).

[Lean declaration](../MiniF2F/Valid.lean#L869) · `MiniF2F.Valid.mathd_numbertheory_64`

## mathd_numbertheory_81

71 mod 3 = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1125) · `MiniF2F.Valid.mathd_numbertheory_81`

## mathd_numbertheory_84

In ℤ, ⌊((9 : ℝ) / (160 : ℝ)) · (100 : ℝ)⌋ = 5.

[Lean declaration](../MiniF2F/Valid.lean#L1752) · `MiniF2F.Valid.mathd_numbertheory_84`

## mathd_numbertheory_92

Let n ∈ ℕ.

Suppose that (5 · n) mod 17 = 8.

Then n mod 17 = 5.

[Lean declaration](../MiniF2F/Valid.lean#L1732) · `MiniF2F.Valid.mathd_numbertheory_92`

## mathd_numbertheory_101

(17 · 18) mod 4 = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1429) · `MiniF2F.Valid.mathd_numbertheory_101`

## mathd_numbertheory_102

(2<sup>8</sup>) mod 5 = 1.

[Lean declaration](../MiniF2F/Valid.lean#L1118) · `MiniF2F.Valid.mathd_numbertheory_102`

## mathd_numbertheory_109

Let v be a sequence of natural numbers.

Suppose that v(n) = (2 · n − 1)₊ for every n ∈ ℕ.

Then (the sum of v(k) over all k ∈ ℕ with 1 ≤ k ≤ 100) mod 7 = 4.

[Lean declaration](../MiniF2F/Valid.lean#L961) · `MiniF2F.Valid.mathd_numbertheory_109`

## mathd_numbertheory_110

Let a and b be natural numbers.

Suppose that a, b > 0 and b ≤ a. Suppose that (a + b) mod 10 = 2. Suppose that (2 · a + b) mod 10 = 1.

Then (a − b)₊ mod 10 = 6.

[Lean declaration](../MiniF2F/Valid.lean#L1528) · `MiniF2F.Valid.mathd_numbertheory_110`

## mathd_numbertheory_126

8 is the least a ∈ ℕ for which there is x ∈ ℕ such that 0 < x and *gcd*(a, 40) = x + 3 and *lcm*(a, 40) = x · (x + 3).

[Lean declaration](../MiniF2F/Valid.lean#L1571) · `MiniF2F.Valid.mathd_numbertheory_126`

## mathd_numbertheory_132

2004 mod 12 = 0.

[Lean declaration](../MiniF2F/Valid.lean#L923) · `MiniF2F.Valid.mathd_numbertheory_132`

## mathd_numbertheory_136

Let n ∈ ℕ.

Suppose that 123 · n + 17 = 39500.

Then n = 321.

[Lean declaration](../MiniF2F/Valid.lean#L1334) · `MiniF2F.Valid.mathd_numbertheory_136`

## mathd_numbertheory_149

(the sum of k over all k ∈ {x ∈ {0, 1, …, 49} : x mod 8 = 5 and x mod 6 = 3}) = 66.

[Lean declaration](../MiniF2F/Valid.lean#L841) · `MiniF2F.Valid.mathd_numbertheory_149`

## mathd_numbertheory_155

#{x ∈ *closed integer interval*(100, 999) : x mod 19 = 7} = 48.

[Lean declaration](../MiniF2F/Valid.lean#L1128) · `MiniF2F.Valid.mathd_numbertheory_155`

## mathd_numbertheory_156

13 is the greatest x ∈ ℕ for which there is n ∈ ℕ with 0 < n such that *gcd*(n + 7, 2 · n + 1) = x.

[Lean declaration](../MiniF2F/Valid.lean#L1435) · `MiniF2F.Valid.mathd_numbertheory_156`

## mathd_numbertheory_169

*gcd*(20!, 200000) = 40000.

[Lean declaration](../MiniF2F/Valid.lean#L816) · `MiniF2F.Valid.mathd_numbertheory_169`

## mathd_numbertheory_188

*gcd*(180, 168) = 12.

[Lean declaration](../MiniF2F/Valid.lean#L930) · `MiniF2F.Valid.mathd_numbertheory_188`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is the *least element* of X” stands for *least element*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *closed integer interval* | `Finset.Icc` |
| *digits least significant first* | `Nat.digits` |
| *gcd* | `Nat.gcd` |
| *integer square root* | `Nat.sqrt` |
| *is a square* | `IsSquare` |
| *lcm* | `Nat.lcm` |
| *least element* | `IsLeast` |
| *number with digits least significant first* | `Nat.ofDigits` |
| *positive divisors* | `Nat.divisors` |
| *zero-indexed entry* | `List.getI` |
| *zero-indexed increasing enumeration* | `Nat.nth` |
