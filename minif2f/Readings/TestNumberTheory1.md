# Test set: MATH dataset, number theory (1 of 2), 30 problems

Declarations: MiniF2F/Test.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## mathd_numbertheory_3

(the sum of ((x + 1)<sup>2</sup>) over all x ∈ {0, 1, …, 9}) mod 10 = 5.

[Lean declaration](../MiniF2F/Test.lean#L803) · `MiniF2F.Test.mathd_numbertheory_3`

## mathd_numbertheory_5

Let n ≥ 10.

Suppose that there is x ∈ ℕ such that x<sup>2</sup> = n. Suppose that there is t ∈ ℕ such that t<sup>3</sup> = n.

Then 64 ≤ n.

[Lean declaration](../MiniF2F/Test.lean#L1066) · `MiniF2F.Test.mathd_numbertheory_5`

## mathd_numbertheory_12

#{x ∈ *closed integer interval*(15, 85) : 20 ∣ x} = 4.

[Lean declaration](../MiniF2F/Test.lean#L943) · `MiniF2F.Test.mathd_numbertheory_12`

## mathd_numbertheory_34

Let x ∈ ℕ.

Suppose that x < 100. Suppose that (x · 9) mod 100 = 1.

Then x = 89.

[Lean declaration](../MiniF2F/Test.lean#L1195) · `MiniF2F.Test.mathd_numbertheory_34`

## mathd_numbertheory_66

194 mod 11 = 7.

[Lean declaration](../MiniF2F/Test.lean#L1615) · `MiniF2F.Test.mathd_numbertheory_66`

## mathd_numbertheory_85

1 · 3<sup>3</sup> + 2 · 3<sup>2</sup> + 2 · 3 + 2 = 53.

[Lean declaration](../MiniF2F/Test.lean#L1540) · `MiniF2F.Test.mathd_numbertheory_85`

## mathd_numbertheory_99

Let n ∈ ℕ.

Suppose that (2 · n) mod 47 = 15.

Then n mod 47 = 31.

[Lean declaration](../MiniF2F/Test.lean#L1268) · `MiniF2F.Test.mathd_numbertheory_99`

## mathd_numbertheory_100

Let n ∈ ℕ.

Suppose that 0 < n. Suppose that *gcd*(n, 40) = 10. Suppose that *lcm*(n, 40) = 280.

Then n = 70.

[Lean declaration](../MiniF2F/Test.lean#L1336) · `MiniF2F.Test.mathd_numbertheory_100`

## mathd_numbertheory_127

(the sum of (2<sup>k</sup>) over all k ∈ {0, 1, …, 100}) mod 7 = 3.

[Lean declaration](../MiniF2F/Test.lean#L1681) · `MiniF2F.Test.mathd_numbertheory_127`

## mathd_numbertheory_135

Let n, A, B and C be natural numbers.

Suppose that n = 3<sup>17</sup> + 3<sup>10</sup>. Suppose that 11 ∣ n + 1. Suppose that [A, B, C] is *pairwise related* by (x ↦ the property x_1 ↦ x ≠ x_1). Suppose that {A, B, C} < *closed integer interval*(0, 9). Suppose that A is *odd* and C is *odd*. Suppose that it is not the case that 3 ∣ B. Suppose that *digits least significant first*(10, n) = [B, A, B, C, C, A, C, B, A].

Then 100 · A + 10 · B + C = 129.

[Lean declaration](../MiniF2F/Test.lean#L1168) · `MiniF2F.Test.mathd_numbertheory_135`

## mathd_numbertheory_150

6 is the least n ∈ ℕ such that 7 + 30 · n is not *prime*.

[Lean declaration](../MiniF2F/Test.lean#L1744) · `MiniF2F.Test.mathd_numbertheory_150`

## mathd_numbertheory_175

(2<sup>2010</sup>) mod 10 = 4.

[Lean declaration](../MiniF2F/Test.lean#L992) · `MiniF2F.Test.mathd_numbertheory_175`

## mathd_numbertheory_185

Let n ∈ ℕ.

Suppose that n mod 5 = 3.

Then (2 · n) mod 5 = 1.

[Lean declaration](../MiniF2F/Test.lean#L1772) · `MiniF2F.Test.mathd_numbertheory_185`

## mathd_numbertheory_207

8 · 9<sup>2</sup> + 5 · 9 + 2 = 695.

[Lean declaration](../MiniF2F/Test.lean#L1070) · `MiniF2F.Test.mathd_numbertheory_207`

## mathd_numbertheory_212

(16<sup>17</sup> · 17<sup>18</sup> · 18<sup>19</sup>) mod 10 = 8.

[Lean declaration](../MiniF2F/Test.lean#L1433) · `MiniF2F.Test.mathd_numbertheory_212`

## mathd_numbertheory_222

Let b ∈ ℕ.

Suppose that *lcm*(120, b) = 3720. Suppose that *gcd*(120, b) = 8.

Then b = 248.

[Lean declaration](../MiniF2F/Test.lean#L1657) · `MiniF2F.Test.mathd_numbertheory_222`

## mathd_numbertheory_227

Let x, y and n be positive natural numbers.

Suppose that in ℝ, *underlying natural number*(x) / 4 + *underlying natural number*(y) / 6 = (*underlying natural number*(x) + *underlying natural number*(y)) / *underlying natural number*(n).

Then n = 5.

[Lean declaration](../MiniF2F/Test.lean#L980) · `MiniF2F.Test.mathd_numbertheory_227`

## mathd_numbertheory_229

(5<sup>30</sup>) mod 7 = 1.

[Lean declaration](../MiniF2F/Test.lean#L1333) · `MiniF2F.Test.mathd_numbertheory_229`

## mathd_numbertheory_233

Let b be an element of *integers modulo*(11<sup>2</sup>) equal to 24⁻¹.

Then b = 116.

[Lean declaration](../MiniF2F/Test.lean#L1275) · `MiniF2F.Test.mathd_numbertheory_233`

## mathd_numbertheory_234

Let a and b be natural numbers.

Suppose that 1 ≤ a ≤ 9 and b ≤ 9. Suppose that (10 · a + b)<sup>3</sup> = 912673.

Then a + b = 16.

[Lean declaration](../MiniF2F/Test.lean#L1649) · `MiniF2F.Test.mathd_numbertheory_234`

## mathd_numbertheory_235

(29 · 79 + 31 · 81) mod 10 = 2.

[Lean declaration](../MiniF2F/Test.lean#L1635) · `MiniF2F.Test.mathd_numbertheory_235`

## mathd_numbertheory_237

(the sum of k over all k ∈ {0, 1, …, 100}) mod 6 = 4.

[Lean declaration](../MiniF2F/Test.lean#L822) · `MiniF2F.Test.mathd_numbertheory_237`

## mathd_numbertheory_239

(the sum of k over all k ∈ ℕ with 1 ≤ k ≤ 12) mod 4 = 2.

[Lean declaration](../MiniF2F/Test.lean#L1547) · `MiniF2F.Test.mathd_numbertheory_239`

## mathd_numbertheory_247

Let n ∈ ℕ.

Suppose that (3 · n) mod 2 = 11.

Then n mod 11 = 8.

[Lean declaration](../MiniF2F/Test.lean#L1112) · `MiniF2F.Test.mathd_numbertheory_247`

## mathd_numbertheory_254

(239 + 174 + 83) mod 10 = 6.

[Lean declaration](../MiniF2F/Test.lean#L1492) · `MiniF2F.Test.mathd_numbertheory_254`

## mathd_numbertheory_277

60 is the least x ∈ ℕ for which there are m, n ∈ ℕ with *gcd*(m, n) = 6 and *lcm*(m, n) = 126 such that m + n = x.

[Lean declaration](../MiniF2F/Test.lean#L906) · `MiniF2F.Test.mathd_numbertheory_277`

## mathd_numbertheory_293

Let n ∈ ℕ with n ≤ 9.

Suppose that 11 ∣ 20 · 100 + 10 · n + 7.

Then n = 5.

[Lean declaration](../MiniF2F/Test.lean#L1056) · `MiniF2F.Test.mathd_numbertheory_293`

## mathd_numbertheory_296

4096 is the least n ∈ ℕ such that 2 ≤ n and there is x ∈ ℕ such that x<sup>3</sup> = n and there is t ∈ ℕ such that t<sup>4</sup> = n.

[Lean declaration](../MiniF2F/Test.lean#L1754) · `MiniF2F.Test.mathd_numbertheory_296`

## mathd_numbertheory_299

(1 · 3 · 5 · 7 · 9 · 11 · 13) mod 10 = 5.

[Lean declaration](../MiniF2F/Test.lean#L832) · `MiniF2F.Test.mathd_numbertheory_299`

## mathd_numbertheory_314

Let r ∈ ℕ with r = 1342 mod 13.

Then 6710 is the least n ∈ ℕ such that 0 < n and 1342 ∣ n and n mod 13 < r.

[Lean declaration](../MiniF2F/Test.lean#L1138) · `MiniF2F.Test.mathd_numbertheory_314`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “Y is *pairwise related* by X” stands for *pairwise related*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *closed integer interval* | `Finset.Icc` |
| *digits least significant first* | `Nat.digits` |
| *gcd* | `Nat.gcd` |
| *integers modulo* | `ZMod` |
| *lcm* | `Nat.lcm` |
| *odd* | `Odd` |
| *pairwise related* | `List.Pairwise` |
| *prime* | `Nat.Prime` |
| *underlying natural number* | `PNat.val` |
