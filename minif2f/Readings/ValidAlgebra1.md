# Valid set: MATH dataset, algebra (1 of 2), 36 problems

Declarations: MiniF2F/Valid.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## mathd_algebra_10

In ℝ, |((120 : ℝ) / 100) · 30 − (130 / 100) · 20| = 10.

[Lean declaration](../MiniF2F/Valid.lean#L1800) · `MiniF2F.Valid.mathd_algebra_10`

## mathd_algebra_11

Let a and b be real numbers.

Suppose that a ≠ b. Suppose that a ≠ 2 · b. Suppose that (4 · a + 3 · b) / (a − 2 · b) = 5.

Then (a + 11 · b) / (a − b) = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1488) · `MiniF2F.Valid.mathd_algebra_11`

## mathd_algebra_13

Let a and b be real numbers.

Suppose that for every x ∈ ℝ, if (x − 3 ≠ 0 and x − 5 ≠ 0), then 4 · x / (x<sup>2</sup> − 8 · x + 15) = a / (x − 3) + b / (x − 5).

Then (a, b) = (−6, 10).

[Lean declaration](../MiniF2F/Valid.lean#L828) · `MiniF2F.Valid.mathd_algebra_13`

## mathd_algebra_15

Let s be a sequence of sequences of natural numbers.

Suppose that for all natural numbers a and b, if (a, b > 0), then s(a, b) = a<sup>b</sup> + b<sup>a</sup>.

Then s(2, 6) = 100.

[Lean declaration](../MiniF2F/Valid.lean#L1189) · `MiniF2F.Valid.mathd_algebra_15`

## mathd_algebra_22

log_(5<sup>2</sup>)(5<sup>4</sup>) = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1314) · `MiniF2F.Valid.mathd_algebra_22`

## mathd_algebra_28

25 / 8 is the greatest c ∈ ℝ for which there is x ∈ ℝ such that 2 · x<sup>2</sup> + 5 · x + c = 0.

[Lean declaration](../MiniF2F/Valid.lean#L1034) · `MiniF2F.Valid.mathd_algebra_28`

## mathd_algebra_31

Let x ∈ [0, ∞). Let u be a sequence of nonnegative real numbers.

Suppose that u(n + 1) = (*square root*)(x + u(n)) for every n ∈ ℕ. Suppose that u *tends to* the *neighborhood filter* of 9 along the *filter at plus infinity*.

Then 9 = (*square root*)(x + 9).

[Lean declaration](../MiniF2F/Valid.lean#L1597) · `MiniF2F.Valid.mathd_algebra_31`

## mathd_algebra_35

Let p and q be functions from ℝ to ℝ.

Suppose that p(x) = 2 − x<sup>2</sup> for every x ∈ ℝ. Suppose that for every x ∈ ℝ with x ≠ 0, q(x) = 6 / x.

Then p(q(2)) = −7.

[Lean declaration](../MiniF2F/Valid.lean#L1072) · `MiniF2F.Valid.mathd_algebra_35`

## mathd_algebra_37

Let x and y be real numbers.

Suppose that x + y = 7. Suppose that 3 · x + y = 45.

Then x<sup>2</sup> − y<sup>2</sup> = 217.

[Lean declaration](../MiniF2F/Valid.lean#L1370) · `MiniF2F.Valid.mathd_algebra_37`

## mathd_algebra_43

Let a and b be real numbers. Let f be a function from ℝ to ℝ.

Suppose that f(x) = a · x + b for every x ∈ ℝ. Suppose that f(7) = 4. Suppose that f(6) = 3.

Then f(3) = 0.

[Lean declaration](../MiniF2F/Valid.lean#L1212) · `MiniF2F.Valid.mathd_algebra_43`

## mathd_algebra_48

Let q and e be complex numbers.

Suppose that q = 9 − 4 · *i*. Suppose that e = −3 − 4 · *i*.

Then q − e = 12.

[Lean declaration](../MiniF2F/Valid.lean#L910) · `MiniF2F.Valid.mathd_algebra_48`

## mathd_algebra_51

Let a and b be real numbers.

Suppose that a, b > 0. Suppose that a + b = 35. Suppose that a = (2 / 5) · b.

Then b − a = 15.

[Lean declaration](../MiniF2F/Valid.lean#L1796) · `MiniF2F.Valid.mathd_algebra_51`

## mathd_algebra_55

Let q and p be real numbers.

Suppose that q = 2 − 4 + 6 − 8 + 10 − 12 + 14. Suppose that p = 3 − 6 + 9 − 12 + 15 − 18 + 21.

Then q / p = 2 / 3.

[Lean declaration](../MiniF2F/Valid.lean#L1225) · `MiniF2F.Valid.mathd_algebra_55`

## mathd_algebra_59

Let b ∈ ℝ.

Suppose that in ℝ, 4<sup>b</sup> + 2<sup>3</sup> = 12.

Then in ℝ, b = 1.

[Lean declaration](../MiniF2F/Valid.lean#L1284) · `MiniF2F.Valid.mathd_algebra_59`

## mathd_algebra_67

Let f and g be functions from ℝ to ℝ.

Suppose that f(x) = 5 · x + 3 for every x ∈ ℝ. Suppose that g(x) = x<sup>2</sup> − 2 for every x ∈ ℝ.

Then g(f(−1)) = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1630) · `MiniF2F.Valid.mathd_algebra_67`

## mathd_algebra_69

Let rows and seats be natural numbers.

Suppose that rows · seats = 450. Suppose that (rows + 5) · (seats − 3)₊ = 450.

Then rows = 25.

[Lean declaration](../MiniF2F/Valid.lean#L1048) · `MiniF2F.Valid.mathd_algebra_69`

## mathd_algebra_73

Let p, q, r and x be complex numbers.

Suppose that (x − p) · (x − q) = (r − p) · (r − q). Suppose that x ≠ r.

Then x = p + q − r.

[Lean declaration](../MiniF2F/Valid.lean#L957) · `MiniF2F.Valid.mathd_algebra_73`

## mathd_algebra_77

Let a and b be real numbers. Let f be a function from ℝ to ℝ.

Suppose that a ≠ 0 and b ≠ 0 and a ≠ b. Suppose that f(x) = x<sup>2</sup> + a · x + b for every x ∈ ℝ. Suppose that f(a) = 0. Suppose that f(b) = 0.

Then a = 1 and b = −2.

[Lean declaration](../MiniF2F/Valid.lean#L1460) · `MiniF2F.Valid.mathd_algebra_77`

## mathd_algebra_96

Let x, y, z and a be real numbers.

Suppose that x, y, z > 0. Suppose that *log*(x) − *log*(y) = a. Suppose that *log*(y) − *log*(z) = 15. Suppose that *log*(z) − *log*(x) = −7.

Then a = −8.

[Lean declaration](../MiniF2F/Valid.lean#L1240) · `MiniF2F.Valid.mathd_algebra_96`

## mathd_algebra_101

{x ∈ ℝ : x<sup>2</sup> − 5 · x − 4 ≤ 10} = the closed interval [−2, 7].

[Lean declaration](../MiniF2F/Valid.lean#L989) · `MiniF2F.Valid.mathd_algebra_101`

## mathd_algebra_104

Let x ∈ ℝ.

Suppose that 125 / 8 = x / 12.

Then x = 375 / 2.

[Lean declaration](../MiniF2F/Valid.lean#L1393) · `MiniF2F.Valid.mathd_algebra_104`

## mathd_algebra_109

Let a and b be real numbers.

Suppose that 3 · a + 2 · b = 12. Suppose that a = 4.

Then b = 0.

[Lean declaration](../MiniF2F/Valid.lean#L1480) · `MiniF2F.Valid.mathd_algebra_109`

## mathd_algebra_110

Let q and e be complex numbers.

Suppose that q = 2 − 2 · *i*. Suppose that e = 5 + 5 · *i*.

Then q · e = 20.

[Lean declaration](../MiniF2F/Valid.lean#L1148) · `MiniF2F.Valid.mathd_algebra_110`

## mathd_algebra_116

Let k ∈ ℝ. Let x ∈ ℝ be (13 − √131) / 4.

Suppose that 2 · x<sup>2</sup> − 13 · x + k = 0.

Then k = 19 / 4.

[Lean declaration](../MiniF2F/Valid.lean#L807) · `MiniF2F.Valid.mathd_algebra_116`

## mathd_algebra_119

Let d and e be real numbers.

Suppose that 2 · d = 17 · e − 8. Suppose that 2 · e = d − 9.

Then e = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1687) · `MiniF2F.Valid.mathd_algebra_119`

## mathd_algebra_123

Let a and b be natural numbers.

Suppose that a, b > 0. Suppose that a + b = 20. Suppose that a = 3 · b.

Then (a − b)₊ = 10.

[Lean declaration](../MiniF2F/Valid.lean#L1640) · `MiniF2F.Valid.mathd_algebra_123`

## mathd_algebra_126

Let x and y be real numbers.

Suppose that 2 · 3 = x − 9. Suppose that 2 · (−5) = y + 1.

Then (x, y) = (15, −11).

[Lean declaration](../MiniF2F/Valid.lean#L1056) · `MiniF2F.Valid.mathd_algebra_126`

## mathd_algebra_126.variants.lineMap

Let x and y be real numbers.

Suppose that *linear interpolation*(ℝ, (x, y), (−9, 1))(1 / 2) = (3, −5).

Then (x, y) = (15, −11).

[Lean declaration](../MiniF2F/Valid.lean#L1059) · `MiniF2F.Valid.mathd_algebra_126.variants.lineMap`

## mathd_algebra_131

Let a and b be real numbers. Let f be a function from ℝ to ℝ.

Suppose that f(x) = 2 · x<sup>2</sup> − 7 · x + 2 for every x ∈ ℝ. Suppose that f(a) = 0. Suppose that f(b) = 0. Suppose that a ≠ b.

Then 1 / (a − 1) + 1 / (b − 1) = −1.

[Lean declaration](../MiniF2F/Valid.lean#L1303) · `MiniF2F.Valid.mathd_algebra_131`

## mathd_algebra_132

Let x ∈ ℝ. Let f and g be functions from ℝ to ℝ.

Suppose that f(x_1) = x_1 + 2 for every x_1 ∈ ℝ. Suppose that g(x_1) = x_1<sup>2</sup> for every x_1 ∈ ℝ. Suppose that f(g(x)) = g(f(x)).

Then x = −1 / 2.

[Lean declaration](../MiniF2F/Valid.lean#L1357) · `MiniF2F.Valid.mathd_algebra_132`

## mathd_algebra_140

Let a, b and c be real numbers.

Suppose that a, b, c > 0. Suppose that 24 · x<sup>2</sup> − 19 · x − 35 = (a · x − 5) · (2 · (b · x) + c) for every x ∈ ℝ.

Then a · b − 3 · c = −9.

[Lean declaration](../MiniF2F/Valid.lean#L1010) · `MiniF2F.Valid.mathd_algebra_140`

## mathd_algebra_144

Let a, b, c and d be natural numbers.

Suppose that a, b, c, d > 0. Suppose that in ℤ, c − b = d. Suppose that in ℤ, b − a = d. Suppose that a + b + c = 60. Suppose that a + b > c.

Then d < 10.

[Lean declaration](../MiniF2F/Valid.lean#L1443) · `MiniF2F.Valid.mathd_algebra_144`

## mathd_algebra_149

Let f be a function from ℝ to ℝ.

Suppose that for every x ∈ ℝ with x < −5, f(x) = x<sup>2</sup> + 5. Suppose that for every x ∈ ℝ with x ≥ −5, f(x) = 3 · x − 8.

Let h₂ be a *finite enumeration* over (members of (the preimage of {10} under f)).

Then (the sum of k over all k ∈ *finite set of*((the preimage of {10} under f))) = 6.

[Lean declaration](../MiniF2F/Valid.lean#L1352) · `MiniF2F.Valid.mathd_algebra_149`

## mathd_algebra_151

⌈√27⌉ − ⌊√26⌋ = 1.

[Lean declaration](../MiniF2F/Valid.lean#L1180) · `MiniF2F.Valid.mathd_algebra_151`

## mathd_algebra_159

Let b ∈ ℝ. Let f be a function from ℝ to ℝ.

Suppose that f(x) = 3 · x<sup>4</sup> − 7 · x<sup>3</sup> + 2 · x<sup>2</sup> − b · x + 1 for every x ∈ ℝ. Suppose that f(1) = 1.

Then b = −2.

[Lean declaration](../MiniF2F/Valid.lean#L1547) · `MiniF2F.Valid.mathd_algebra_159`

## Declarations without a checked reading

- `MiniF2F.Valid.mathd_algebra_89`: no reading yet (ValueError: ^ with an integer exponent on ℤ is not known to be exact arithmetic, which a reading does not write yet)

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X *tends to* Z along the Y” stands for *tends to*(X, Y, Z). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *neighborhood filter* of X” stands for *neighborhood filter*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *filter at plus infinity* | `Filter.atTop` |
| *finite enumeration* | `Fintype` |
| *finite set of* | `Set.toFinset` |
| *i* | `Complex.I` |
| *linear interpolation* | `AffineMap.lineMap` |
| *log* | `Real.log` |
| *neighborhood filter* | `nhds` |
| *square root* | `NNReal.sqrt` |
| *tends to* | `Filter.Tendsto` |
