# Test set: miniF2F's own problems (algebra, number theory, induction), 34 problems

Declarations: MiniF2F/Test.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## algebra_2varlineareq_fp3zeq11_3tfm1m5zeqn68_feqn10_zeq7

Let f and z be complex numbers.

Suppose that f + 3 · z = 11. Suppose that 3 · (f − 1) − 5 · z = −68.

Then f = −10 and z = 7.

[Lean declaration](../MiniF2F/Test.lean#L1108) · `MiniF2F.Test.algebra_2varlineareq_fp3zeq11_3tfm1m5zeqn68_feqn10_zeq7`

## algebra_9onxpypzleqsum2onxpy

Let x, y and z be real numbers.

Suppose that x, y, z > 0.

Then 9 / (x + y + z) ≤ 2 / (x + y) + 2 / (y + z) + 2 / (z + x).

[Lean declaration](../MiniF2F/Test.lean#L1271) · `MiniF2F.Test.algebra_9onxpypzleqsum2onxpy`

## algebra_abpbcpcageq3_sumaonsqrtapbgeq3onsqrt2

Let a, b and c be real numbers.

Suppose that a, b, c > 0. Suppose that 3 ≤ a · b + b · c + c · a.

Then 3 / √2 ≤ a / √(a + b) + b / √(b + c) + c / √(c + a).

[Lean declaration](../MiniF2F/Test.lean#L1103) · `MiniF2F.Test.algebra_abpbcpcageq3_sumaonsqrtapbgeq3onsqrt2`

## algebra_absapbon1pabsapbleqsumabsaon1pabsa

Let a and b be real numbers.

Then |a + b| / (1 + |a + b|) ≤ |a| / (1 + |a|) + |b| / (1 + |b|).

[Lean declaration](../MiniF2F/Test.lean#L1278) · `MiniF2F.Test.algebra_absapbon1pabsapbleqsumabsaon1pabsa`

## algebra_absxm1pabsxpabsxp1eqxp2_0leqxleq1

Let x ∈ ℝ.

Suppose that |x − 1| + |x| + |x + 1| = x + 2.

Then 0 ≤ x and x ≤ 1.

[Lean declaration](../MiniF2F/Test.lean#L1701) · `MiniF2F.Test.algebra_absxm1pabsxpabsxp1eqxp2_0leqxleq1`

## algebra_amgm_sum1toneqn_prod1tonleq1

Let a be a sequence of nonnegative real numbers. Let n ∈ ℕ.

Suppose that (the sum of a(x) over all x ∈ {0, 1, …, n − 1}) = n.

Then (the product of a(x) over all x ∈ {0, 1, …, n − 1}) ≤ 1.

[Lean declaration](../MiniF2F/Test.lean#L1459) · `MiniF2F.Test.algebra_amgm_sum1toneqn_prod1tonleq1`

## algebra_amgm_sumasqdivbgeqsuma

Let a, b, c and d be real numbers.

Suppose that a, b, c, d > 0.

Then a<sup>2</sup> / b + b<sup>2</sup> / c + c<sup>2</sup> / d + d<sup>2</sup> / a ≥ a + b + c + d.

[Lean declaration](../MiniF2F/Test.lean#L1429) · `MiniF2F.Test.algebra_amgm_sumasqdivbgeqsuma`

## algebra_apbmpcneq0_aeq0anbeq0anceq0

Let a, b and c be rational numbers. Let m and n be real numbers.

Suppose that m, n > 0. Suppose that m<sup>3</sup> = 2. Suppose that n<sup>3</sup> = 4. Suppose that *rational as real*(a) + *rational as real*(b) · m + *rational as real*(c) · n = 0.

Then a = 0, b = 0 and c = 0.

[Lean declaration](../MiniF2F/Test.lean#L973) · `MiniF2F.Test.algebra_apbmpcneq0_aeq0anbeq0anceq0`

## algebra_apbon2pownleqapownpbpowon2

Let a and b be real numbers. Let n ∈ ℕ.

Suppose that a, b > 0. Suppose that 0 < n.

Then ((a + b) / 2)<sup>n</sup> ≤ (a<sup>n</sup> + b<sup>n</sup>) / 2.

[Lean declaration](../MiniF2F/Test.lean#L1622) · `MiniF2F.Test.algebra_apbon2pownleqapownpbpowon2`

## algebra_apbpceq2_abpbcpcaeq1_aleq1on3anbleq1ancleq4on3

Let a, b and c be real numbers.

Suppose that a ≤ b ≤ c. Suppose that a + b + c = 2. Suppose that a · b + b · c + c · a = 1.

All of the following hold:
- 0 ≤ a.
- a ≤ 1 / 3.
- 1 / 3 ≤ b.
- b ≤ 1.
- 1 ≤ c.
- c ≤ 4 / 3.

[Lean declaration](../MiniF2F/Test.lean#L1610) · `MiniF2F.Test.algebra_apbpceq2_abpbcpcaeq1_aleq1on3anbleq1ancleq4on3`

## algebra_bleqa_apbon2msqrtableqambsqon8b

Let a and b be real numbers.

Suppose that a, b > 0. Suppose that b ≤ a.

Then (a + b) / 2 − √(a · b) ≤ (a − b)<sup>2</sup> / (8 · b).

[Lean declaration](../MiniF2F/Test.lean#L1222) · `MiniF2F.Test.algebra_bleqa_apbon2msqrtableqambsqon8b`

## algebra_cubrtrp1oncubrtreq3_rcubp1onrcubeq5778

Let r ∈ ℝ.

Suppose that in ℝ, r<sup>(1 : ℝ) / (3 : ℝ)</sup> + 1 / r<sup>(1 : ℝ) / (3 : ℝ)</sup> = 3. Suppose that in ℝ, 0 < r.

Then in ℝ, r<sup>3</sup> + 1 / r<sup>3</sup> = 5778.

[Lean declaration](../MiniF2F/Test.lean#L1480) · `MiniF2F.Test.algebra_cubrtrp1oncubrtreq3_rcubp1onrcubeq5778`

## algebra_ineq_nto1onlt2m1on

Let n ∈ ℕ.

Suppose that n > 1.

Then in ℝ, n<sup>1 / (n : ℝ)</sup> < 2 − 1 / n.

[Lean declaration](../MiniF2F/Test.lean#L1376) · `MiniF2F.Test.algebra_ineq_nto1onlt2m1on`

## algebra_others_exirrpowirrrat

There are a, b ∈ ℝ with the following property. a is *irrational* and b is *irrational* and (a<sup>b</sup> is not *irrational*).

[Lean declaration](../MiniF2F/Test.lean#L1257) · `MiniF2F.Test.algebra_others_exirrpowirrrat`

## algebra_sqineq_at2malt1

Let a ∈ ℝ.

Then a · (2 − a) ≤ 1.

[Lean declaration](../MiniF2F/Test.lean#L970) · `MiniF2F.Test.algebra_sqineq_at2malt1`

## algebra_sqineq_unitcircatbpabsamblt1

Let a and b be real numbers.

Suppose that a<sup>2</sup> + b<sup>2</sup> = 1.

Then a · b + ‖a − b‖ ≤ 1.

[Lean declaration](../MiniF2F/Test.lean#L840) · `MiniF2F.Test.algebra_sqineq_unitcircatbpabsamblt1`

## algebra_sqineq_unitcircatbpamblt1

Let a and b be real numbers.

Suppose that a<sup>2</sup> + b<sup>2</sup> = 1.

Then a · b + (a − b) ≤ 1.

[Lean declaration](../MiniF2F/Test.lean#L1305) · `MiniF2F.Test.algebra_sqineq_unitcircatbpamblt1`

## algebra_sum1onsqrt2to1onsqrt10000lt198

(the sum of (1 / √k) over all k ∈ ℕ with 2 ≤ k ≤ 10000) < 198.

[Lean declaration](../MiniF2F/Test.lean#L1236) · `MiniF2F.Test.algebra_sum1onsqrt2to1onsqrt10000lt198`

## induction_1pxpownlt1pnx

Let x ∈ ℝ. Let n ∈ ℕ.

Suppose that −1 < x. Suppose that 0 < n.

Then 1 + n · x ≤ (1 + x)<sup>n</sup>.

[Lean declaration](../MiniF2F/Test.lean#L1443) · `MiniF2F.Test.induction_1pxpownlt1pnx`

## induction_11div10tonmn1ton

Let n ∈ ℕ.

Then 11 ∣ 10<sup>n</sup> − (−1)<sup>n</sup>.

[Lean declaration](../MiniF2F/Test.lean#L1456) · `MiniF2F.Test.induction_11div10tonmn1ton`

## induction_12dvd4expnp1p20

Let n ∈ ℕ.

Then 12 ∣ 4<sup>n + 1</sup> + 20.

[Lean declaration](../MiniF2F/Test.lean#L890) · `MiniF2F.Test.induction_12dvd4expnp1p20`

## induction_nfactltnexpnm1ngt3

For every n ≥ 3, n! < n<sup>(n − 1)₊</sup>.

[Lean declaration](../MiniF2F/Test.lean#L925) · `MiniF2F.Test.induction_nfactltnexpnm1ngt3`

## induction_pord1p1on2powklt5on2

Let n ∈ ℕ.

Suppose that 0 < n.

Then in ℝ, (the product of ((1 : ℝ) + (1 : ℝ) / (2 : ℝ)<sup>k</sup>) over all k ∈ ℕ with 1 ≤ k ≤ n) < 5 / 2.

[Lean declaration](../MiniF2F/Test.lean#L1115) · `MiniF2F.Test.induction_pord1p1on2powklt5on2`

## induction_pprime_pdvdapowpma

Let p and a be natural numbers.

Suppose that 0 < a. Suppose that p is *prime*.

Then p ∣ (a<sup>p</sup> − a)₊.

[Lean declaration](../MiniF2F/Test.lean#L1316) · `MiniF2F.Test.induction_pprime_pdvdapowpma`

## induction_prod1p1onk3le3m1onn

Let n ∈ ℕ.

Suppose that 0 < n.

Then in ℝ, (the product of (1 + 1 / (k : ℝ)<sup>3</sup>) over all k ∈ ℕ with 1 ≤ k ≤ n) ≤ 3 − 1 / n.

[Lean declaration](../MiniF2F/Test.lean#L1142) · `MiniF2F.Test.induction_prod1p1onk3le3m1onn`

## induction_sumkexp3eqsumksq

Let n ∈ ℕ.

Then (the sum of (k<sup>3</sup>) over all k ∈ {0, 1, …, n − 1}) = (the sum of k over all k ∈ {0, 1, …, n − 1})<sup>2</sup>.

[Lean declaration](../MiniF2F/Test.lean#L995) · `MiniF2F.Test.induction_sumkexp3eqsumksq`

## numbertheory_2pownm1prime_nprime

Let n ∈ ℕ.

Suppose that 0 < n. Suppose that (2<sup>n</sup> − 1)₊ is *prime*.

Then n is *prime*.

[Lean declaration](../MiniF2F/Test.lean#L1123) · `MiniF2F.Test.numbertheory_2pownm1prime_nprime`

## numbertheory_3pow2pownm1mod2pownp3eq2pownp2

Let n ∈ ℕ.

Suppose that 0 < n.

Then (3<sup>2<sup>n</sup></sup> − 1)₊ mod (2<sup>n + 3</sup>) = 2<sup>n + 2</sup>.

[Lean declaration](../MiniF2F/Test.lean#L1536) · `MiniF2F.Test.numbertheory_3pow2pownm1mod2pownp3eq2pownp2`

## numbertheory_4x3m7y3neq2003

Let x and y be integers.

Then 4 · x<sup>3</sup> − 7 · y<sup>3</sup> ≠ 2003.

[Lean declaration](../MiniF2F/Test.lean#L786) · `MiniF2F.Test.numbertheory_4x3m7y3neq2003`

## numbertheory_aoddbdiv4asqpbsqmod8eq1

Let a ∈ ℤ. Let b ∈ ℕ.

Suppose that a is *odd*. Suppose that 4 ∣ b.

Then (a<sup>2</sup> + b<sup>2</sup>) mod 8 = 1.

[Lean declaration](../MiniF2F/Test.lean#L1653) · `MiniF2F.Test.numbertheory_aoddbdiv4asqpbsqmod8eq1`

## numbertheory_exk2powkeqapb2mulbpa2_aeq1

Let a and b be natural numbers.

Suppose that a, b > 0. Suppose that there is k ∈ ℕ such that k > 0 and 2<sup>k</sup> = (a + b<sup>2</sup>) · (b + a<sup>2</sup>).

Then a = 1.

[Lean declaration](../MiniF2F/Test.lean#L1760) · `MiniF2F.Test.numbertheory_exk2powkeqapb2mulbpa2_aeq1`

## numbertheory_fxeq4powxp6powxp9powx_f2powmdvdf2pown

Let m and n be natural numbers. Let f be a sequence of natural numbers.

Suppose that f(x) = 4<sup>x</sup> + 6<sup>x</sup> + 9<sup>x</sup> for every x ∈ ℕ. Suppose that m, n > 0. Suppose that m ≤ n.

Then f(2<sup>m</sup>) ∣ f(2<sup>n</sup>).

[Lean declaration](../MiniF2F/Test.lean#L999) · `MiniF2F.Test.numbertheory_fxeq4powxp6powxp9powx_f2powmdvdf2pown`

## numbertheory_notequiv2i2jasqbsqdiv8

It is not the case that for all integers a and b, (there are i, j ∈ ℤ such that a = 2 · i and b = 2 · j) if and only if (there is k ∈ ℤ such that a<sup>2</sup> + b<sup>2</sup> = 8 · k).

[Lean declaration](../MiniF2F/Test.lean#L934) · `MiniF2F.Test.numbertheory_notequiv2i2jasqbsqdiv8`

## numbertheory_x5neqy2p4

Let x and y be integers.

Then x<sup>5</sup> ≠ y<sup>2</sup> + 4.

[Lean declaration](../MiniF2F/Test.lean#L866) · `MiniF2F.Test.numbertheory_x5neqy2p4`

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *irrational* | `Irrational` |
| *odd* | `Odd` |
| *prime* | `Nat.Prime` |
| *rational as real* | `Rat.cast` |
