# Valid set: MATH dataset, algebra (2 of 2), 35 problems

Declarations: MiniF2F/Valid.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## mathd_algebra_181

Let n ∈ ℝ.

Suppose that n ≠ 3. Suppose that (n + 5) / (n − 3) = 2.

Then n = 11.

[Lean declaration](../MiniF2F/Valid.lean#L1759) · `MiniF2F.Valid.mathd_algebra_181`

## mathd_algebra_182

Let y ∈ ℂ.

Then 7 · (3 · y + 2) = 21 · y + 14.

[Lean declaration](../MiniF2F/Valid.lean#L796) · `MiniF2F.Valid.mathd_algebra_182`

## mathd_algebra_185

Let s be a finite set of integers. Let f be a function from ℤ to ℤ.

Suppose that f(x) = |x + 4| for every x ∈ ℤ. Suppose that for every x ∈ ℤ, x ∈ s if and only if f(x) < 9.

Then #s = 17.

[Lean declaration](../MiniF2F/Valid.lean#L1257) · `MiniF2F.Valid.mathd_algebra_185`

## mathd_algebra_190

In ℝ, (3 / 8 + 7 / 8) / (4 / 5) = 25 / 16.

[Lean declaration](../MiniF2F/Valid.lean#L1419) · `MiniF2F.Valid.mathd_algebra_190`

## mathd_algebra_192

Let q, e and d be complex numbers.

Suppose that q = 11 − 5 · *i*. Suppose that e = 11 + 5 · *i*. Suppose that d = 2 · *i*.

Then q · e · d = 292 · *i*.

[Lean declaration](../MiniF2F/Valid.lean#L1110) · `MiniF2F.Valid.mathd_algebra_192`

## mathd_algebra_206

Let a and b be real numbers. Let f be a function from ℝ to ℝ.

Suppose that f(x) = x<sup>2</sup> + a · x + b for every x ∈ ℝ. Suppose that 2 · a ≠ b. Suppose that f(2 · a) = 0. Suppose that f(b) = 0.

Then a + b = −1.

[Lean declaration](../MiniF2F/Valid.lean#L1728) · `MiniF2F.Valid.mathd_algebra_206`

## mathd_algebra_214

Let a ∈ ℝ. Let f be a function from ℝ to ℝ.

Suppose that f(x) = a · (x − 2)<sup>2</sup> + 3 for every x ∈ ℝ. Suppose that f(4) = 4.

Then f(6) = 7.

[Lean declaration](../MiniF2F/Valid.lean#L1236) · `MiniF2F.Valid.mathd_algebra_214`

## mathd_algebra_224

Let S be a finite set of natural numbers.

Suppose that for every n ∈ ℕ, n ∈ S if and only if (7 / 2 > √n > 2).

Then #S = 8.

[Lean declaration](../MiniF2F/Valid.lean#L933) · `MiniF2F.Valid.mathd_algebra_224`

## mathd_algebra_234

Let d ∈ ℝ.

Suppose that (27 / 125) · d = 9 / 25.

Then (3 / 5) · d<sup>3</sup> = 25 / 9.

[Lean declaration](../MiniF2F/Valid.lean#L1287) · `MiniF2F.Valid.mathd_algebra_234`

## mathd_algebra_245

Let x ∈ ℝ.

Suppose that x ≠ 0.

Then ((4 / x)⁻¹) · (3 · x<sup>3</sup> / x)<sup>2</sup> · ((1 / (2 · x))⁻¹)<sup>3</sup> = 18 · x<sup>8</sup>.

[Lean declaration](../MiniF2F/Valid.lean#L1027) · `MiniF2F.Valid.mathd_algebra_245`

## mathd_algebra_251

Let x ∈ ℝ.

Suppose that x ≠ 0. Suppose that 3 + 1 / x = 7 / x.

Then x = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1749) · `MiniF2F.Valid.mathd_algebra_251`

## mathd_algebra_267

Let x ∈ ℝ.

Suppose that x ≠ 1. Suppose that x ≠ −2. Suppose that (x + 1) / (x − 1) = (x − 2) / (x + 2).

Then x = 0.

[Lean declaration](../MiniF2F/Valid.lean#L1668) · `MiniF2F.Valid.mathd_algebra_267`

## mathd_algebra_282

Let f be a function from ℝ to ℝ.

Suppose that for every x ∈ ℝ, if x is not *irrational*, then f(x) = |⌊x⌋|. Suppose that for every x ∈ ℝ, if x is *irrational*, then f(x) = ⌈x⌉<sup>2</sup>.

Then f(*real nth root*(3, −8)) + f(−*π*) + f(√50) + f(9 / 2) = 79.

[Lean declaration](../MiniF2F/Valid.lean#L1447) · `MiniF2F.Valid.mathd_algebra_282`

## mathd_algebra_323

Let f be a bijection from real numbers to ℝ.

Suppose that *underlying function*(f, x) = x<sup>3</sup> − 8 for every x ∈ ℝ.

Then *inverse function*(f, *underlying function*(f, *inverse function*(f, 19))) = 3.

[Lean declaration](../MiniF2F/Valid.lean#L1575) · `MiniF2F.Valid.mathd_algebra_323`

## mathd_algebra_327

{a ∈ ℝ : (1 / 5) · |9 + 2 · a| < 1} = the closed interval [−7, −2].

[Lean declaration](../MiniF2F/Valid.lean#L1089) · `MiniF2F.Valid.mathd_algebra_327`

## mathd_algebra_393

Let f be a bijection from real numbers to ℝ.

Suppose that *underlying function*(f, x) = 4 · x<sup>3</sup> + 1 for every x ∈ ℝ.

Then *inverse function*(f, 33) = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1170) · `MiniF2F.Valid.mathd_algebra_393`

## mathd_algebra_405

Let S be a finite set of natural numbers.

Suppose that for every x ∈ ℕ, x ∈ S if and only if (0 < x and x<sup>2</sup> + 4 · x + 4 < 20).

Then #S = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1162) · `MiniF2F.Valid.mathd_algebra_405`

## mathd_algebra_410

4 is the least y ∈ ℝ for which there is x ∈ ℝ such that y = x<sup>2</sup> − 6 · x + 13.

[Lean declaration](../MiniF2F/Valid.lean#L1452) · `MiniF2F.Valid.mathd_algebra_410`

## mathd_algebra_421

Let a, b, c and d be real numbers.

Suppose that b = a<sup>2</sup> + 4 · a + 6. Suppose that b = (1 / 2) · a<sup>2</sup> + a + 6. Suppose that d = c<sup>2</sup> + 4 · c + 6. Suppose that d = (1 / 2) · c<sup>2</sup> + c + 6. Suppose that (a, b) ≠ (c, d). Suppose that a ≤ c.

Then c − a = 6.

[Lean declaration](../MiniF2F/Valid.lean#L1578) · `MiniF2F.Valid.mathd_algebra_421`

## mathd_algebra_422

Let x ∈ ℝ. Let f be a bijection from real numbers to ℝ.

Suppose that *underlying function*(f, x_1) = 5 · x_1 − 12 for every x_1 ∈ ℝ. Suppose that *underlying function*(f, x + 1) = *inverse function*(f, x).

Then x = 47 / 24.

[Lean declaration](../MiniF2F/Valid.lean#L947) · `MiniF2F.Valid.mathd_algebra_422`

## mathd_algebra_433

Let f be a function from ℝ to ℝ.

Suppose that f(x) = 3 · √(2 · x − 7) − 8 for every x ∈ ℝ.

Then f(8) = 1.

[Lean declaration](../MiniF2F/Valid.lean#L1052) · `MiniF2F.Valid.mathd_algebra_433`

## mathd_algebra_437

Let x and y be real numbers. Let n ∈ ℤ.

Suppose that x<sup>3</sup> = −45. Suppose that y<sup>3</sup> = −101. Suppose that n < x. Suppose that y < n.

Then n = −4.

[Lean declaration](../MiniF2F/Valid.lean#L1608) · `MiniF2F.Valid.mathd_algebra_437`

## mathd_algebra_451

Let f be a bijection from real numbers to ℝ.

Suppose that *inverse function*(f, −15) = 0. Suppose that *inverse function*(f, 0) = 3. Suppose that *inverse function*(f, 3) = 9. Suppose that *inverse function*(f, 9) = 20.

Then *underlying function*(f, *underlying function*(f, 9)) = 0.

[Lean declaration](../MiniF2F/Valid.lean#L1439) · `MiniF2F.Valid.mathd_algebra_451`

## mathd_algebra_455

Let x ∈ ℝ.

Suppose that 2 · (2 · (2 · (2 · x))) = 48.

Then x = 3.

[Lean declaration](../MiniF2F/Valid.lean#L1014) · `MiniF2F.Valid.mathd_algebra_455`

## mathd_algebra_462

((1 : ℚ) / 2 + 1 / 3) · (1 / 2 − 1 / 3) = 5 / 36.

[Lean declaration](../MiniF2F/Valid.lean#L859) · `MiniF2F.Valid.mathd_algebra_462`

## mathd_algebra_480

Let f be a function from ℝ to ℝ.

Suppose that for every x ∈ ℝ with x < 0, f(x) = −(x<sup>2</sup>) − 1. Suppose that for every x ∈ ℝ, if (0 ≤ x < 4), then f(x) = 2. Suppose that for every x ∈ ℝ with x ≥ 4, f(x) = √x.

Then f(*π*) = 2.

[Lean declaration](../MiniF2F/Valid.lean#L1044) · `MiniF2F.Valid.mathd_algebra_480`

## mathd_algebra_482

Let m and n be natural numbers. Let k ∈ ℝ. Let f be a function from ℝ to ℝ.

Suppose that m is *prime*. Suppose that n is *prime*. Suppose that f(x) = x<sup>2</sup> − 12 · x + k for every x ∈ ℝ. Suppose that f(m) = 0. Suppose that f(n) = 0. Suppose that m ≠ n.

Then k = 35.

[Lean declaration](../MiniF2F/Valid.lean#L1735) · `MiniF2F.Valid.mathd_algebra_482`

## mathd_algebra_493

Let f be a function from ℝ to ℝ.

Suppose that f(x) = x<sup>2</sup> − 4 · √x + 1 for every x ∈ ℝ.

Then f(f(4)) = 70.

[Lean declaration](../MiniF2F/Valid.lean#L1403) · `MiniF2F.Valid.mathd_algebra_493`

## mathd_algebra_509

√((5 / √80 + √845 / 9 + √45) / √5) = 13 / 6.

[Lean declaration](../MiniF2F/Valid.lean#L1543) · `MiniF2F.Valid.mathd_algebra_509`

## mathd_algebra_510

Let x and y be real numbers.

Suppose that x + y = 13. Suppose that x · y = 24.

Then √(x<sup>2</sup> + y<sup>2</sup>) = 11.

[Lean declaration](../MiniF2F/Valid.lean#L1006) · `MiniF2F.Valid.mathd_algebra_510`

## mathd_algebra_536

3! · (2<sup>3</sup> + √9) / 2 = 33.

[Lean declaration](../MiniF2F/Valid.lean#L1311) · `MiniF2F.Valid.mathd_algebra_536`

## mathd_algebra_547

Let x and y be real numbers.

Suppose that x = 5. Suppose that y = 2.

Then √(x<sup>3</sup> − 2<sup>y</sup>) = 11.

[Lean declaration](../MiniF2F/Valid.lean#L1000) · `MiniF2F.Valid.mathd_algebra_547`

## mathd_algebra_568

Let a ∈ ℝ.

Then (a − 1) · (a + 1) · (a + 2) − (a − 2) · (a + 1) = a<sup>3</sup> + a<sup>2</sup>.

[Lean declaration](../MiniF2F/Valid.lean#L1508) · `MiniF2F.Valid.mathd_algebra_568`

## mathd_algebra_616

Let f and g be functions from ℝ to ℝ.

Suppose that f(x) = x<sup>3</sup> + 2 · x + 1 for every x ∈ ℝ. Suppose that g(x) = x − 1 for every x ∈ ℝ.

Then f(g(1)) = 1.

[Lean declaration](../MiniF2F/Valid.lean#L1512) · `MiniF2F.Valid.mathd_algebra_616`

## Declarations without a checked reading

- `MiniF2F.Valid.mathd_algebra_247`: no reading yet (ValueError: ^ with an integer exponent on ℤ is not known to be exact arithmetic, which a reading does not write yet)

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *i* | `Complex.I` |
| *inverse function* | `Equiv.invFun` |
| *irrational* | `Irrational` |
| *prime* | `Nat.Prime` |
| *real nth root* | `Real.nthRoot` |
| *underlying function* | `Equiv.toFun` |
| *π* | `Real.pi` |
