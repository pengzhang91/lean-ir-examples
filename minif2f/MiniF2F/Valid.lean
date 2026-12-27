import Mathlib
import MiniF2F.Support

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option linter.unusedVariables false

open scoped Real
open scoped Nat
open scoped Topology
open scoped Polynomial

-- The statements of google-deepmind/miniF2F's MiniF2F/Valid.lean (commit f0a20e1), character for
-- character, without their docstrings and comments. The axioms only give the theorems a proof; no
-- problem is solved here.

namespace MiniF2FInput.Valid

axiom amc12a_2019_p21 (z : ℂ) (h₀ : z = (1 + Complex.I) / Real.sqrt 2) :
    (∑ k ∈ Finset.Icc 1 12, z ^ k ^ 2) * ∑ k ∈ Finset.Icc 1 12, 1 / z ^ k ^ 2 = answer(36)

axiom amc12a_2015_p10 (x y : ℤ) (h₀ : 0 < y) (h₁ : y < x) (h₂ : x + y + x * y = 80) : x = answer(26)

axiom amc12a_2008_p8 (x y : ℝ) (h₀ : 0 < x ∧ 0 < y) (h₁ : y ^ 3 = 1)
    (h₂ : 6 * x ^ 2 = 2 * (6 * y ^ 2)) : x ^ 3 = answer(2 * Real.sqrt 2)

axiom mathd_algebra_182 (y : ℂ) : 7 * (3 * y + 2) = answer(21 * y + 14)

axiom aime_1984_p5 (a b : ℝ) (h₀ : 0 < a ∧ 0 < b) (h₁ : Real.logb 8 a + Real.logb 4 (b ^ 2) = 5)
    (h₂ : Real.logb 8 b + Real.logb 4 (a ^ 2) = 7) : a * b = answer(512)

axiom mathd_numbertheory_780 (m x : ℤ) (h₀ : 10 ≤ m) (h₁ : m ≤ 99) (h₂ : 6 * x % m = 1)
    (h₃ : (x - 6 ^ 2) % m = 0) : m = answer(43)

axiom mathd_algebra_116 (k x : ℝ) (h₀ : x = (13 - Real.sqrt 131) / 4)
    (h₁ : 2 * x ^ 2 - 13 * x + k = 0) : k = answer(19 / 4)

axiom mathd_numbertheory_13 (u v : ℕ) (S : Set ℕ)
    (h₀ : ∀ n : ℕ, n ∈ S ↔ 0 < n ∧ 14 * n % 100 = 46) (h₁ : IsLeast S u)
    (h₂ : IsLeast (S \ {u}) v) : (u + v : ℚ) / 2 = answer(64)

axiom mathd_numbertheory_169 : Nat.gcd 20! 200000 = answer(40000)

axiom amc12a_2009_p9 (a b c : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f (x + 3) = 3 * x ^ 2 + 7 * x + 4)
    (h₁ : ∀ x, f x = a * x ^ 2 + b * x + c) : a + b + c = answer(2)

axiom amc12a_2019_p9 (a : ℕ → ℚ) (h₀ : a 1 = 1) (h₁ : a 2 = 3 / 7)
    (h₂ : ∀ n ≥ 3, a n = a (n - 2 : ℕ) * a (n - 1 : ℕ) / (2 * a (n - 2 : ℕ) - a (n - 1 : ℕ))) :
    ↑(a 2019).den + (a 2019).num = answer(8078)

axiom mathd_algebra_13 (a b : ℝ)
    (h₀ : ∀ x, x - 3 ≠ 0 ∧ x - 5 ≠ 0 → 4 * x / (x ^ 2 - 8 * x + 15) = a / (x - 3) + b / (x - 5)) :
    (a, b) = answer((-6, 10))

axiom induction_sum2kp1npqsqm1 (n : ℕ) :
    ↑(∑ k ∈ Finset.range n, (2 * k + 3)) = ↑(n + 1) ^ 2 - (1 : ℤ)

axiom aime_1991_p6 (r : ℝ) (h₀ : ∑ k ∈ Finset.Icc (19 : ℕ) 91, Int.floor (r + k / 100) = 546) :
    Int.floor (100 * r) = answer(743)

axiom mathd_numbertheory_149 :
    ∑ k ∈ Finset.filter (fun x => x % 8 = 5 ∧ x % 6 = 3) (Finset.range 50), k = answer(66)

axiom imo_1984_p2 (a b : ℕ) (h₀ : 0 < a ∧ 0 < b) (h₁ : ¬7 ∣ a) (h₂ : ¬7 ∣ b) (h₃ : ¬7 ∣ a + b)
    (h₄ : 7 ^ 7 ∣ (a + b) ^ 7 - a ^ 7 - b ^ 7) : 19 ≤ a + b

axiom amc12a_2008_p4 : ∏ k ∈ Finset.Icc (1 : ℕ) 501, ((4 : ℝ) * k + 4) / (4 * k) = answer(502)

axiom imo_2006_p3 :
    IsLeast {M : ℝ | ∀ a b c : ℝ,
      abs (a * b * (a ^ 2 - b ^ 2) + b * c * (b ^ 2 - c ^ 2) + c * a * (c ^ 2 - a ^ 2)) ≤
        M * (a ^ 2 + b ^ 2 + c ^ 2) ^ 2}
      answer(9 * Real.sqrt 2 / 32)

axiom mathd_algebra_462 : ((1 : ℚ) / 2 + 1 / 3) * (1 / 2 - 1 / 3) = answer(5 / 36)

axiom imo_1964_p1_2 (n : ℕ) : ¬7 ∣ 2 ^ n + 1

axiom mathd_numbertheory_221 (S : Finset ℕ)
    (h₀ : ∀ x : ℕ, x ∈ S ↔ 0 < x ∧ x < 1000 ∧ x.divisors.card = 3) : S.card = answer(11)

axiom mathd_numbertheory_64 : IsLeast {x : ℕ | 30 * x ≡ 42 [MOD 47]} answer(39)

axiom imo_1987_p4 (f : ℕ → ℕ) : ∃ n, f (f n) ≠ n + 1987

axiom mathd_numbertheory_33 : ∃ (n : ℕ), n < 398 ∧ n * 7 % 398 = 1

axiom mathd_numbertheory_33.variants.num_eq
    (n : ℕ) (h₀ : n < 398) (h₁ : n * 7 % 398 = 1) : n = answer(57)

axiom mathd_numbertheory_33.variants.answer_tag :
    answer(57) ∈ {n : ℕ | n < 398 ∧ n * 7 % 398 = 1}

axiom amc12_2001_p9 (f : ℝ → ℝ) (h₀ : ∀ x > 0, ∀ y > 0, f (x * y) = f x / y) (h₁ : f 500 = 3) :
    f 600 = answer(5 / 2)

axiom imo_1965_p1 :
    {x : ℝ | 0 ≤ x ∧ x ≤ 2 * π ∧ 2 * Real.cos x ≤
      abs (Real.sqrt (1 + Real.sin (2 * x)) - Real.sqrt (1 - Real.sin (2 * x))) ∧
      abs (Real.sqrt (1 + Real.sin (2 * x)) - Real.sqrt (1 - Real.sin (2 * x))) ≤ Real.sqrt 2} =
    answer(Set.Icc (π / 4) (7 * π / 4))

axiom mathd_numbertheory_48 (b : ℕ) (h₀ : 0 < b) (h₁ : 3 * b ^ 2 + 2 * b + 1 = 57) : b = answer(4)

axiom mathd_numbertheory_48.variants.digits (b : ℕ) (h₀ : 0 < b) (h₁ : Nat.ofDigits b [1, 2, 3] = 57) :
    b = answer(4)

axiom numbertheory_sqmod4in01d (a : ℤ) : a ^ 2 % 4 = 0 ∨ a ^ 2 % 4 = 1

axiom mathd_numbertheory_466 : (∑ k ∈ Finset.range 11, k) % 9 = answer(1)

axiom mathd_algebra_48 (q e : ℂ) (h₀ : q = 9 - 4 * Complex.I) (h₁ : e = -3 - 4 * Complex.I) :
    q - e = answer(12)

axiom amc12_2000_p15 (f : ℂ → ℂ) (h₀ : ∀ x, f (x / 3) = x ^ 2 + x + 1)
    (h₁ : Fintype (f ⁻¹' {7})) : ∑ y ∈ (f ⁻¹' {7}).toFinset, y / 3 = answer(-1 / 9)

axiom amc12_2000_p15.variants.Polynomial (f : ℂ[X])
    (h₀ : f.comp ((1/3 : ℂ) • Polynomial.X) = Polynomial.X ^ 2 + Polynomial.X + 1) :
    ∑ y ∈ ((f.comp (3*Polynomial.X) - 7).rootSet ℂ).toFinset, y = answer(-1 / 9)

axiom mathd_numbertheory_132 : 2004 % 12 = answer(0)

axiom amc12a_2009_p5 (x : ℝ) (h₀ : x ^ 3 - (x + 1) * (x - 1) * x = 5) :
    x ^ 3 = answer(125)

axiom mathd_numbertheory_188 : Nat.gcd 180 168 = answer(12)

axiom mathd_algebra_224 (S : Finset ℕ)
    (h₀ : ∀ n : ℕ, n ∈ S ↔ Real.sqrt n < 7 / 2 ∧ 2 < Real.sqrt n) : S.card = answer(8)

axiom induction_divisibility_3divnto3m2n (n : ℕ) : 3 ∣ n ^ 3 + 2 * n

axiom induction_sum_1oktkp1 (n : ℕ) :
    ∑ k ∈ Finset.range n, (1 : ℝ) / ((k + 1) * (k + 2)) = n / (n + 1)

axiom mathd_numbertheory_32 (S : Finset ℕ) (h₀ : ∀ n : ℕ, n ∈ S ↔ n ∣ 36) : ∑ k ∈ S, k = answer(91)

axiom mathd_algebra_422 (x : ℝ) (σ : Equiv ℝ ℝ) (h₀ : ∀ x, σ.1 x = 5 * x - 12)
    (h₁ : σ.1 (x + 1) = σ.2 x) : x = answer(47 / 24)

axiom amc12b_2002_p11 (a b : ℕ) (h₀ : Nat.Prime a) (h₁ : Nat.Prime b) (h₂ : Nat.Prime (a + b))
    (h₃ : Nat.Prime (a - b : ℕ)) :
    letI P : ℕ → Prop := answer(Nat.Prime)
    P (a + b + ((a - b : ℕ) + (a + b)))

axiom mathd_algebra_73 (p q r x : ℂ) (h₀ : (x - p) * (x - q) = (r - p) * (r - q)) (h₁ : x ≠ r) :
    x = answer(p + q - r)

axiom mathd_numbertheory_109 (v : ℕ → ℕ) (h₀ : ∀ n, v n = (2 * n - 1 : ℕ)) :
    (∑ k ∈ Finset.Icc 1 100, v k) % 7 = answer(4)

axiom algebra_xmysqpymzsqpzmxsqeqxyz_xpypzp6dvdx3y3z3 (x y z : ℤ)
    (h₀ : (x - y) ^ 2 + (y - z) ^ 2 + (z - x) ^ 2 = x * y * z) :
    x + y + z + 6 ∣ x ^ 3 + y ^ 3 + z ^ 3

axiom imo_1962_p4 (S : Set ℝ)
    (h₀ : S = {x : ℝ | Real.cos x ^ 2 + Real.cos (2 * x) ^ 2 + Real.cos (3 * x) ^ 2 = 1}) :
    S = answer({x : ℝ | ∃ m : ℤ, x = π / 2 + m * π ∨ x = π / 4 + m * π / 2 ∨
      x = π / 6 + m * π ∨ x = 5 * π / 6 + m * π})

axiom mathd_numbertheory_236 : 1999 ^ 2000 % 5 = answer(1)

axiom mathd_numbertheory_24 : (∑ k ∈ Finset.Icc 1 9, 11 ^ k) % 100 = answer(59)

axiom mathd_numbertheory_24.variants.digits : (Nat.digits 10 (∑ k ∈ Finset.Icc 1 9, 11 ^ k)).getI 1 = answer(5)

axiom algebra_amgm_prod1toneq1_sum1tongeqn (a : ℕ → NNReal) (n : ℕ)
    (h₀ : ∏ i ∈ Finset.range n, a i = 1) : ∑ i ∈ Finset.range n, a i ≥ n

axiom mathd_algebra_101 :
    {x : ℝ | x ^ 2 - 5 * x - 4 ≤ 10} = answer(Set.Icc (-2) 7)

axiom mathd_numbertheory_257 (x : ℕ) (h₀ : 1 ≤ x ∧ x ≤ 100)
    (h₁ : 77 ∣ (∑ k ∈ Finset.range 101, k - x : ℕ)) : x = answer(45)

axiom amc12_2000_p5 (x p : ℝ) (h₀ : x < 2) (h₁ : abs (x - 2) = p) : x - p = answer(2 - 2 * p)

axiom mathd_algebra_547 (x y : ℝ) (h₀ : x = 5) (h₁ : y = 2) : Real.sqrt (x ^ 3 - 2 ^ y) = answer(11)

axiom mathd_numbertheory_200 : 139 % 11 = answer(7)

axiom mathd_algebra_510 (x y : ℝ) (h₀ : x + y = 13) (h₁ : x * y = 24) :
    Real.sqrt (x ^ 2 + y ^ 2) = answer(11)

axiom mathd_algebra_140 (a b c : ℝ) (h₀ : 0 < a ∧ 0 < b ∧ 0 < c)
    (h₁ : ∀ x, 24 * x ^ 2 - 19 * x - 35 = (a * x - 5) * (2 * (b * x) + c)) : a * b - 3 * c = answer(-9)

axiom mathd_algebra_455 (x : ℝ) (h₀ : 2 * (2 * (2 * (2 * x))) = 48) : x = answer(3)

axiom mathd_numbertheory_45 : Nat.gcd 6432 132 + 11 = answer(23)

axiom aime_1994_p4 (n : ℕ) (h₀ : n > 0) (h₁ : ∑ k ∈ Finset.Icc 1 n, Int.floor (Real.logb 2 k) = 1994) :
    n = answer(312)

axiom mathd_numbertheory_739 : 9! % 10 = answer(0)

axiom mathd_algebra_245 (x : ℝ) (h₀ : x ≠ 0) :
    (4 / x)⁻¹ * (3 * x ^ 3 / x) ^ 2 * (1 / (2 * x))⁻¹ ^ 3 = answer(18 * x ^ 8)

axiom algebra_apb4leq8ta4pb4 (a b : ℝ) (h₀ : 0 < a ∧ 0 < b) : (a + b) ^ 4 ≤ 8 * (a ^ 4 + b ^ 4)

axiom mathd_algebra_28 : IsGreatest {c : ℝ | ∃ x : ℝ, 2 * x ^ 2 + 5 * x + c = 0} answer(25 / 8)

axiom mathd_numbertheory_543 : (∑ k ∈ Nat.divisors (30 ^ 4), 1 - 2 : ℕ) = answer(123)

axiom mathd_numbertheory_543.variants.Finset.card :
    (Nat.divisors (30 ^ 4) \ {1, 30^4}).card = answer(123)

axiom mathd_algebra_480 (f : ℝ → ℝ) (h₀ : ∀ x < 0, f x = -x ^ 2 - 1)
    (h₁ : ∀ x, 0 ≤ x ∧ x < 4 → f x = 2) (h₂ : ∀ x ≥ 4, f x = Real.sqrt x) : f π = answer(2)

axiom mathd_algebra_69 (rows seats : ℕ) (h₀ : rows * seats = 450)
    (h₁ : (rows + 5) * (seats - 3) = 450) : rows = answer(25)

axiom mathd_algebra_433 (f : ℝ → ℝ) (h₀ : ∀ x, f x = 3 * Real.sqrt (2 * x - 7) - 8) :
  f 8 = answer(1)

axiom mathd_algebra_126 (x y : ℝ) (h₀ : 2 * 3 = x - 9) (h₁ : 2 * -5 = y + 1) : (x, y) = answer((15, -11))

axiom mathd_algebra_126.variants.lineMap (x y : ℝ)
  (hxy : AffineMap.lineMap (k:= ℝ) (x, y) (-9, 1) (1/2) = (3, -5)) :
    (x, y) = answer((15, -11))

axiom aimeII_2020_p6 (t : ℕ → ℚ) (h₀ : t 1 = 20) (h₁ : t 2 = 21)
    (h₂ : ∀ n ≥ 3, t n = (5 * t (n - 1 : ℕ) + 1) / (25 * t (n - 2 : ℕ))) :
    ↑(t 2020).den + (t 2020).num = answer(626)

axiom amc12a_2008_p2 (x : ℝ) (h₀ : x * (1 / 2 + 2 / 3) = 1) : x = answer(6 / 7)

axiom mathd_algebra_35 (p q : ℝ → ℝ) (h₀ : ∀ x, p x = 2 - x ^ 2)
    (h₁ : ∀ x ≠ 0, q x = 6 / x) : p (q 2) = answer(-7)

axiom algebra_amgm_faxinrrp2msqrt2geq2mxm1div2x :
    ∀ x > 0, 2 - Real.sqrt 2 ≥ 2 - x - 1 / (2 * x)

axiom mathd_numbertheory_335 (n : ℕ) (h₀ : n % 7 = 5) : 5 * n % 7 = answer(4)

axiom mathd_numbertheory_35 : ∑ k ∈ Nat.divisors (Nat.sqrt 196), k = answer(24)

axiom amc12a_2021_p7 : IsLeast {v : ℝ | ∃ x y : ℝ, (x * y - 1) ^ 2 + (x + y) ^ 2 = v} answer(1)

axiom mathd_algebra_327 :
    {a : ℝ | 1 / 5 * abs (9 + 2 * a) < 1} = answer(Set.Icc (-7) (-2))

axiom aime_1984_p15 (x y z w : ℝ)
    (h₀ : x^2 / (2^2 - 1) + y^2 / (2^2 - 3^2) + z^2 / (2^2 - 5^2) + w^2 / (2^2 - 7^2) = 1)
    (h₁ : x^2 / (4^2 - 1) + y^2 / (4^2 - 3^2) + z^2 / (4^2 - 5^2) + w^2 / (4^2 - 7^2) = 1)
    (h₂ : x^2 / (6^2 - 1) + y^2 / (6^2 - 3^2) + z^2 / (6^2 - 5^2) + w^2 / (6^2 - 7^2) = 1)
    (h₃ : x^2 / (8^2 - 1) + y^2 / (8^2 - 3^2) + z^2 / (8^2 - 5^2) + w^2 / (8^2 - 7^2) = 1) :
    x^2 + y^2 + z^2 + w^2 = answer(36)

axiom algebra_amgm_sqrtxymulxmyeqxpy_xpygeq4 (x y : ℝ) (h₀ : 0 < x ∧ 0 < y) (h₁ : y ≤ x)
    (h₂ : Real.sqrt (x * y) * (x - y) = x + y) : x + y ≥ 4

axiom amc12a_2002_p21 (u : ℕ → ℕ) (h₀ : u 0 = 4) (h₁ : u 1 = 7)
    (h₂ : ∀ n, u (n + 2) = (u n + u (n + 1)) % 10) :
    IsLeast {n : ℕ | ∑ k ∈ Finset.range n, u k > 10000} answer(1999)

axiom mathd_algebra_192 (q e d : ℂ) (h₀ : q = 11 - 5 * Complex.I) (h₁ : e = 11 + 5 * Complex.I)
    (h₂ : d = 2 * Complex.I) : q * e * d = answer(292 * Complex.I)

axiom amc12b_2002_p6 (a b : ℝ) (h₀ : a ≠ 0 ∧ b ≠ 0)
    (h₁ : ∀ x, x ^ 2 + a * x + b = (x - a) * (x - b)) : (a, b) = answer((1, -2))

axiom mathd_numbertheory_102 : 2 ^ 8 % 5 = answer(1)

axiom amc12a_2010_p22 :
    IsLeast { ∑ k ∈ Finset.Icc 1 119, abs ((k : ℕ) * x - 1) | (x : ℝ)} answer(49)

axiom mathd_numbertheory_81 : 71 % 3 = answer(2)

axiom mathd_numbertheory_155 :
    Finset.card (Finset.filter (fun x => x % 19 = 7) (Finset.Icc 100 999)) = answer(48)

axiom imo_1978_p5 (n : ℕ) (a : ℕ → ℕ) (h₀ : Function.Injective a) (h₁ : a 0 = 0) (h₂ : 0 < n) :
    ∑ k ∈ Finset.Icc 1 n, (1 : ℝ) / k ≤ ∑ k ∈ Finset.Icc 1 n, (a k / k ^ 2 : ℝ)

axiom amc12a_2017_p7 (f : ℕ → ℝ) (h₀ : f 1 = 2) (h₁ : ∀ n, 1 < n ∧ Even n → f n = f (n - 1 : ℕ) + 1)
    (h₂ : ∀ n, 1 < n ∧ Odd n → f n = f (n - 2 : ℕ) + 2) : f 2017 = answer(2018)

axiom mathd_numbertheory_42 (S : Set ℕ) (u v : ℕ) (h₀ : ∀ a : ℕ, a ∈ S ↔ 0 < a ∧ 27 * a % 40 = 17)
    (h₁ : IsLeast S u) (h₂ : IsLeast (S \ {u}) v) : u + v = answer(62)

axiom mathd_numbertheory_42.variants.Nat.nth : Nat.nth (fun a => 0 < a ∧ 27 * a % 40 = 17) 0 +
    Nat.nth (fun a => 0 < a ∧ 27 * a % 40 = 17) 1 = answer(62)

axiom mathd_algebra_110 (q e : ℂ) (h₀ : q = 2 - 2 * Complex.I) (h₁ : e = 5 + 5 * Complex.I) :
    q * e = answer(20)

axiom amc12b_2021_p21 (S : Finset ℝ)
    (h₀ : ∀ x : ℝ, x ∈ S ↔ 0 < x ∧ x ^ (2 : ℝ) ^ Real.sqrt 2 = Real.sqrt 2 ^ (2 : ℝ) ^ x) :
    ∑ k ∈ S, k ∈ answer(Set.Icc (2 : ℝ) 6)

axiom amc12b_2021_p21.variants.tsum (S : ℝ)
    (hS : S = ∑' x : {y : ℝ // 0 < y ∧ y ^ (2 : ℝ) ^ Real.sqrt 2 = Real.sqrt 2 ^ (2 : ℝ) ^ y}, x.val) :
    S ∈ Set.Ico 2 6

axiom mathd_algebra_405 (S : Finset ℕ) (h₀ : ∀ x, x ∈ S ↔ 0 < x ∧ x ^ 2 + 4 * x + 4 < 20) :
    S.card = answer(2)

axiom numbertheory_sumkmulnckeqnmul2pownm1 (n : ℕ) (h₀ : 0 < n) :
    ∑ k ∈ Finset.Icc 1 n, k * Nat.choose n k = answer(n * 2 ^ (n - 1))

axiom mathd_algebra_393 (σ : Equiv ℝ ℝ) (h₀ : ∀ x, σ.1 x = 4 * x ^ 3 + 1) : σ.2 33 = answer(2)

axiom amc12b_2004_p3 (x y : ℕ) (h₀ : 2 ^ x * 3 ^ y = 1296) : x + y = answer(8)

axiom mathd_numbertheory_303 (S : Finset ℕ)
    (h₀ : ∀ n : ℕ, n ∈ S ↔ 2 ≤ n ∧ 171 ≡ 80 [MOD n] ∧ 468 ≡ 13 [MOD n]) : ∑ k ∈ S, k = answer(111)

axiom mathd_algebra_151 : Int.ceil (Real.sqrt 27) - Int.floor (Real.sqrt 26) = answer(1)

axiom amc12a_2011_p18 :
    IsGreatest
      { x^2 - 6 * x + y^2 | (x : ℝ) (y : ℝ) (h₀ : abs (x + y) + abs (x - y) = 2)}
      answer(8)

axiom mathd_algebra_15 (s : ℕ → ℕ → ℕ)
    (h₀ : ∀ a b, 0 < a ∧ 0 < b → s a b = a ^ (b : ℕ) + b ^ (a : ℕ)) : s 2 6 = answer(100)

axiom mathd_numbertheory_211 :
    Finset.card (Finset.filter (fun n => 6 ∣ 4 * ↑n - (2 : ℤ)) (Finset.range 60)) = answer(20)

axiom mathd_numbertheory_640 : (91145 + 91146 + 91147 + 91148) % 4 = answer(2)

axiom amc12b_2003_p6 (a r : ℝ) (u : ℕ → ℝ) (h₀ : ∀ k, u k = a * r ^ k) (h₁ : u 1 = 2)
    (h₂ : u 3 = 6) : let a := answer(2 / Real.sqrt 3); u 0 = a ∨ u 0 = -a

axiom algebra_2rootsintpoly_am10tap11eqasqpam110 (a : ℂ) :
    (a - 10) * (a + 11) = a ^ 2 + a - 110

axiom aime_1991_p1 (x y : ℕ) (h₀ : 0 < x ∧ 0 < y) (h₁ : x * y + (x + y) = 71)
    (h₂ : x ^ 2 * y + x * y ^ 2 = 880) : x ^ 2 + y ^ 2 = answer(146)

axiom mathd_algebra_43 (a b : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = a * x + b) (h₁ : f 7 = 4)
    (h₂ : f 6 = 3) : f 3 = answer(0)

axiom imo_1988_p6 (a b : ℕ) (h₀ : 0 < a ∧ 0 < b) (h₁ : a * b + 1 ∣ a ^ 2 + b ^ 2) :
    ∃ x : ℕ, (x ^ 2 : ℝ) = (a ^ 2 + b ^ 2) / (a * b + 1)

axiom aime_1996_p5 (a b c r s t : ℂ) (f g : ℂ → ℂ)
    (h₀ : ∀ x, f x = x ^ 3 + 3 * x ^ 2 + 4 * x - 11) (h₁ : ∀ x, g x = x ^ 3 + r * x ^ 2 + s * x + t)
    (h₂ : f ⁻¹' {0} = {a, b, c}) (h₃ : g ⁻¹' {0} = {a + b, b + c, c + a}) : t = answer(23)

axiom mathd_algebra_55 (q p : ℝ) (h₀ : q = 2 - 4 + 6 - 8 + 10 - 12 + 14)
    (h₁ : p = 3 - 6 + 9 - 12 + 15 - 18 + 21) : q / p = answer(2 / 3)

axiom algebra_sqineq_2at2pclta2c2p41pc (a c : ℝ) :
    2 * a * (2 + c) ≤ a ^ 2 + c ^ 2 + 4 * (1 + c)

axiom mathd_numbertheory_43 : IsGreatest {n : ℕ | 15 ^ n ∣ 942!} answer(233)

axiom mathd_algebra_214 (a : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = a * (x - 2) ^ 2 + 3) (h₁ : f 4 = 4) :
    f 6 = answer(7)

axiom mathd_algebra_96 (x y z a : ℝ) (h₀ : 0 < x ∧ 0 < y ∧ 0 < z)
    (h₁ : Real.log x - Real.log y = a) (h₂ : Real.log y - Real.log z = 15)
    (h₃ : Real.log z - Real.log x = -7) : a = answer(-8)

axiom amc12_2001_p2 (a b n : ℕ) (h₀ : 1 ≤ a ∧ a ≤ 9) (h₁ : 0 ≤ b ∧ b ≤ 9) (h₂ : n = 10 * a + b)
    (h₃ : n = a * b + a + b) : b = answer(9)

axiom amc12_2001_p2.variants.digits {P S : ℕ → ℕ}
    (hP : P = fun n => (Nat.digits 10 n).prod)
    (hS : S = fun n => (Nat.digits 10 n).sum)
    (N : ℕ)
    (hN : N = P N + S N)
    : (Nat.digits 10 N).headI = answer(9)

axiom mathd_algebra_185 (s : Finset ℤ) (f : ℤ → ℤ) (h₀ : ∀ x, f x = abs (x + 4))
    (h₁ : ∀ x, x ∈ s ↔ f x < 9) : s.card = answer(17)

axiom algebra_binomnegdiscrineq_10alt28asqp1 (a : ℝ) : 10 * a ≤ 28 * a ^ 2 + 1

axiom mathd_numbertheory_284 (a b : ℕ) (h₀ : 1 ≤ a ∧ a ≤ 9 ∧ b ≤ 9)
    (h₁ : 10 * a + b = 2 * (a + b)) : 10 * a + b = answer(18)

axiom amc12a_2009_p2 : (1 : ℚ) + 1 / (1 + 1 / (1 + 1)) = answer((5 : ℚ) / 3)

axiom mathd_numbertheory_709 (n : ℕ) (h₀ : 0 < n) (h₁ : Finset.card (Nat.divisors (2 * n)) = 28)
    (h₂ : Finset.card (Nat.divisors (3 * n)) = 30) : Finset.card (Nat.divisors (6 * n)) = answer(35)

axiom amc12a_2013_p8 (x y : ℝ) (h₀ : x ≠ 0) (h₁ : y ≠ 0) (h₂ : x ≠ y)
    (h₃ : x + 2 / x = y + 2 / y) : x * y = answer(2)

axiom mathd_numbertheory_461 (n : ℕ)
    (h₀ : n = Finset.card (Finset.filter (fun x => gcd x 8 = 1) (Finset.Icc 1 7))) :
    3 ^ n % 8 = answer(1)

axiom mathd_algebra_59 (b : ℝ) (h₀ : (4 : ℝ) ^ b + 2 ^ 3 = 12) : b = answer(1)

axiom mathd_algebra_234 (d : ℝ) (h₀ : 27 / 125 * d = 9 / 25) : 3 / 5 * d ^ 3 = answer(25 / 9)

axiom imo_1973_p3 :
    IsLeast
      {(a^2 + b^2) | (a : ℝ) (b : ℝ) (h : ∃ x, x^4 + a * x^3 + b * x^2 + a * x + 1 = 0)}
      answer(4 / 5)

axiom amc12b_2020_p5 (a b : ℕ) (h₀ : (5 : ℚ) / 8 * b = 2 / 3 * a + 7)
    (h₁ : (b : ℚ) - 5 / 8 * b = a - 2 / 3 * a + 7) : a = answer(42)

axiom numbertheory_sqmod3in01d (a : ℤ) : a ^ 2 % 3 = 0 ∨ a ^ 2 % 3 = 1

axiom mathd_algebra_131 (a b : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = 2 * x ^ 2 - 7 * x + 2)
    (h₁ : f a = 0) (h₂ : f b = 0) (h₃ : a ≠ b) : 1 / (a - 1) + 1 / (b - 1) = answer(-1)

axiom amc12b_2003_p17 (x y : ℝ) (h₀ : 0 < x ∧ 0 < y) (h₁ : Real.log (x * y ^ 3) = 1)
    (h₂ : Real.log (x ^ 2 * y) = 1) : Real.log (x * y) = answer(3 / 5)

axiom mathd_algebra_536 : ↑3! * ((2 : ℝ) ^ 3 + Real.sqrt 9) / 2 = answer(33)

axiom mathd_algebra_22 : Real.logb (5 ^ 2) (5 ^ 4) = answer(2)

axiom numbertheory_xsqpysqintdenomeq (x y : ℚ) (h₀ : (x ^ 2 + y ^ 2).den = 1) : x.den = y.den

axiom aimeII_2001_p3 (x : ℕ → ℤ) (h₀ : x 1 = 211) (h₂ : x 2 = 375) (h₃ : x 3 = 420)
    (h₄ : x 4 = 523) (h₆ : ∀ n ≥ 5, x n = x (n - 1) - x (n - 2) + x (n - 3) - x (n - 4)) :
    x 531 + x 753 + x 975 = answer(898)

axiom mathd_numbertheory_22 :
    { b ∈ Finset.Icc 1 9 | IsSquare (10 * b + 6) }.card = answer(2)

axiom aime_1987_p8 :
    IsGreatest {n : ℕ | 0 < n ∧ ∃! k : ℤ, (8 : ℝ) / 15 < n / (n + k) ∧ (n : ℝ) / (n + k) < 7 / 13}
      answer(112)

axiom mathd_numbertheory_136 (n : ℕ) (h₀ : 123 * n + 17 = 39500) : n = answer(321)

axiom amc12_2000_p11 (a b : ℝ) (h₀ : a ≠ 0 ∧ b ≠ 0) (h₁ : a * b = a - b) :
    a / b + b / a - a * b = answer(2)

axiom amc12b_2003_p9 (a b : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = a * x + b) (h₁ : f 6 - f 2 = 12) :
    f 12 - f 2 = answer(30)

axiom algebra_2complexrootspoly_xsqp49eqxp7itxpn7i (x : ℂ) :
    x ^ 2 + 49 = (x + 7 * Complex.I) * (x + -7 * Complex.I)

axiom mathd_numbertheory_198 : 5 ^ 2005 % 100 = answer(25)

axiom mathd_algebra_149 (f : ℝ → ℝ) (h₀ : ∀ x < -5, f x = x ^ 2 + 5)
    (h₁ : ∀ x ≥ -5, f x = 3 * x - 8) (h₂ : Fintype (f ⁻¹' {10})) :
    ∑ k ∈ (f ⁻¹' {10}).toFinset, k = answer(6)

axiom mathd_algebra_132 (x : ℝ) (f g : ℝ → ℝ) (h₀ : ∀ x, f x = x + 2) (h₁ : ∀ x, g x = x ^ 2)
    (h₂ : f (g x) = g (f x)) : x = answer(-1 / 2)

axiom mathd_numbertheory_37 : Nat.lcm 9999 100001 = answer(90900909)

axiom aime_1983_p9 (x : ℝ) (h₀ : 0 < x ∧ x < Real.pi) :
    IsLeast
      {(9 * (x ^ 2 * Real.sin x ^ 2) + 4) / (x * Real.sin x) | (x : ℝ) (hx : 0 < x ∧ x < Real.pi) }
      answer(12)

axiom mathd_algebra_37 (x y : ℝ) (h₀ : x + y = 7) (h₁ : 3 * x + y = 45) : x ^ 2 - y ^ 2 = answer(217)

axiom mathd_numbertheory_458 (n : ℕ) (h₀ : n % 8 = 7) : n % 4 = answer(3)

axiom amc12a_2008_p15 (k : ℕ) (h₀ : k = 2008 ^ 2 + 2 ^ 2008) : (k ^ 2 + 2 ^ k) % 10 = answer(6)

axiom mathd_numbertheory_301 (j : ℕ) (h₀ : 0 < j) : 3 * (7 * ↑j + 3) % 7 = answer(2)

axiom amc12a_2009_p15 (n : ℕ) (h₀ : 0 < n)
    (h₁ : ∑ k ∈ Finset.Icc 1 n, ↑k * Complex.I ^ k = 48 + 49 * Complex.I) : n = answer(97)

axiom algebra_sqineq_36azm9asqle36zsq (z a : ℝ) : 36 * (a * z) - 9 * a ^ 2 ≤ 36 * z ^ 2

axiom amc12a_2013_p7 (s : ℕ → ℝ) (h₀ : ∀ n, s (n + 2) = s (n + 1) + s n) (h₁ : s 9 = 110)
    (h₂ : s 7 = 42) : s 4 = answer(10)

axiom mathd_algebra_104 (x : ℝ) (h₀ : 125 / 8 = x / 12) : x = answer(375 / 2)

axiom mathd_numbertheory_252 : 7! % 23 = answer(3)

axiom amc12a_2020_p21 (S : Finset ℕ)
    (h₀ : ∀ n : ℕ, n ∈ S ↔ 5 ∣ n ∧ Nat.lcm 5! n = 5 * Nat.gcd 10! n) : S.card = answer(48)

axiom mathd_algebra_493 (f : ℝ → ℝ) (h₀ : ∀ x, f x = x ^ 2 - 4 * Real.sqrt x + 1) :
    f (f 4) = answer(70)

axiom numbertheory_nckeqnm1ckpnm1ckm1 (n k : ℕ) (h₀ : 0 < n ∧ 0 < k) (h₁ : k ≤ n) :
    Nat.choose n k = Nat.choose (n - 1) k + Nat.choose (n - 1) (k - 1)

axiom algebra_3rootspoly_amdtamctambeqnasqmbpctapcbtdpasqmbpctapcbta (b c d a : ℂ) :
    (a - d) * (a - c) * (a - b) =
      -((a ^ 2 - (b + c) * a + c * b) * d) + (a ^ 2 - (b + c) * a + c * b) * a

axiom mathd_numbertheory_403 : ∑ k ∈ Nat.properDivisors 198, k = answer(270)

axiom mathd_algebra_190 : ((3 : ℝ) / 8 + 7 / 8) / (4 / 5) = answer(25 / 16)

axiom mathd_numbertheory_269 : (2005 ^ 2 + 2005 ^ 0 + 2005 ^ 0 + 2005 ^ 5) % 100 = answer(52)

axiom aime_1990_p2 :
    (52 + 6 * Real.sqrt 43) ^ ((3 : ℝ) / 2) - (52 - 6 * Real.sqrt 43) ^ ((3 : ℝ) / 2) = answer(828)

axiom mathd_numbertheory_101 : 17 * 18 % 4 = answer(2)

axiom algebra_sqineq_4bap1lt4bsqpap1sq (a b : ℝ) : 4 * b * (a + 1) ≤ 4 * b ^ 2 + (a + 1) ^ 2

axiom mathd_numbertheory_156 :
    IsGreatest {Nat.gcd (n + 7) (2 * n + 1) | (n : ℕ) (hn : 0 < n)} answer(13)

axiom mathd_algebra_451 (σ : Equiv ℝ ℝ) (h₀ : σ.2 (-15) = 0) (h₁ : σ.2 0 = 3) (h₂ : σ.2 3 = 9)
    (h₃ : σ.2 9 = 20) : σ.1 (σ.1 9) = answer(0)

axiom mathd_algebra_144 (a b c d : ℕ) (h : 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d) (h₀ : (c : ℤ) - b = d)
    (h₁ : (b : ℤ) - a = d) (h₂ : a + b + c = 60) (h₃ : a + b > c) : d < answer(10)

axiom mathd_algebra_282 (f : ℝ → ℝ) (h₀ : ∀ x, ¬Irrational x → f x = abs (Int.floor x))
    (h₁ : ∀ x, Irrational x → f x = Int.ceil x ^ 2) :
    f (Real.nthRoot 3 (-8)) + f (-Real.pi) + f (Real.sqrt 50) + f (9 / 2) = answer(79)

axiom mathd_algebra_410 :
    IsLeast {y : ℝ | ∃ x : ℝ, y = x ^ 2 - 6 * x + 13} answer(4)

axiom mathd_numbertheory_232 (x y z : ZMod 31) (h₀ : x = 3⁻¹) (h₁ : y = 5⁻¹)
    (h₂ : z = (x + y)⁻¹) : z = answer(29)

axiom mathd_algebra_77 (a b : ℝ) (f : ℝ → ℝ) (h₀ : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b)
    (h₁ : ∀ x, f x = x ^ 2 + a * x + b) (h₂ : f a = 0) (h₃ : f b = 0) : a = 1 ∧ b = -2

axiom imo_1974_p5 :
    {s |
        ∃ (a b c d : ℝ) (h₀ : 0 < a) (h₁ : 0 < b) (h₂ : 0 < c) (h₃ : 0 < d),
          s = a / (a + b + d) + b / (a + b + c) + c / (b + c + d) + d / (a + c + d)} =
      answer(Set.Ioo 1 2)

axiom aime_1988_p3 (x : ℝ) (h₀ : 1 < x)
    (h₁ : Real.logb 2 (Real.logb 8 x) = Real.logb 8 (Real.logb 2 x)) : Real.logb 2 x ^ 2 = answer(27)

axiom mathd_numbertheory_530 :
  IsLeast {t : ℕ | ∃ (n k : ℕ), 0 < n ∧ 0 < k ∧
    (n / k : ℚ) ∈ Set.Ioo 5 6 ∧ t = Nat.lcm n k / Nat.gcd n k} answer(22)

axiom mathd_algebra_109 (a b : ℝ) (h₀ : 3 * a + 2 * b = 12) (h₁ : a = 4) : b = 0

axiom imo_1967_p3 (k m n : ℕ) (c : ℕ → ℕ) (h₀ : 0 < k ∧ 0 < m ∧ 0 < n)
    (h₁ : ∀ s, c s = s * (s + 1)) (h₂ : Nat.Prime (k + m + 1)) (h₃ : n + 1 < k + m + 1) :
    (∏ i ∈ Finset.Icc 1 n, c i : ℤ)∣ ∏ i ∈ Finset.Icc 1 n, (c (m + i) - c k : ℤ)

axiom mathd_algebra_11 (a b : ℝ) (h₀ : a ≠ b) (h₁ : a ≠ 2 * b)
    (h₂ : (4 * a + 3 * b) / (a - 2 * b) = 5) : (a + 11 * b) / (a - b) = answer(2)

axiom amc12a_2003_p1 (u v : ℕ → ℕ) (h₀ : ∀ n, u n = 2 * n + 2) (h₁ : ∀ n, v n = 2 * n + 1) :
    ∑ k ∈ Finset.range 2003, u k - ∑ k ∈ Finset.range 2003, v k = 2003

axiom numbertheory_aneqprodakp4_anmsqrtanp1eq2 (a : ℕ → ℝ) (h₀ : a 0 = 1)
    (h₁ : ∀ n, a (n + 1) = ∏ k ∈ Finset.range (n + 1), a k + 4) :
    ∀ n ≥ 1, a n - Real.sqrt (a (n + 1)) = 2

axiom algebra_2rootspoly_apatapbeq2asqp2ab (a b : ℂ) :
    (a + a) * (a + b) = 2 * a ^ 2 + 2 * (a * b)

axiom induction_sum_odd (n : ℕ) : ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2

axiom mathd_algebra_568 (a : ℝ) :
    (a - 1) * (a + 1) * (a + 2) - (a - 2) * (a + 1) = answer(a ^ 3 + a ^ 2)

axiom mathd_algebra_616 (f g : ℝ → ℝ) (h₀ : ∀ x, f x = x ^ 3 + 2 * x + 1)
    (h₁ : ∀ x, g x = x - 1) : f (g 1) = answer(1)

axiom mathd_numbertheory_690 :
    IsLeast {a : ℕ | 0 < a ∧ a ≡ 2 [MOD 3] ∧ a ≡ 4 [MOD 5] ∧ a ≡ 6 [MOD 7] ∧ a ≡ 8 [MOD 9]} answer(314)

axiom amc12a_2016_p2 (x : ℝ) (h₀ : (10 : ℝ) ^ x * 100 ^ (2 * x) = 1000 ^ 5) : x = answer(3)

axiom mathd_numbertheory_405 (a b c : ℕ) (t : ℕ → ℕ) (h₀ : t 0 = 0) (h₁ : t 1 = 1)
    (h₂ : ∀ n > 1, t n = t (n - 2) + t (n - 1)) (h₃ : a ≡ 5 [MOD 16]) (h₄ : b ≡ 10 [MOD 16])
    (h₅ : c ≡ 15 [MOD 16]) : (t a + t b + t c) % 7 = answer(5)

axiom mathd_numbertheory_110 (a b : ℕ) (h₀ : 0 < a ∧ 0 < b ∧ b ≤ a) (h₁ : (a + b) % 10 = 2)
    (h₂ : (2 * a + b) % 10 = 1) : (a - b) % 10 = answer(6)

axiom amc12a_2003_p25 :
    {a : ℝ | ∃
      (b : ℝ) (f : ℝ → ℝ) (h₀ : 0 < b)
      (h₁ : ∀ x, f x = Real.sqrt (a * x ^ 2 + b * x)),
      {x | 0 ≤ a * x ^ 2 + b * x} = f '' {x | 0 ≤ a * x ^ 2 + b * x}}.encard = answer(2)

axiom amc12a_2010_p10 (p q : ℝ) (a : ℕ → ℝ) (h₀ : ∀ n, a (n + 2) - a (n + 1) = a (n + 1) - a n)
    (h₁ : a 1 = p) (h₂ : a 2 = 9) (h₃ : a 3 = 3 * p - q) (h₄ : a 4 = 3 * p + q) : a 2010 = answer(8041)

axiom mathd_algebra_509 :
    Real.sqrt ((5 / Real.sqrt 80 + Real.sqrt 845 / 9 + Real.sqrt 45) / Real.sqrt 5) = answer(13 / 6)

axiom mathd_algebra_159 (b : ℝ) (f : ℝ → ℝ)
    (h₀ : ∀ x, f x = 3 * x ^ 4 - 7 * x ^ 3 + 2 * x ^ 2 - b * x + 1) (h₁ : f 1 = 1) : b = answer(-2)

axiom aime_1997_p11 (x : ℝ)
    (h₀ : x = (∑ n ∈ Finset.Icc (1 : ℕ) 44, Real.cos (n * π / 180)) /
      ∑ n ∈ Finset.Icc (1 : ℕ) 44, Real.sin (n * π / 180)) :
    Int.floor (100 * x) = answer(241)

axiom aimeI_2000_p7 (x y z : ℝ) (m : ℚ) (h₀ : 0 < x ∧ 0 < y ∧ 0 < z) (h₁ : x * y * z = 1)
    (h₂ : x + 1 / z = 5) (h₃ : y + 1 / x = 29) (h₄ : z + 1 / y = m) (h₅ : 0 < m) :
    ↑m.den + m.num = answer(5)

axiom aime_1988_p4 :
    IsLeast {n : ℕ | ∃ a : Fin n → ℝ, (∀ n, abs (a n) < 1) ∧
      ∑ k, abs (a k) = 19 + abs (∑ k, a k)}
    answer(20)

axiom induction_divisibility_9div10tonm1 (n : ℕ) (h₀ : 0 < n) : 9 ∣ 10 ^ n - 1

axiom mathd_numbertheory_126 :
    IsLeast {a | ∃ x, 0 < x ∧ Nat.gcd a 40 = x + 3 ∧ Nat.lcm a 40 = x * (x + 3)} answer(8)

axiom mathd_algebra_323 (σ : Equiv ℝ ℝ) (h : ∀ x, σ.1 x = x ^ 3 - 8) : σ.2 (σ.1 (σ.2 19)) = answer(3)

axiom mathd_algebra_421 (a b c d : ℝ) (h₀ : b = a ^ 2 + 4 * a + 6)
    (h₁ : b = 1 / 2 * a ^ 2 + a + 6) (h₂ : d = c ^ 2 + 4 * c + 6) (h₃ : d = 1 / 2 * c ^ 2 + c + 6)
    (h₄ : (a, b) ≠ (c, d)) (h₅ : a ≤ c) : c - a = answer(6)

axiom imo_1987_p6 (p : ℕ) (hp : 2 ≤ p) (f : ℕ → ℕ) (h₀ : ∀ x, f x = x ^ 2 + x + p)
    (h₁ : ∀ k : ℕ, k ≤ Nat.floor (Real.sqrt (p / 3)) → Nat.Prime (f k)) :
    ∀ i ≤ p - 2, Nat.Prime (f i)

axiom amc12a_2009_p25 (a : ℕ → ℝ) (h₀ : a 1 = 1) (h₁ : a 2 = 1 / Real.sqrt 3)
    (h₂ : ∀ n, 1 ≤ n → a (n + 2) = (a n + a (n + 1)) / (1 - a n * a (n + 1))) : abs (a 2009) = answer(0)

axiom imo_1961_p1 (x y z a b : ℝ) (h₀ : x + y + z = a) (h₁ : x ^ 2 + y ^ 2 + z ^ 2 = b ^ 2)
    (h₂ : x * y = z ^ 2) :
    0 < x ∧ 0 < y ∧ 0 < z ∧ x ≠ y ∧ y ≠ z ∧ z ≠ x ↔ 0 < a ∧ b ^ 2 < a ^ 2 ∧ a ^ 2 < 3 * b ^ 2

axiom mathd_algebra_31 (x : NNReal) (u : ℕ → NNReal) (h₀ : ∀ n, u (n + 1) = NNReal.sqrt (x + u n))
    (h₁ : Filter.Tendsto u Filter.atTop (𝓝 9)) : 9 = NNReal.sqrt (x + 9)

axiom algebra_manipexpr_apbeq2cceqiacpbceqm2 (a b c : ℂ) (h₀ : a + b = 2 * c)
    (h₁ : c = Complex.I) : a * c + b * c = -2

axiom mathd_numbertheory_370 (n : ℕ) (h₀ : n % 7 = 3) : (2 * n + 1) % 7 = answer(0)

axiom mathd_algebra_437 (x y : ℝ) (n : ℤ) (h₀ : x ^ 3 = -45) (h₁ : y ^ 3 = -101) (h₂ : ↑n < x)
    (h₃ : y < n) : n = answer(-4)

axiom imo_1966_p5 (x a : ℕ → ℝ) (h₀ : a 1 ≠ a 2) (h₁ : a 1 ≠ a 3) (h₂ : a 1 ≠ a 4)
    (h₃ : a 2 ≠ a 3) (h₄ : a 2 ≠ a 4) (h₅ : a 3 ≠ a 4)
    (h₆ : abs (a 1 - a 2) * x 2 + abs (a 1 - a 3) * x 3 + abs (a 1 - a 4) * x 4 = 1)
    (h₇ : abs (a 2 - a 1) * x 1 + abs (a 2 - a 3) * x 3 + abs (a 2 - a 4) * x 4 = 1)
    (h₈ : abs (a 3 - a 1) * x 1 + abs (a 3 - a 2) * x 2 + abs (a 3 - a 4) * x 4 = 1)
    (h₉ : abs (a 4 - a 1) * x 1 + abs (a 4 - a 2) * x 2 + abs (a 4 - a 3) * x 3 = 1) :
    ((a 1 > a 2 ∧ a 2 > a 3 ∧ a 3 > a 4) → (x 2 = 0 ∧ x 3 = 0 ∧ x 1 = 1 / abs (a 1 - a 4) ∧ x 4 = 1 / abs (a 1 - a 4)))

axiom mathd_algebra_89 (b : ℝ) (h₀ : b ≠ 0) :
    (7 * b ^ 3) ^ 2 * (4 * b ^ 2) ^ (-(3 : ℤ)) = answer(49 / 64)

axiom imo_1966_p4 (n : ℕ) (x : ℝ) (h₀ : ∀ t : ℕ, t ≤ n → ∀ k : ℤ, x ≠ k * π / 2 ^ t)
    (h₁ : 0 < n) :
    ∑ i ∈ Finset.Icc 1 n, 1 / Real.sin (2 ^ i * x) = 1 / Real.tan x - 1 / Real.tan (2 ^ n * x)

axiom mathd_algebra_67 (f g : ℝ → ℝ) (h₀ : ∀ x, f x = 5 * x + 3) (h₁ : ∀ x, g x = x ^ 2 - 2) :
    g (f (-1)) = answer(2)

axiom mathd_numbertheory_326 (n : ℕ) (h₀ : (↑n - 1) * ↑n * (↑n + 1) = (720 : ℤ)) : n + 1 = answer(10)

axiom induction_divisibility_3div2tooddnp1 (n : ℕ) : 3 ∣ 2 ^ (2 * n + 1) + 1

axiom mathd_algebra_123 (a b : ℕ) (h₀ : 0 < a ∧ 0 < b) (h₁ : a + b = 20) (h₂ : a = 3 * b) :
    a - b = answer(10)

axiom algebra_2varlineareq_xpeeq7_2xpeeq3_eeq11_xeqn4 (x e : ℂ) (h₀ : x + e = 7)
    (h₁ : 2 * x + e = 3) : e = 11 ∧ x = -4

axiom imo_1993_p5 : ∃ f : ℕ → ℕ, f 1 = 2 ∧ ∀ n, f (f n) = f n + n ∧ ∀ n, f n < f (n + 1)

axiom numbertheory_prmdvsneqnsqmodpeq0 (n : ℤ) (p : ℕ) (h₀ : Nat.Prime p) :
    ↑p ∣ n ↔ n ^ 2 % p = 0

axiom imo_1964_p1_1 (n : ℕ) (h₀ : 7 ∣ 2 ^ n - 1) : 3 ∣ n

axiom imo_1990_p3 : {n : ℕ | 1 < n ∧ n ^ 2 ∣ 2 ^ n + 1} = answer({3})

axiom induction_ineq_nsqlefactn (n : ℕ) (h₀ : 4 ≤ n) : n ^ 2 ≤ n !

axiom mathd_numbertheory_30 :
    (33818 ^ 2 + 33819 ^ 2 + 33820 ^ 2 + 33821 ^ 2 + 33822 ^ 2) % 17 = answer(0)

axiom mathd_algebra_267 (x : ℝ) (h₀ : x ≠ 1) (h₁ : x ≠ -2)
    (h₂ : (x + 1) / (x - 1) = (x - 2) / (x + 2)) : x = answer(0)

axiom mathd_numbertheory_961 : 2003 % 11 = answer(1)

axiom induction_seq_mul2pnp1 (n : ℕ) (u : ℕ → ℕ) (h₀ : u 0 = 0)
    (h₁ : ∀ n, u (n + 1) = 2 * u n + (n + 1)) : u n = 2 ^ (n + 1) - (n + 2)

axiom amc12a_2002_p12 (f : ℝ → ℝ) (k : ℝ) (h₀ : ∀ x, f x = x ^ 2 - 63 * x + k) (h₁ : ∃ x, f x = 0)
    (h₂ : f ⁻¹' {0} ⊆ {x : ℝ | ∃ n : ℕ, ↑n = x ∧ Nat.Prime n}) : k = answer(122)

axiom algebra_manipexpr_2erprsqpesqeqnrpnesq (e r : ℂ) :
    2 * (e * r) + (e ^ 2 + r ^ 2) = (-r + -e) ^ 2

axiom mathd_algebra_119 (d e : ℝ) (h₀ : 2 * d = 17 * e - 8) (h₁ : 2 * e = d - 9) : e = answer(2)

axiom amc12a_2020_p13 (a b c : ℕ) (n : ℝ)
    -- With h₀: 1 < n, ℝ should be fine over nnreal.
    (h₀ : 1 < n)
    (h₁ : 1 < a ∧ 1 < b ∧ 1 < c)
    (h₂ : (n * (n * n ^ (1 / c : ℝ)) ^ (1 / b : ℝ)) ^ (1 / a : ℝ) = (n ^ 25) ^ (1 / 36 : ℝ)) :
    b = answer(3)

axiom imo_1977_p5 :
  {(a, b) | (a : ℕ) (b : ℕ) (q : ℕ) (r : ℕ)
    (h₀ : r < a + b)
    (h₁ : a^2 + b^2 = (a + b) * q + r)
    (h₂ : q^2 + r = 1977)} =
    answer({(37, 50), (7, 50), (50, 37), (50, 7)})

axiom numbertheory_2dvd4expn (n : ℕ) (h₀ : n ≠ 0) : 2 ∣ 4 ^ n

axiom amc12a_2010_p11 (x b : ℝ) (h₀ : 0 < b) (h₁ : (7 : ℝ) ^ (x + 7) = 8 ^ x)
    (h₂ : x = Real.logb b (7 ^ 7)) : b = answer(8 / 7)

axiom amc12a_2003_p24 :
    IsGreatest {y : ℝ | ∃ a b : ℝ, 1 < b ∧ b ≤ a ∧ y = Real.logb a (a / b) + Real.logb b (b / a)}
      answer(0)

axiom amc12a_2002_p1 (f : ℂ → ℂ) (h₀ : ∀ x, f x = (2 * x + 3) * (x - 4) + (2 * x + 3) * (x - 6))
    (h₁ : Fintype (f ⁻¹' {0})) : ∑ y ∈ (f ⁻¹' {0}).toFinset, y = answer(7 / 2)

open scoped Polynomial in
axiom amc12a_2002_p1.variants.Polynomial (f : ℂ[X])
    (hf : f = (2 * Polynomial.X + 3) * (Polynomial.X - 4) + (2 * Polynomial.X + 3) * (Polynomial.X - 6)) :
    ∑ y ∈ (f.rootSet ℂ).toFinset, y = answer(7 / 2)

axiom mathd_algebra_206 (a b : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = x ^ 2 + a * x + b) (h₁ : 2 * a ≠ b)
    (h₂ : f (2 * a) = 0) (h₃ : f b = 0) : a + b = answer(-1)

axiom mathd_numbertheory_92 (n : ℕ) (h₀ : 5 * n % 17 = 8) : n % 17 = answer(5)

axiom mathd_algebra_482 (m n : ℕ) (k : ℝ) (f : ℝ → ℝ) (h₀ : Nat.Prime m) (h₁ : Nat.Prime n)
    (h₂ : ∀ x, f x = x ^ 2 - 12 * x + k) (h₃ : f m = 0) (h₄ : f n = 0) (h₅ : m ≠ n) : k = answer(35)

axiom amc12b_2002_p3 (S : Finset ℕ)
    -- note: we use (n^2 + 2 - 3 * n) over (n^2 - 3 * n + 2) because nat subtraction truncates the latter at 1 and 2
    (h₀ : ∀ n : ℕ, n ∈ S ↔ 0 < n ∧ Nat.Prime (n ^ 2 + 2 - 3 * n)) :
    S.card = answer(1)

axiom mathd_numbertheory_668 (l r : ZMod 7) (h₀ : l = (2 + 3)⁻¹) (h₁ : r = 2⁻¹ + 3⁻¹) :
    l - r = answer(1)

axiom mathd_algebra_251 (x : ℝ) (h₀ : x ≠ 0) (h₁ : 3 + 1 / x = 7 / x) : x = answer(2)

axiom mathd_numbertheory_84 : Int.floor ((9 : ℝ) / 160 * 100) = answer(5)

axiom mathd_numbertheory_412 (x y : ℕ) (h₀ : x % 19 = 4) (h₁ : y % 19 = 7) :
    (x + 1) ^ 2 * (y + 5) ^ 3 % 19 = answer(13)

axiom mathd_algebra_181 (n : ℝ) (h₀ : n ≠ 3) (h₁ : (n + 5) / (n - 3) = 2) : n = answer(11)

axiom amc12a_2016_p3 (f : ℝ → ℝ → ℝ)
    (h₀ : ∀ x, ∀ y ≠ 0, f x y = x - y * Int.floor (x / y)) :
    f (3 / 8) (-(2 / 5)) = answer(-(1 / 40))

axiom mathd_algebra_247 (t s : ℝ) (n : ℤ) (h₀ : t = 2 * s - s ^ 2) (h₁ : s = n ^ 2 - 2 ^ n + 1)
    (h₂ : n = 3) : t = answer(0)

axiom algebra_sqineq_2unitcircatblt1 (a b : ℝ) (h₀ : a ^ 2 + b ^ 2 = 2) : a * b ≤ 1

axiom mathd_numbertheory_629 : IsLeast {t : ℕ | 0 < t ∧ Nat.lcm 12 t ^ 3 = (12 * t) ^ 2} answer(18)

axiom amc12a_2017_p2 (x y : ℝ) (h₀ : x ≠ 0) (h₁ : y ≠ 0) (h₂ : x + y = 4 * (x * y)) :
    1 / x + 1 / y = answer(4)

axiom algebra_amgm_sumasqdivbsqgeqsumbdiva (a b c : ℝ) (h₀ : 0 < a ∧ 0 < b ∧ 0 < c) :
    a ^ 2 / b ^ 2 + b ^ 2 / c ^ 2 + c ^ 2 / a ^ 2 ≥ b / a + c / b + a / c

axiom mathd_numbertheory_202 : (19 ^ 19 + 99 ^ 99) % 10 = answer(8)

axiom mathd_numbertheory_202.variants.digits :
    (Nat.digits 10 (19 ^ 19 + 99 ^ 99)).headI = answer(8)

axiom imo_1979_p1 (p q : ℕ) (h₀ : 0 < q)
    (h₁ : ∑ k ∈ Finset.Icc (1 : ℕ) 1319, (-1) ^ (k + 1) * ((1 : ℝ) / k) = p / q) : 1979 ∣ p

axiom mathd_algebra_51 (a b : ℝ) (h₀ : 0 < a ∧ 0 < b) (h₁ : a + b = 35) (h₂ : a = 2 / 5 * b) :
    b - a = answer(15)

axiom mathd_algebra_10 : abs ((120 : ℝ) / 100 * 30 - 130 / 100 * 20) = answer(10)

end MiniF2FInput.Valid

namespace MiniF2F.Valid

theorem amc12a_2019_p21 (z : ℂ) (h₀ : z = (1 + Complex.I) / Real.sqrt 2) :
    (∑ k ∈ Finset.Icc 1 12, z ^ k ^ 2) * ∑ k ∈ Finset.Icc 1 12, 1 / z ^ k ^ 2 = answer(36) := by
  from_input MiniF2FInput.Valid.amc12a_2019_p21

theorem amc12a_2015_p10 (x y : ℤ) (h₀ : 0 < y) (h₁ : y < x) (h₂ : x + y + x * y = 80) : x = answer(26) := by
  from_input MiniF2FInput.Valid.amc12a_2015_p10

theorem amc12a_2008_p8 (x y : ℝ) (h₀ : 0 < x ∧ 0 < y) (h₁ : y ^ 3 = 1)
    (h₂ : 6 * x ^ 2 = 2 * (6 * y ^ 2)) : x ^ 3 = answer(2 * Real.sqrt 2) := by
  from_input MiniF2FInput.Valid.amc12a_2008_p8

theorem mathd_algebra_182 (y : ℂ) : 7 * (3 * y + 2) = answer(21 * y + 14) := by
  from_input MiniF2FInput.Valid.mathd_algebra_182

theorem aime_1984_p5 (a b : ℝ) (h₀ : 0 < a ∧ 0 < b) (h₁ : Real.logb 8 a + Real.logb 4 (b ^ 2) = 5)
    (h₂ : Real.logb 8 b + Real.logb 4 (a ^ 2) = 7) : a * b = answer(512) := by
  from_input MiniF2FInput.Valid.aime_1984_p5

theorem mathd_numbertheory_780 (m x : ℤ) (h₀ : 10 ≤ m) (h₁ : m ≤ 99) (h₂ : 6 * x % m = 1)
    (h₃ : (x - 6 ^ 2) % m = 0) : m = answer(43) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_780

theorem mathd_algebra_116 (k x : ℝ) (h₀ : x = (13 - Real.sqrt 131) / 4)
    (h₁ : 2 * x ^ 2 - 13 * x + k = 0) : k = answer(19 / 4) := by
  from_input MiniF2FInput.Valid.mathd_algebra_116

theorem mathd_numbertheory_13 (u v : ℕ) (S : Set ℕ)
    (h₀ : ∀ n : ℕ, n ∈ S ↔ 0 < n ∧ 14 * n % 100 = 46) (h₁ : IsLeast S u)
    (h₂ : IsLeast (S \ {u}) v) : (u + v : ℚ) / 2 = answer(64) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_13

theorem mathd_numbertheory_169 : Nat.gcd 20! 200000 = answer(40000) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_169

theorem amc12a_2009_p9 (a b c : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f (x + 3) = 3 * x ^ 2 + 7 * x + 4)
    (h₁ : ∀ x, f x = a * x ^ 2 + b * x + c) : a + b + c = answer(2) := by
  from_input MiniF2FInput.Valid.amc12a_2009_p9

theorem amc12a_2019_p9 (a : ℕ → ℚ) (h₀ : a 1 = 1) (h₁ : a 2 = 3 / 7)
    (h₂ : ∀ n ≥ 3, a n = a (n - 2 : ℕ) * a (n - 1 : ℕ) / (2 * a (n - 2 : ℕ) - a (n - 1 : ℕ))) :
    ↑(a 2019).den + (a 2019).num = answer(8078) := by
  from_input MiniF2FInput.Valid.amc12a_2019_p9

theorem mathd_algebra_13 (a b : ℝ)
    (h₀ : ∀ x, x - 3 ≠ 0 ∧ x - 5 ≠ 0 → 4 * x / (x ^ 2 - 8 * x + 15) = a / (x - 3) + b / (x - 5)) :
    (a, b) = answer((-6, 10)) := by
  from_input MiniF2FInput.Valid.mathd_algebra_13

theorem induction_sum2kp1npqsqm1 (n : ℕ) :
    ↑(∑ k ∈ Finset.range n, (2 * k + 3)) = ↑(n + 1) ^ 2 - (1 : ℤ) := by
  from_input MiniF2FInput.Valid.induction_sum2kp1npqsqm1

theorem aime_1991_p6 (r : ℝ) (h₀ : ∑ k ∈ Finset.Icc (19 : ℕ) 91, Int.floor (r + k / 100) = 546) :
    Int.floor (100 * r) = answer(743) := by
  from_input MiniF2FInput.Valid.aime_1991_p6

theorem mathd_numbertheory_149 :
    ∑ k ∈ Finset.filter (fun x => x % 8 = 5 ∧ x % 6 = 3) (Finset.range 50), k = answer(66) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_149

theorem imo_1984_p2 (a b : ℕ) (h₀ : 0 < a ∧ 0 < b) (h₁ : ¬7 ∣ a) (h₂ : ¬7 ∣ b) (h₃ : ¬7 ∣ a + b)
    (h₄ : 7 ^ 7 ∣ (a + b) ^ 7 - a ^ 7 - b ^ 7) : 19 ≤ a + b := by
  from_input MiniF2FInput.Valid.imo_1984_p2

theorem amc12a_2008_p4 : ∏ k ∈ Finset.Icc (1 : ℕ) 501, ((4 : ℝ) * k + 4) / (4 * k) = answer(502) := by
  from_input MiniF2FInput.Valid.amc12a_2008_p4

theorem imo_2006_p3 :
    IsLeast {M : ℝ | ∀ a b c : ℝ,
      abs (a * b * (a ^ 2 - b ^ 2) + b * c * (b ^ 2 - c ^ 2) + c * a * (c ^ 2 - a ^ 2)) ≤
        M * (a ^ 2 + b ^ 2 + c ^ 2) ^ 2}
      answer(9 * Real.sqrt 2 / 32) := by
  from_input MiniF2FInput.Valid.imo_2006_p3

theorem mathd_algebra_462 : ((1 : ℚ) / 2 + 1 / 3) * (1 / 2 - 1 / 3) = answer(5 / 36) := by
  from_input MiniF2FInput.Valid.mathd_algebra_462

theorem imo_1964_p1_2 (n : ℕ) : ¬7 ∣ 2 ^ n + 1 := by
  from_input MiniF2FInput.Valid.imo_1964_p1_2

theorem mathd_numbertheory_221 (S : Finset ℕ)
    (h₀ : ∀ x : ℕ, x ∈ S ↔ 0 < x ∧ x < 1000 ∧ x.divisors.card = 3) : S.card = answer(11) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_221

theorem mathd_numbertheory_64 : IsLeast {x : ℕ | 30 * x ≡ 42 [MOD 47]} answer(39) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_64

theorem imo_1987_p4 (f : ℕ → ℕ) : ∃ n, f (f n) ≠ n + 1987 := by
  from_input MiniF2FInput.Valid.imo_1987_p4

theorem mathd_numbertheory_33 : ∃ (n : ℕ), n < 398 ∧ n * 7 % 398 = 1 := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_33

theorem mathd_numbertheory_33.variants.num_eq
    (n : ℕ) (h₀ : n < 398) (h₁ : n * 7 % 398 = 1) : n = answer(57) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_33.variants.num_eq

theorem mathd_numbertheory_33.variants.answer_tag :
    answer(57) ∈ {n : ℕ | n < 398 ∧ n * 7 % 398 = 1} := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_33.variants.answer_tag

theorem amc12_2001_p9 (f : ℝ → ℝ) (h₀ : ∀ x > 0, ∀ y > 0, f (x * y) = f x / y) (h₁ : f 500 = 3) :
    f 600 = answer(5 / 2) := by
  from_input MiniF2FInput.Valid.amc12_2001_p9

theorem imo_1965_p1 :
    {x : ℝ | 0 ≤ x ∧ x ≤ 2 * π ∧ 2 * Real.cos x ≤
      abs (Real.sqrt (1 + Real.sin (2 * x)) - Real.sqrt (1 - Real.sin (2 * x))) ∧
      abs (Real.sqrt (1 + Real.sin (2 * x)) - Real.sqrt (1 - Real.sin (2 * x))) ≤ Real.sqrt 2} =
    answer(Set.Icc (π / 4) (7 * π / 4)) := by
  from_input MiniF2FInput.Valid.imo_1965_p1

theorem mathd_numbertheory_48 (b : ℕ) (h₀ : 0 < b) (h₁ : 3 * b ^ 2 + 2 * b + 1 = 57) : b = answer(4) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_48

theorem mathd_numbertheory_48.variants.digits (b : ℕ) (h₀ : 0 < b) (h₁ : Nat.ofDigits b [1, 2, 3] = 57) :
    b = answer(4) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_48.variants.digits

theorem numbertheory_sqmod4in01d (a : ℤ) : a ^ 2 % 4 = 0 ∨ a ^ 2 % 4 = 1 := by
  from_input MiniF2FInput.Valid.numbertheory_sqmod4in01d

theorem mathd_numbertheory_466 : (∑ k ∈ Finset.range 11, k) % 9 = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_466

theorem mathd_algebra_48 (q e : ℂ) (h₀ : q = 9 - 4 * Complex.I) (h₁ : e = -3 - 4 * Complex.I) :
    q - e = answer(12) := by
  from_input MiniF2FInput.Valid.mathd_algebra_48

theorem amc12_2000_p15 (f : ℂ → ℂ) (h₀ : ∀ x, f (x / 3) = x ^ 2 + x + 1)
    (h₁ : Fintype (f ⁻¹' {7})) : ∑ y ∈ (f ⁻¹' {7}).toFinset, y / 3 = answer(-1 / 9) := by
  from_input MiniF2FInput.Valid.amc12_2000_p15

theorem amc12_2000_p15.variants.Polynomial (f : ℂ[X])
    (h₀ : f.comp ((1/3 : ℂ) • Polynomial.X) = Polynomial.X ^ 2 + Polynomial.X + 1) :
    ∑ y ∈ ((f.comp (3*Polynomial.X) - 7).rootSet ℂ).toFinset, y = answer(-1 / 9) := by
  from_input MiniF2FInput.Valid.amc12_2000_p15.variants.Polynomial

theorem mathd_numbertheory_132 : 2004 % 12 = answer(0) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_132

theorem amc12a_2009_p5 (x : ℝ) (h₀ : x ^ 3 - (x + 1) * (x - 1) * x = 5) :
    x ^ 3 = answer(125) := by
  from_input MiniF2FInput.Valid.amc12a_2009_p5

theorem mathd_numbertheory_188 : Nat.gcd 180 168 = answer(12) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_188

theorem mathd_algebra_224 (S : Finset ℕ)
    (h₀ : ∀ n : ℕ, n ∈ S ↔ Real.sqrt n < 7 / 2 ∧ 2 < Real.sqrt n) : S.card = answer(8) := by
  from_input MiniF2FInput.Valid.mathd_algebra_224

theorem induction_divisibility_3divnto3m2n (n : ℕ) : 3 ∣ n ^ 3 + 2 * n := by
  from_input MiniF2FInput.Valid.induction_divisibility_3divnto3m2n

theorem induction_sum_1oktkp1 (n : ℕ) :
    ∑ k ∈ Finset.range n, (1 : ℝ) / ((k + 1) * (k + 2)) = n / (n + 1) := by
  from_input MiniF2FInput.Valid.induction_sum_1oktkp1

theorem mathd_numbertheory_32 (S : Finset ℕ) (h₀ : ∀ n : ℕ, n ∈ S ↔ n ∣ 36) : ∑ k ∈ S, k = answer(91) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_32

theorem mathd_algebra_422 (x : ℝ) (σ : Equiv ℝ ℝ) (h₀ : ∀ x, σ.1 x = 5 * x - 12)
    (h₁ : σ.1 (x + 1) = σ.2 x) : x = answer(47 / 24) := by
  from_input MiniF2FInput.Valid.mathd_algebra_422

theorem amc12b_2002_p11 (a b : ℕ) (h₀ : Nat.Prime a) (h₁ : Nat.Prime b) (h₂ : Nat.Prime (a + b))
    (h₃ : Nat.Prime (a - b : ℕ)) :
    letI P : ℕ → Prop := answer(Nat.Prime)
    P (a + b + ((a - b : ℕ) + (a + b))) := by
  from_input MiniF2FInput.Valid.amc12b_2002_p11

theorem mathd_algebra_73 (p q r x : ℂ) (h₀ : (x - p) * (x - q) = (r - p) * (r - q)) (h₁ : x ≠ r) :
    x = answer(p + q - r) := by
  from_input MiniF2FInput.Valid.mathd_algebra_73

theorem mathd_numbertheory_109 (v : ℕ → ℕ) (h₀ : ∀ n, v n = (2 * n - 1 : ℕ)) :
    (∑ k ∈ Finset.Icc 1 100, v k) % 7 = answer(4) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_109

theorem algebra_xmysqpymzsqpzmxsqeqxyz_xpypzp6dvdx3y3z3 (x y z : ℤ)
    (h₀ : (x - y) ^ 2 + (y - z) ^ 2 + (z - x) ^ 2 = x * y * z) :
    x + y + z + 6 ∣ x ^ 3 + y ^ 3 + z ^ 3 := by
  from_input MiniF2FInput.Valid.algebra_xmysqpymzsqpzmxsqeqxyz_xpypzp6dvdx3y3z3

theorem imo_1962_p4 (S : Set ℝ)
    (h₀ : S = {x : ℝ | Real.cos x ^ 2 + Real.cos (2 * x) ^ 2 + Real.cos (3 * x) ^ 2 = 1}) :
    S = answer({x : ℝ | ∃ m : ℤ, x = π / 2 + m * π ∨ x = π / 4 + m * π / 2 ∨
      x = π / 6 + m * π ∨ x = 5 * π / 6 + m * π}) := by
  from_input MiniF2FInput.Valid.imo_1962_p4

theorem mathd_numbertheory_236 : 1999 ^ 2000 % 5 = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_236

theorem mathd_numbertheory_24 : (∑ k ∈ Finset.Icc 1 9, 11 ^ k) % 100 = answer(59) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_24

theorem mathd_numbertheory_24.variants.digits : (Nat.digits 10 (∑ k ∈ Finset.Icc 1 9, 11 ^ k)).getI 1 = answer(5) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_24.variants.digits

theorem algebra_amgm_prod1toneq1_sum1tongeqn (a : ℕ → NNReal) (n : ℕ)
    (h₀ : ∏ i ∈ Finset.range n, a i = 1) : ∑ i ∈ Finset.range n, a i ≥ n := by
  from_input MiniF2FInput.Valid.algebra_amgm_prod1toneq1_sum1tongeqn

theorem mathd_algebra_101 :
    {x : ℝ | x ^ 2 - 5 * x - 4 ≤ 10} = answer(Set.Icc (-2) 7) := by
  from_input MiniF2FInput.Valid.mathd_algebra_101

theorem mathd_numbertheory_257 (x : ℕ) (h₀ : 1 ≤ x ∧ x ≤ 100)
    (h₁ : 77 ∣ (∑ k ∈ Finset.range 101, k - x : ℕ)) : x = answer(45) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_257

theorem amc12_2000_p5 (x p : ℝ) (h₀ : x < 2) (h₁ : abs (x - 2) = p) : x - p = answer(2 - 2 * p) := by
  from_input MiniF2FInput.Valid.amc12_2000_p5

theorem mathd_algebra_547 (x y : ℝ) (h₀ : x = 5) (h₁ : y = 2) : Real.sqrt (x ^ 3 - 2 ^ y) = answer(11) := by
  from_input MiniF2FInput.Valid.mathd_algebra_547

theorem mathd_numbertheory_200 : 139 % 11 = answer(7) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_200

theorem mathd_algebra_510 (x y : ℝ) (h₀ : x + y = 13) (h₁ : x * y = 24) :
    Real.sqrt (x ^ 2 + y ^ 2) = answer(11) := by
  from_input MiniF2FInput.Valid.mathd_algebra_510

theorem mathd_algebra_140 (a b c : ℝ) (h₀ : 0 < a ∧ 0 < b ∧ 0 < c)
    (h₁ : ∀ x, 24 * x ^ 2 - 19 * x - 35 = (a * x - 5) * (2 * (b * x) + c)) : a * b - 3 * c = answer(-9) := by
  from_input MiniF2FInput.Valid.mathd_algebra_140

theorem mathd_algebra_455 (x : ℝ) (h₀ : 2 * (2 * (2 * (2 * x))) = 48) : x = answer(3) := by
  from_input MiniF2FInput.Valid.mathd_algebra_455

theorem mathd_numbertheory_45 : Nat.gcd 6432 132 + 11 = answer(23) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_45

theorem aime_1994_p4 (n : ℕ) (h₀ : n > 0) (h₁ : ∑ k ∈ Finset.Icc 1 n, Int.floor (Real.logb 2 k) = 1994) :
    n = answer(312) := by
  from_input MiniF2FInput.Valid.aime_1994_p4

theorem mathd_numbertheory_739 : 9! % 10 = answer(0) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_739

theorem mathd_algebra_245 (x : ℝ) (h₀ : x ≠ 0) :
    (4 / x)⁻¹ * (3 * x ^ 3 / x) ^ 2 * (1 / (2 * x))⁻¹ ^ 3 = answer(18 * x ^ 8) := by
  from_input MiniF2FInput.Valid.mathd_algebra_245

theorem algebra_apb4leq8ta4pb4 (a b : ℝ) (h₀ : 0 < a ∧ 0 < b) : (a + b) ^ 4 ≤ 8 * (a ^ 4 + b ^ 4) := by
  from_input MiniF2FInput.Valid.algebra_apb4leq8ta4pb4

theorem mathd_algebra_28 : IsGreatest {c : ℝ | ∃ x : ℝ, 2 * x ^ 2 + 5 * x + c = 0} answer(25 / 8) := by
  from_input MiniF2FInput.Valid.mathd_algebra_28

theorem mathd_numbertheory_543 : (∑ k ∈ Nat.divisors (30 ^ 4), 1 - 2 : ℕ) = answer(123) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_543

theorem mathd_numbertheory_543.variants.Finset.card :
    (Nat.divisors (30 ^ 4) \ {1, 30^4}).card = answer(123) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_543.variants.Finset.card

theorem mathd_algebra_480 (f : ℝ → ℝ) (h₀ : ∀ x < 0, f x = -x ^ 2 - 1)
    (h₁ : ∀ x, 0 ≤ x ∧ x < 4 → f x = 2) (h₂ : ∀ x ≥ 4, f x = Real.sqrt x) : f π = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_480

theorem mathd_algebra_69 (rows seats : ℕ) (h₀ : rows * seats = 450)
    (h₁ : (rows + 5) * (seats - 3) = 450) : rows = answer(25) := by
  from_input MiniF2FInput.Valid.mathd_algebra_69

theorem mathd_algebra_433 (f : ℝ → ℝ) (h₀ : ∀ x, f x = 3 * Real.sqrt (2 * x - 7) - 8) :
  f 8 = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_algebra_433

theorem mathd_algebra_126 (x y : ℝ) (h₀ : 2 * 3 = x - 9) (h₁ : 2 * -5 = y + 1) : (x, y) = answer((15, -11)) := by
  from_input MiniF2FInput.Valid.mathd_algebra_126

theorem mathd_algebra_126.variants.lineMap (x y : ℝ)
  (hxy : AffineMap.lineMap (k:= ℝ) (x, y) (-9, 1) (1/2) = (3, -5)) :
    (x, y) = answer((15, -11)) := by
  from_input MiniF2FInput.Valid.mathd_algebra_126.variants.lineMap

theorem aimeII_2020_p6 (t : ℕ → ℚ) (h₀ : t 1 = 20) (h₁ : t 2 = 21)
    (h₂ : ∀ n ≥ 3, t n = (5 * t (n - 1 : ℕ) + 1) / (25 * t (n - 2 : ℕ))) :
    ↑(t 2020).den + (t 2020).num = answer(626) := by
  from_input MiniF2FInput.Valid.aimeII_2020_p6

theorem amc12a_2008_p2 (x : ℝ) (h₀ : x * (1 / 2 + 2 / 3) = 1) : x = answer(6 / 7) := by
  from_input MiniF2FInput.Valid.amc12a_2008_p2

theorem mathd_algebra_35 (p q : ℝ → ℝ) (h₀ : ∀ x, p x = 2 - x ^ 2)
    (h₁ : ∀ x ≠ 0, q x = 6 / x) : p (q 2) = answer(-7) := by
  from_input MiniF2FInput.Valid.mathd_algebra_35

theorem algebra_amgm_faxinrrp2msqrt2geq2mxm1div2x :
    ∀ x > 0, 2 - Real.sqrt 2 ≥ 2 - x - 1 / (2 * x) := by
  from_input MiniF2FInput.Valid.algebra_amgm_faxinrrp2msqrt2geq2mxm1div2x

theorem mathd_numbertheory_335 (n : ℕ) (h₀ : n % 7 = 5) : 5 * n % 7 = answer(4) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_335

theorem mathd_numbertheory_35 : ∑ k ∈ Nat.divisors (Nat.sqrt 196), k = answer(24) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_35

theorem amc12a_2021_p7 : IsLeast {v : ℝ | ∃ x y : ℝ, (x * y - 1) ^ 2 + (x + y) ^ 2 = v} answer(1) := by
  from_input MiniF2FInput.Valid.amc12a_2021_p7

theorem mathd_algebra_327 :
    {a : ℝ | 1 / 5 * abs (9 + 2 * a) < 1} = answer(Set.Icc (-7) (-2)) := by
  from_input MiniF2FInput.Valid.mathd_algebra_327

theorem aime_1984_p15 (x y z w : ℝ)
    (h₀ : x^2 / (2^2 - 1) + y^2 / (2^2 - 3^2) + z^2 / (2^2 - 5^2) + w^2 / (2^2 - 7^2) = 1)
    (h₁ : x^2 / (4^2 - 1) + y^2 / (4^2 - 3^2) + z^2 / (4^2 - 5^2) + w^2 / (4^2 - 7^2) = 1)
    (h₂ : x^2 / (6^2 - 1) + y^2 / (6^2 - 3^2) + z^2 / (6^2 - 5^2) + w^2 / (6^2 - 7^2) = 1)
    (h₃ : x^2 / (8^2 - 1) + y^2 / (8^2 - 3^2) + z^2 / (8^2 - 5^2) + w^2 / (8^2 - 7^2) = 1) :
    x^2 + y^2 + z^2 + w^2 = answer(36) := by
  from_input MiniF2FInput.Valid.aime_1984_p15

theorem algebra_amgm_sqrtxymulxmyeqxpy_xpygeq4 (x y : ℝ) (h₀ : 0 < x ∧ 0 < y) (h₁ : y ≤ x)
    (h₂ : Real.sqrt (x * y) * (x - y) = x + y) : x + y ≥ 4 := by
  from_input MiniF2FInput.Valid.algebra_amgm_sqrtxymulxmyeqxpy_xpygeq4

theorem amc12a_2002_p21 (u : ℕ → ℕ) (h₀ : u 0 = 4) (h₁ : u 1 = 7)
    (h₂ : ∀ n, u (n + 2) = (u n + u (n + 1)) % 10) :
    IsLeast {n : ℕ | ∑ k ∈ Finset.range n, u k > 10000} answer(1999) := by
  from_input MiniF2FInput.Valid.amc12a_2002_p21

theorem mathd_algebra_192 (q e d : ℂ) (h₀ : q = 11 - 5 * Complex.I) (h₁ : e = 11 + 5 * Complex.I)
    (h₂ : d = 2 * Complex.I) : q * e * d = answer(292 * Complex.I) := by
  from_input MiniF2FInput.Valid.mathd_algebra_192

theorem amc12b_2002_p6 (a b : ℝ) (h₀ : a ≠ 0 ∧ b ≠ 0)
    (h₁ : ∀ x, x ^ 2 + a * x + b = (x - a) * (x - b)) : (a, b) = answer((1, -2)) := by
  from_input MiniF2FInput.Valid.amc12b_2002_p6

theorem mathd_numbertheory_102 : 2 ^ 8 % 5 = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_102

theorem amc12a_2010_p22 :
    IsLeast { ∑ k ∈ Finset.Icc 1 119, abs ((k : ℕ) * x - 1) | (x : ℝ)} answer(49) := by
  from_input MiniF2FInput.Valid.amc12a_2010_p22

theorem mathd_numbertheory_81 : 71 % 3 = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_81

theorem mathd_numbertheory_155 :
    Finset.card (Finset.filter (fun x => x % 19 = 7) (Finset.Icc 100 999)) = answer(48) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_155

theorem imo_1978_p5 (n : ℕ) (a : ℕ → ℕ) (h₀ : Function.Injective a) (h₁ : a 0 = 0) (h₂ : 0 < n) :
    ∑ k ∈ Finset.Icc 1 n, (1 : ℝ) / k ≤ ∑ k ∈ Finset.Icc 1 n, (a k / k ^ 2 : ℝ) := by
  from_input MiniF2FInput.Valid.imo_1978_p5

theorem amc12a_2017_p7 (f : ℕ → ℝ) (h₀ : f 1 = 2) (h₁ : ∀ n, 1 < n ∧ Even n → f n = f (n - 1 : ℕ) + 1)
    (h₂ : ∀ n, 1 < n ∧ Odd n → f n = f (n - 2 : ℕ) + 2) : f 2017 = answer(2018) := by
  from_input MiniF2FInput.Valid.amc12a_2017_p7

theorem mathd_numbertheory_42 (S : Set ℕ) (u v : ℕ) (h₀ : ∀ a : ℕ, a ∈ S ↔ 0 < a ∧ 27 * a % 40 = 17)
    (h₁ : IsLeast S u) (h₂ : IsLeast (S \ {u}) v) : u + v = answer(62) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_42

theorem mathd_numbertheory_42.variants.Nat.nth : Nat.nth (fun a => 0 < a ∧ 27 * a % 40 = 17) 0 +
    Nat.nth (fun a => 0 < a ∧ 27 * a % 40 = 17) 1 = answer(62) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_42.variants.Nat.nth

theorem mathd_algebra_110 (q e : ℂ) (h₀ : q = 2 - 2 * Complex.I) (h₁ : e = 5 + 5 * Complex.I) :
    q * e = answer(20) := by
  from_input MiniF2FInput.Valid.mathd_algebra_110

theorem amc12b_2021_p21 (S : Finset ℝ)
    (h₀ : ∀ x : ℝ, x ∈ S ↔ 0 < x ∧ x ^ (2 : ℝ) ^ Real.sqrt 2 = Real.sqrt 2 ^ (2 : ℝ) ^ x) :
    ∑ k ∈ S, k ∈ answer(Set.Icc (2 : ℝ) 6) := by
  from_input MiniF2FInput.Valid.amc12b_2021_p21

theorem amc12b_2021_p21.variants.tsum (S : ℝ)
    (hS : S = ∑' x : {y : ℝ // 0 < y ∧ y ^ (2 : ℝ) ^ Real.sqrt 2 = Real.sqrt 2 ^ (2 : ℝ) ^ y}, x.val) :
    S ∈ Set.Ico 2 6 := by
  from_input MiniF2FInput.Valid.amc12b_2021_p21.variants.tsum

theorem mathd_algebra_405 (S : Finset ℕ) (h₀ : ∀ x, x ∈ S ↔ 0 < x ∧ x ^ 2 + 4 * x + 4 < 20) :
    S.card = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_405

theorem numbertheory_sumkmulnckeqnmul2pownm1 (n : ℕ) (h₀ : 0 < n) :
    ∑ k ∈ Finset.Icc 1 n, k * Nat.choose n k = answer(n * 2 ^ (n - 1)) := by
  from_input MiniF2FInput.Valid.numbertheory_sumkmulnckeqnmul2pownm1

theorem mathd_algebra_393 (σ : Equiv ℝ ℝ) (h₀ : ∀ x, σ.1 x = 4 * x ^ 3 + 1) : σ.2 33 = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_393

theorem amc12b_2004_p3 (x y : ℕ) (h₀ : 2 ^ x * 3 ^ y = 1296) : x + y = answer(8) := by
  from_input MiniF2FInput.Valid.amc12b_2004_p3

theorem mathd_numbertheory_303 (S : Finset ℕ)
    (h₀ : ∀ n : ℕ, n ∈ S ↔ 2 ≤ n ∧ 171 ≡ 80 [MOD n] ∧ 468 ≡ 13 [MOD n]) : ∑ k ∈ S, k = answer(111) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_303

theorem mathd_algebra_151 : Int.ceil (Real.sqrt 27) - Int.floor (Real.sqrt 26) = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_algebra_151

theorem amc12a_2011_p18 :
    IsGreatest
      { x^2 - 6 * x + y^2 | (x : ℝ) (y : ℝ) (h₀ : abs (x + y) + abs (x - y) = 2)}
      answer(8) := by
  from_input MiniF2FInput.Valid.amc12a_2011_p18

theorem mathd_algebra_15 (s : ℕ → ℕ → ℕ)
    (h₀ : ∀ a b, 0 < a ∧ 0 < b → s a b = a ^ (b : ℕ) + b ^ (a : ℕ)) : s 2 6 = answer(100) := by
  from_input MiniF2FInput.Valid.mathd_algebra_15

theorem mathd_numbertheory_211 :
    Finset.card (Finset.filter (fun n => 6 ∣ 4 * ↑n - (2 : ℤ)) (Finset.range 60)) = answer(20) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_211

theorem mathd_numbertheory_640 : (91145 + 91146 + 91147 + 91148) % 4 = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_640

theorem amc12b_2003_p6 (a r : ℝ) (u : ℕ → ℝ) (h₀ : ∀ k, u k = a * r ^ k) (h₁ : u 1 = 2)
    (h₂ : u 3 = 6) : let a := answer(2 / Real.sqrt 3); u 0 = a ∨ u 0 = -a := by
  from_input MiniF2FInput.Valid.amc12b_2003_p6

theorem algebra_2rootsintpoly_am10tap11eqasqpam110 (a : ℂ) :
    (a - 10) * (a + 11) = a ^ 2 + a - 110 := by
  from_input MiniF2FInput.Valid.algebra_2rootsintpoly_am10tap11eqasqpam110

theorem aime_1991_p1 (x y : ℕ) (h₀ : 0 < x ∧ 0 < y) (h₁ : x * y + (x + y) = 71)
    (h₂ : x ^ 2 * y + x * y ^ 2 = 880) : x ^ 2 + y ^ 2 = answer(146) := by
  from_input MiniF2FInput.Valid.aime_1991_p1

theorem mathd_algebra_43 (a b : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = a * x + b) (h₁ : f 7 = 4)
    (h₂ : f 6 = 3) : f 3 = answer(0) := by
  from_input MiniF2FInput.Valid.mathd_algebra_43

theorem imo_1988_p6 (a b : ℕ) (h₀ : 0 < a ∧ 0 < b) (h₁ : a * b + 1 ∣ a ^ 2 + b ^ 2) :
    ∃ x : ℕ, (x ^ 2 : ℝ) = (a ^ 2 + b ^ 2) / (a * b + 1) := by
  from_input MiniF2FInput.Valid.imo_1988_p6

theorem aime_1996_p5 (a b c r s t : ℂ) (f g : ℂ → ℂ)
    (h₀ : ∀ x, f x = x ^ 3 + 3 * x ^ 2 + 4 * x - 11) (h₁ : ∀ x, g x = x ^ 3 + r * x ^ 2 + s * x + t)
    (h₂ : f ⁻¹' {0} = {a, b, c}) (h₃ : g ⁻¹' {0} = {a + b, b + c, c + a}) : t = answer(23) := by
  from_input MiniF2FInput.Valid.aime_1996_p5

theorem mathd_algebra_55 (q p : ℝ) (h₀ : q = 2 - 4 + 6 - 8 + 10 - 12 + 14)
    (h₁ : p = 3 - 6 + 9 - 12 + 15 - 18 + 21) : q / p = answer(2 / 3) := by
  from_input MiniF2FInput.Valid.mathd_algebra_55

theorem algebra_sqineq_2at2pclta2c2p41pc (a c : ℝ) :
    2 * a * (2 + c) ≤ a ^ 2 + c ^ 2 + 4 * (1 + c) := by
  from_input MiniF2FInput.Valid.algebra_sqineq_2at2pclta2c2p41pc

theorem mathd_numbertheory_43 : IsGreatest {n : ℕ | 15 ^ n ∣ 942!} answer(233) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_43

theorem mathd_algebra_214 (a : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = a * (x - 2) ^ 2 + 3) (h₁ : f 4 = 4) :
    f 6 = answer(7) := by
  from_input MiniF2FInput.Valid.mathd_algebra_214

theorem mathd_algebra_96 (x y z a : ℝ) (h₀ : 0 < x ∧ 0 < y ∧ 0 < z)
    (h₁ : Real.log x - Real.log y = a) (h₂ : Real.log y - Real.log z = 15)
    (h₃ : Real.log z - Real.log x = -7) : a = answer(-8) := by
  from_input MiniF2FInput.Valid.mathd_algebra_96

theorem amc12_2001_p2 (a b n : ℕ) (h₀ : 1 ≤ a ∧ a ≤ 9) (h₁ : 0 ≤ b ∧ b ≤ 9) (h₂ : n = 10 * a + b)
    (h₃ : n = a * b + a + b) : b = answer(9) := by
  from_input MiniF2FInput.Valid.amc12_2001_p2

theorem amc12_2001_p2.variants.digits {P S : ℕ → ℕ}
    (hP : P = fun n => (Nat.digits 10 n).prod)
    (hS : S = fun n => (Nat.digits 10 n).sum)
    (N : ℕ)
    (hN : N = P N + S N)
    : (Nat.digits 10 N).headI = answer(9) := by
  from_input MiniF2FInput.Valid.amc12_2001_p2.variants.digits

theorem mathd_algebra_185 (s : Finset ℤ) (f : ℤ → ℤ) (h₀ : ∀ x, f x = abs (x + 4))
    (h₁ : ∀ x, x ∈ s ↔ f x < 9) : s.card = answer(17) := by
  from_input MiniF2FInput.Valid.mathd_algebra_185

theorem algebra_binomnegdiscrineq_10alt28asqp1 (a : ℝ) : 10 * a ≤ 28 * a ^ 2 + 1 := by
  from_input MiniF2FInput.Valid.algebra_binomnegdiscrineq_10alt28asqp1

theorem mathd_numbertheory_284 (a b : ℕ) (h₀ : 1 ≤ a ∧ a ≤ 9 ∧ b ≤ 9)
    (h₁ : 10 * a + b = 2 * (a + b)) : 10 * a + b = answer(18) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_284

theorem amc12a_2009_p2 : (1 : ℚ) + 1 / (1 + 1 / (1 + 1)) = answer((5 : ℚ) / 3) := by
  from_input MiniF2FInput.Valid.amc12a_2009_p2

theorem mathd_numbertheory_709 (n : ℕ) (h₀ : 0 < n) (h₁ : Finset.card (Nat.divisors (2 * n)) = 28)
    (h₂ : Finset.card (Nat.divisors (3 * n)) = 30) : Finset.card (Nat.divisors (6 * n)) = answer(35) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_709

theorem amc12a_2013_p8 (x y : ℝ) (h₀ : x ≠ 0) (h₁ : y ≠ 0) (h₂ : x ≠ y)
    (h₃ : x + 2 / x = y + 2 / y) : x * y = answer(2) := by
  from_input MiniF2FInput.Valid.amc12a_2013_p8

theorem mathd_numbertheory_461 (n : ℕ)
    (h₀ : n = Finset.card (Finset.filter (fun x => gcd x 8 = 1) (Finset.Icc 1 7))) :
    3 ^ n % 8 = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_461

theorem mathd_algebra_59 (b : ℝ) (h₀ : (4 : ℝ) ^ b + 2 ^ 3 = 12) : b = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_algebra_59

theorem mathd_algebra_234 (d : ℝ) (h₀ : 27 / 125 * d = 9 / 25) : 3 / 5 * d ^ 3 = answer(25 / 9) := by
  from_input MiniF2FInput.Valid.mathd_algebra_234

theorem imo_1973_p3 :
    IsLeast
      {(a^2 + b^2) | (a : ℝ) (b : ℝ) (h : ∃ x, x^4 + a * x^3 + b * x^2 + a * x + 1 = 0)}
      answer(4 / 5) := by
  from_input MiniF2FInput.Valid.imo_1973_p3

theorem amc12b_2020_p5 (a b : ℕ) (h₀ : (5 : ℚ) / 8 * b = 2 / 3 * a + 7)
    (h₁ : (b : ℚ) - 5 / 8 * b = a - 2 / 3 * a + 7) : a = answer(42) := by
  from_input MiniF2FInput.Valid.amc12b_2020_p5

theorem numbertheory_sqmod3in01d (a : ℤ) : a ^ 2 % 3 = 0 ∨ a ^ 2 % 3 = 1 := by
  from_input MiniF2FInput.Valid.numbertheory_sqmod3in01d

theorem mathd_algebra_131 (a b : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = 2 * x ^ 2 - 7 * x + 2)
    (h₁ : f a = 0) (h₂ : f b = 0) (h₃ : a ≠ b) : 1 / (a - 1) + 1 / (b - 1) = answer(-1) := by
  from_input MiniF2FInput.Valid.mathd_algebra_131

theorem amc12b_2003_p17 (x y : ℝ) (h₀ : 0 < x ∧ 0 < y) (h₁ : Real.log (x * y ^ 3) = 1)
    (h₂ : Real.log (x ^ 2 * y) = 1) : Real.log (x * y) = answer(3 / 5) := by
  from_input MiniF2FInput.Valid.amc12b_2003_p17

theorem mathd_algebra_536 : ↑3! * ((2 : ℝ) ^ 3 + Real.sqrt 9) / 2 = answer(33) := by
  from_input MiniF2FInput.Valid.mathd_algebra_536

theorem mathd_algebra_22 : Real.logb (5 ^ 2) (5 ^ 4) = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_22

theorem numbertheory_xsqpysqintdenomeq (x y : ℚ) (h₀ : (x ^ 2 + y ^ 2).den = 1) : x.den = y.den := by
  from_input MiniF2FInput.Valid.numbertheory_xsqpysqintdenomeq

theorem aimeII_2001_p3 (x : ℕ → ℤ) (h₀ : x 1 = 211) (h₂ : x 2 = 375) (h₃ : x 3 = 420)
    (h₄ : x 4 = 523) (h₆ : ∀ n ≥ 5, x n = x (n - 1) - x (n - 2) + x (n - 3) - x (n - 4)) :
    x 531 + x 753 + x 975 = answer(898) := by
  from_input MiniF2FInput.Valid.aimeII_2001_p3

theorem mathd_numbertheory_22 :
    { b ∈ Finset.Icc 1 9 | IsSquare (10 * b + 6) }.card = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_22

theorem aime_1987_p8 :
    IsGreatest {n : ℕ | 0 < n ∧ ∃! k : ℤ, (8 : ℝ) / 15 < n / (n + k) ∧ (n : ℝ) / (n + k) < 7 / 13}
      answer(112) := by
  from_input MiniF2FInput.Valid.aime_1987_p8

theorem mathd_numbertheory_136 (n : ℕ) (h₀ : 123 * n + 17 = 39500) : n = answer(321) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_136

theorem amc12_2000_p11 (a b : ℝ) (h₀ : a ≠ 0 ∧ b ≠ 0) (h₁ : a * b = a - b) :
    a / b + b / a - a * b = answer(2) := by
  from_input MiniF2FInput.Valid.amc12_2000_p11

theorem amc12b_2003_p9 (a b : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = a * x + b) (h₁ : f 6 - f 2 = 12) :
    f 12 - f 2 = answer(30) := by
  from_input MiniF2FInput.Valid.amc12b_2003_p9

theorem algebra_2complexrootspoly_xsqp49eqxp7itxpn7i (x : ℂ) :
    x ^ 2 + 49 = (x + 7 * Complex.I) * (x + -7 * Complex.I) := by
  from_input MiniF2FInput.Valid.algebra_2complexrootspoly_xsqp49eqxp7itxpn7i

theorem mathd_numbertheory_198 : 5 ^ 2005 % 100 = answer(25) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_198

theorem mathd_algebra_149 (f : ℝ → ℝ) (h₀ : ∀ x < -5, f x = x ^ 2 + 5)
    (h₁ : ∀ x ≥ -5, f x = 3 * x - 8) (h₂ : Fintype (f ⁻¹' {10})) :
    ∑ k ∈ (f ⁻¹' {10}).toFinset, k = answer(6) := by
  from_input MiniF2FInput.Valid.mathd_algebra_149

theorem mathd_algebra_132 (x : ℝ) (f g : ℝ → ℝ) (h₀ : ∀ x, f x = x + 2) (h₁ : ∀ x, g x = x ^ 2)
    (h₂ : f (g x) = g (f x)) : x = answer(-1 / 2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_132

theorem mathd_numbertheory_37 : Nat.lcm 9999 100001 = answer(90900909) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_37

theorem aime_1983_p9 (x : ℝ) (h₀ : 0 < x ∧ x < Real.pi) :
    IsLeast
      {(9 * (x ^ 2 * Real.sin x ^ 2) + 4) / (x * Real.sin x) | (x : ℝ) (hx : 0 < x ∧ x < Real.pi) }
      answer(12) := by
  from_input MiniF2FInput.Valid.aime_1983_p9

theorem mathd_algebra_37 (x y : ℝ) (h₀ : x + y = 7) (h₁ : 3 * x + y = 45) : x ^ 2 - y ^ 2 = answer(217) := by
  from_input MiniF2FInput.Valid.mathd_algebra_37

theorem mathd_numbertheory_458 (n : ℕ) (h₀ : n % 8 = 7) : n % 4 = answer(3) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_458

theorem amc12a_2008_p15 (k : ℕ) (h₀ : k = 2008 ^ 2 + 2 ^ 2008) : (k ^ 2 + 2 ^ k) % 10 = answer(6) := by
  from_input MiniF2FInput.Valid.amc12a_2008_p15

theorem mathd_numbertheory_301 (j : ℕ) (h₀ : 0 < j) : 3 * (7 * ↑j + 3) % 7 = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_301

theorem amc12a_2009_p15 (n : ℕ) (h₀ : 0 < n)
    (h₁ : ∑ k ∈ Finset.Icc 1 n, ↑k * Complex.I ^ k = 48 + 49 * Complex.I) : n = answer(97) := by
  from_input MiniF2FInput.Valid.amc12a_2009_p15

theorem algebra_sqineq_36azm9asqle36zsq (z a : ℝ) : 36 * (a * z) - 9 * a ^ 2 ≤ 36 * z ^ 2 := by
  from_input MiniF2FInput.Valid.algebra_sqineq_36azm9asqle36zsq

theorem amc12a_2013_p7 (s : ℕ → ℝ) (h₀ : ∀ n, s (n + 2) = s (n + 1) + s n) (h₁ : s 9 = 110)
    (h₂ : s 7 = 42) : s 4 = answer(10) := by
  from_input MiniF2FInput.Valid.amc12a_2013_p7

theorem mathd_algebra_104 (x : ℝ) (h₀ : 125 / 8 = x / 12) : x = answer(375 / 2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_104

theorem mathd_numbertheory_252 : 7! % 23 = answer(3) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_252

theorem amc12a_2020_p21 (S : Finset ℕ)
    (h₀ : ∀ n : ℕ, n ∈ S ↔ 5 ∣ n ∧ Nat.lcm 5! n = 5 * Nat.gcd 10! n) : S.card = answer(48) := by
  from_input MiniF2FInput.Valid.amc12a_2020_p21

theorem mathd_algebra_493 (f : ℝ → ℝ) (h₀ : ∀ x, f x = x ^ 2 - 4 * Real.sqrt x + 1) :
    f (f 4) = answer(70) := by
  from_input MiniF2FInput.Valid.mathd_algebra_493

theorem numbertheory_nckeqnm1ckpnm1ckm1 (n k : ℕ) (h₀ : 0 < n ∧ 0 < k) (h₁ : k ≤ n) :
    Nat.choose n k = Nat.choose (n - 1) k + Nat.choose (n - 1) (k - 1) := by
  from_input MiniF2FInput.Valid.numbertheory_nckeqnm1ckpnm1ckm1

theorem algebra_3rootspoly_amdtamctambeqnasqmbpctapcbtdpasqmbpctapcbta (b c d a : ℂ) :
    (a - d) * (a - c) * (a - b) =
      -((a ^ 2 - (b + c) * a + c * b) * d) + (a ^ 2 - (b + c) * a + c * b) * a := by
  from_input MiniF2FInput.Valid.algebra_3rootspoly_amdtamctambeqnasqmbpctapcbtdpasqmbpctapcbta

theorem mathd_numbertheory_403 : ∑ k ∈ Nat.properDivisors 198, k = answer(270) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_403

theorem mathd_algebra_190 : ((3 : ℝ) / 8 + 7 / 8) / (4 / 5) = answer(25 / 16) := by
  from_input MiniF2FInput.Valid.mathd_algebra_190

theorem mathd_numbertheory_269 : (2005 ^ 2 + 2005 ^ 0 + 2005 ^ 0 + 2005 ^ 5) % 100 = answer(52) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_269

theorem aime_1990_p2 :
    (52 + 6 * Real.sqrt 43) ^ ((3 : ℝ) / 2) - (52 - 6 * Real.sqrt 43) ^ ((3 : ℝ) / 2) = answer(828) := by
  from_input MiniF2FInput.Valid.aime_1990_p2

theorem mathd_numbertheory_101 : 17 * 18 % 4 = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_101

theorem algebra_sqineq_4bap1lt4bsqpap1sq (a b : ℝ) : 4 * b * (a + 1) ≤ 4 * b ^ 2 + (a + 1) ^ 2 := by
  from_input MiniF2FInput.Valid.algebra_sqineq_4bap1lt4bsqpap1sq

theorem mathd_numbertheory_156 :
    IsGreatest {Nat.gcd (n + 7) (2 * n + 1) | (n : ℕ) (hn : 0 < n)} answer(13) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_156

theorem mathd_algebra_451 (σ : Equiv ℝ ℝ) (h₀ : σ.2 (-15) = 0) (h₁ : σ.2 0 = 3) (h₂ : σ.2 3 = 9)
    (h₃ : σ.2 9 = 20) : σ.1 (σ.1 9) = answer(0) := by
  from_input MiniF2FInput.Valid.mathd_algebra_451

theorem mathd_algebra_144 (a b c d : ℕ) (h : 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d) (h₀ : (c : ℤ) - b = d)
    (h₁ : (b : ℤ) - a = d) (h₂ : a + b + c = 60) (h₃ : a + b > c) : d < answer(10) := by
  from_input MiniF2FInput.Valid.mathd_algebra_144

theorem mathd_algebra_282 (f : ℝ → ℝ) (h₀ : ∀ x, ¬Irrational x → f x = abs (Int.floor x))
    (h₁ : ∀ x, Irrational x → f x = Int.ceil x ^ 2) :
    f (Real.nthRoot 3 (-8)) + f (-Real.pi) + f (Real.sqrt 50) + f (9 / 2) = answer(79) := by
  from_input MiniF2FInput.Valid.mathd_algebra_282

theorem mathd_algebra_410 :
    IsLeast {y : ℝ | ∃ x : ℝ, y = x ^ 2 - 6 * x + 13} answer(4) := by
  from_input MiniF2FInput.Valid.mathd_algebra_410

theorem mathd_numbertheory_232 (x y z : ZMod 31) (h₀ : x = 3⁻¹) (h₁ : y = 5⁻¹)
    (h₂ : z = (x + y)⁻¹) : z = answer(29) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_232

theorem mathd_algebra_77 (a b : ℝ) (f : ℝ → ℝ) (h₀ : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b)
    (h₁ : ∀ x, f x = x ^ 2 + a * x + b) (h₂ : f a = 0) (h₃ : f b = 0) : a = 1 ∧ b = -2 := by
  from_input MiniF2FInput.Valid.mathd_algebra_77

theorem imo_1974_p5 :
    {s |
        ∃ (a b c d : ℝ) (h₀ : 0 < a) (h₁ : 0 < b) (h₂ : 0 < c) (h₃ : 0 < d),
          s = a / (a + b + d) + b / (a + b + c) + c / (b + c + d) + d / (a + c + d)} =
      answer(Set.Ioo 1 2) := by
  from_input MiniF2FInput.Valid.imo_1974_p5

theorem aime_1988_p3 (x : ℝ) (h₀ : 1 < x)
    (h₁ : Real.logb 2 (Real.logb 8 x) = Real.logb 8 (Real.logb 2 x)) : Real.logb 2 x ^ 2 = answer(27) := by
  from_input MiniF2FInput.Valid.aime_1988_p3

theorem mathd_numbertheory_530 :
  IsLeast {t : ℕ | ∃ (n k : ℕ), 0 < n ∧ 0 < k ∧
    (n / k : ℚ) ∈ Set.Ioo 5 6 ∧ t = Nat.lcm n k / Nat.gcd n k} answer(22) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_530

theorem mathd_algebra_109 (a b : ℝ) (h₀ : 3 * a + 2 * b = 12) (h₁ : a = 4) : b = 0 := by
  from_input MiniF2FInput.Valid.mathd_algebra_109

theorem imo_1967_p3 (k m n : ℕ) (c : ℕ → ℕ) (h₀ : 0 < k ∧ 0 < m ∧ 0 < n)
    (h₁ : ∀ s, c s = s * (s + 1)) (h₂ : Nat.Prime (k + m + 1)) (h₃ : n + 1 < k + m + 1) :
    (∏ i ∈ Finset.Icc 1 n, c i : ℤ)∣ ∏ i ∈ Finset.Icc 1 n, (c (m + i) - c k : ℤ) := by
  from_input MiniF2FInput.Valid.imo_1967_p3

theorem mathd_algebra_11 (a b : ℝ) (h₀ : a ≠ b) (h₁ : a ≠ 2 * b)
    (h₂ : (4 * a + 3 * b) / (a - 2 * b) = 5) : (a + 11 * b) / (a - b) = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_11

theorem amc12a_2003_p1 (u v : ℕ → ℕ) (h₀ : ∀ n, u n = 2 * n + 2) (h₁ : ∀ n, v n = 2 * n + 1) :
    ∑ k ∈ Finset.range 2003, u k - ∑ k ∈ Finset.range 2003, v k = 2003 := by
  from_input MiniF2FInput.Valid.amc12a_2003_p1

theorem numbertheory_aneqprodakp4_anmsqrtanp1eq2 (a : ℕ → ℝ) (h₀ : a 0 = 1)
    (h₁ : ∀ n, a (n + 1) = ∏ k ∈ Finset.range (n + 1), a k + 4) :
    ∀ n ≥ 1, a n - Real.sqrt (a (n + 1)) = 2 := by
  from_input MiniF2FInput.Valid.numbertheory_aneqprodakp4_anmsqrtanp1eq2

theorem algebra_2rootspoly_apatapbeq2asqp2ab (a b : ℂ) :
    (a + a) * (a + b) = 2 * a ^ 2 + 2 * (a * b) := by
  from_input MiniF2FInput.Valid.algebra_2rootspoly_apatapbeq2asqp2ab

theorem induction_sum_odd (n : ℕ) : ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2 := by
  from_input MiniF2FInput.Valid.induction_sum_odd

theorem mathd_algebra_568 (a : ℝ) :
    (a - 1) * (a + 1) * (a + 2) - (a - 2) * (a + 1) = answer(a ^ 3 + a ^ 2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_568

theorem mathd_algebra_616 (f g : ℝ → ℝ) (h₀ : ∀ x, f x = x ^ 3 + 2 * x + 1)
    (h₁ : ∀ x, g x = x - 1) : f (g 1) = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_algebra_616

theorem mathd_numbertheory_690 :
    IsLeast {a : ℕ | 0 < a ∧ a ≡ 2 [MOD 3] ∧ a ≡ 4 [MOD 5] ∧ a ≡ 6 [MOD 7] ∧ a ≡ 8 [MOD 9]} answer(314) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_690

theorem amc12a_2016_p2 (x : ℝ) (h₀ : (10 : ℝ) ^ x * 100 ^ (2 * x) = 1000 ^ 5) : x = answer(3) := by
  from_input MiniF2FInput.Valid.amc12a_2016_p2

theorem mathd_numbertheory_405 (a b c : ℕ) (t : ℕ → ℕ) (h₀ : t 0 = 0) (h₁ : t 1 = 1)
    (h₂ : ∀ n > 1, t n = t (n - 2) + t (n - 1)) (h₃ : a ≡ 5 [MOD 16]) (h₄ : b ≡ 10 [MOD 16])
    (h₅ : c ≡ 15 [MOD 16]) : (t a + t b + t c) % 7 = answer(5) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_405

theorem mathd_numbertheory_110 (a b : ℕ) (h₀ : 0 < a ∧ 0 < b ∧ b ≤ a) (h₁ : (a + b) % 10 = 2)
    (h₂ : (2 * a + b) % 10 = 1) : (a - b) % 10 = answer(6) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_110

theorem amc12a_2003_p25 :
    {a : ℝ | ∃
      (b : ℝ) (f : ℝ → ℝ) (h₀ : 0 < b)
      (h₁ : ∀ x, f x = Real.sqrt (a * x ^ 2 + b * x)),
      {x | 0 ≤ a * x ^ 2 + b * x} = f '' {x | 0 ≤ a * x ^ 2 + b * x}}.encard = answer(2) := by
  from_input MiniF2FInput.Valid.amc12a_2003_p25

theorem amc12a_2010_p10 (p q : ℝ) (a : ℕ → ℝ) (h₀ : ∀ n, a (n + 2) - a (n + 1) = a (n + 1) - a n)
    (h₁ : a 1 = p) (h₂ : a 2 = 9) (h₃ : a 3 = 3 * p - q) (h₄ : a 4 = 3 * p + q) : a 2010 = answer(8041) := by
  from_input MiniF2FInput.Valid.amc12a_2010_p10

theorem mathd_algebra_509 :
    Real.sqrt ((5 / Real.sqrt 80 + Real.sqrt 845 / 9 + Real.sqrt 45) / Real.sqrt 5) = answer(13 / 6) := by
  from_input MiniF2FInput.Valid.mathd_algebra_509

theorem mathd_algebra_159 (b : ℝ) (f : ℝ → ℝ)
    (h₀ : ∀ x, f x = 3 * x ^ 4 - 7 * x ^ 3 + 2 * x ^ 2 - b * x + 1) (h₁ : f 1 = 1) : b = answer(-2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_159

theorem aime_1997_p11 (x : ℝ)
    (h₀ : x = (∑ n ∈ Finset.Icc (1 : ℕ) 44, Real.cos (n * π / 180)) /
      ∑ n ∈ Finset.Icc (1 : ℕ) 44, Real.sin (n * π / 180)) :
    Int.floor (100 * x) = answer(241) := by
  from_input MiniF2FInput.Valid.aime_1997_p11

theorem aimeI_2000_p7 (x y z : ℝ) (m : ℚ) (h₀ : 0 < x ∧ 0 < y ∧ 0 < z) (h₁ : x * y * z = 1)
    (h₂ : x + 1 / z = 5) (h₃ : y + 1 / x = 29) (h₄ : z + 1 / y = m) (h₅ : 0 < m) :
    ↑m.den + m.num = answer(5) := by
  from_input MiniF2FInput.Valid.aimeI_2000_p7

theorem aime_1988_p4 :
    IsLeast {n : ℕ | ∃ a : Fin n → ℝ, (∀ n, abs (a n) < 1) ∧
      ∑ k, abs (a k) = 19 + abs (∑ k, a k)}
    answer(20) := by
  from_input MiniF2FInput.Valid.aime_1988_p4

theorem induction_divisibility_9div10tonm1 (n : ℕ) (h₀ : 0 < n) : 9 ∣ 10 ^ n - 1 := by
  from_input MiniF2FInput.Valid.induction_divisibility_9div10tonm1

theorem mathd_numbertheory_126 :
    IsLeast {a | ∃ x, 0 < x ∧ Nat.gcd a 40 = x + 3 ∧ Nat.lcm a 40 = x * (x + 3)} answer(8) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_126

theorem mathd_algebra_323 (σ : Equiv ℝ ℝ) (h : ∀ x, σ.1 x = x ^ 3 - 8) : σ.2 (σ.1 (σ.2 19)) = answer(3) := by
  from_input MiniF2FInput.Valid.mathd_algebra_323

theorem mathd_algebra_421 (a b c d : ℝ) (h₀ : b = a ^ 2 + 4 * a + 6)
    (h₁ : b = 1 / 2 * a ^ 2 + a + 6) (h₂ : d = c ^ 2 + 4 * c + 6) (h₃ : d = 1 / 2 * c ^ 2 + c + 6)
    (h₄ : (a, b) ≠ (c, d)) (h₅ : a ≤ c) : c - a = answer(6) := by
  from_input MiniF2FInput.Valid.mathd_algebra_421

theorem imo_1987_p6 (p : ℕ) (hp : 2 ≤ p) (f : ℕ → ℕ) (h₀ : ∀ x, f x = x ^ 2 + x + p)
    (h₁ : ∀ k : ℕ, k ≤ Nat.floor (Real.sqrt (p / 3)) → Nat.Prime (f k)) :
    ∀ i ≤ p - 2, Nat.Prime (f i) := by
  from_input MiniF2FInput.Valid.imo_1987_p6

theorem amc12a_2009_p25 (a : ℕ → ℝ) (h₀ : a 1 = 1) (h₁ : a 2 = 1 / Real.sqrt 3)
    (h₂ : ∀ n, 1 ≤ n → a (n + 2) = (a n + a (n + 1)) / (1 - a n * a (n + 1))) : abs (a 2009) = answer(0) := by
  from_input MiniF2FInput.Valid.amc12a_2009_p25

theorem imo_1961_p1 (x y z a b : ℝ) (h₀ : x + y + z = a) (h₁ : x ^ 2 + y ^ 2 + z ^ 2 = b ^ 2)
    (h₂ : x * y = z ^ 2) :
    0 < x ∧ 0 < y ∧ 0 < z ∧ x ≠ y ∧ y ≠ z ∧ z ≠ x ↔ 0 < a ∧ b ^ 2 < a ^ 2 ∧ a ^ 2 < 3 * b ^ 2 := by
  from_input MiniF2FInput.Valid.imo_1961_p1

theorem mathd_algebra_31 (x : NNReal) (u : ℕ → NNReal) (h₀ : ∀ n, u (n + 1) = NNReal.sqrt (x + u n))
    (h₁ : Filter.Tendsto u Filter.atTop (𝓝 9)) : 9 = NNReal.sqrt (x + 9) := by
  from_input MiniF2FInput.Valid.mathd_algebra_31

theorem algebra_manipexpr_apbeq2cceqiacpbceqm2 (a b c : ℂ) (h₀ : a + b = 2 * c)
    (h₁ : c = Complex.I) : a * c + b * c = -2 := by
  from_input MiniF2FInput.Valid.algebra_manipexpr_apbeq2cceqiacpbceqm2

theorem mathd_numbertheory_370 (n : ℕ) (h₀ : n % 7 = 3) : (2 * n + 1) % 7 = answer(0) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_370

theorem mathd_algebra_437 (x y : ℝ) (n : ℤ) (h₀ : x ^ 3 = -45) (h₁ : y ^ 3 = -101) (h₂ : ↑n < x)
    (h₃ : y < n) : n = answer(-4) := by
  from_input MiniF2FInput.Valid.mathd_algebra_437

theorem imo_1966_p5 (x a : ℕ → ℝ) (h₀ : a 1 ≠ a 2) (h₁ : a 1 ≠ a 3) (h₂ : a 1 ≠ a 4)
    (h₃ : a 2 ≠ a 3) (h₄ : a 2 ≠ a 4) (h₅ : a 3 ≠ a 4)
    (h₆ : abs (a 1 - a 2) * x 2 + abs (a 1 - a 3) * x 3 + abs (a 1 - a 4) * x 4 = 1)
    (h₇ : abs (a 2 - a 1) * x 1 + abs (a 2 - a 3) * x 3 + abs (a 2 - a 4) * x 4 = 1)
    (h₈ : abs (a 3 - a 1) * x 1 + abs (a 3 - a 2) * x 2 + abs (a 3 - a 4) * x 4 = 1)
    (h₉ : abs (a 4 - a 1) * x 1 + abs (a 4 - a 2) * x 2 + abs (a 4 - a 3) * x 3 = 1) :
    ((a 1 > a 2 ∧ a 2 > a 3 ∧ a 3 > a 4) → (x 2 = 0 ∧ x 3 = 0 ∧ x 1 = 1 / abs (a 1 - a 4) ∧ x 4 = 1 / abs (a 1 - a 4))) := by
  from_input MiniF2FInput.Valid.imo_1966_p5

theorem mathd_algebra_89 (b : ℝ) (h₀ : b ≠ 0) :
    (7 * b ^ 3) ^ 2 * (4 * b ^ 2) ^ (-(3 : ℤ)) = answer(49 / 64) := by
  from_input MiniF2FInput.Valid.mathd_algebra_89

theorem imo_1966_p4 (n : ℕ) (x : ℝ) (h₀ : ∀ t : ℕ, t ≤ n → ∀ k : ℤ, x ≠ k * π / 2 ^ t)
    (h₁ : 0 < n) :
    ∑ i ∈ Finset.Icc 1 n, 1 / Real.sin (2 ^ i * x) = 1 / Real.tan x - 1 / Real.tan (2 ^ n * x) := by
  from_input MiniF2FInput.Valid.imo_1966_p4

theorem mathd_algebra_67 (f g : ℝ → ℝ) (h₀ : ∀ x, f x = 5 * x + 3) (h₁ : ∀ x, g x = x ^ 2 - 2) :
    g (f (-1)) = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_67

theorem mathd_numbertheory_326 (n : ℕ) (h₀ : (↑n - 1) * ↑n * (↑n + 1) = (720 : ℤ)) : n + 1 = answer(10) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_326

theorem induction_divisibility_3div2tooddnp1 (n : ℕ) : 3 ∣ 2 ^ (2 * n + 1) + 1 := by
  from_input MiniF2FInput.Valid.induction_divisibility_3div2tooddnp1

theorem mathd_algebra_123 (a b : ℕ) (h₀ : 0 < a ∧ 0 < b) (h₁ : a + b = 20) (h₂ : a = 3 * b) :
    a - b = answer(10) := by
  from_input MiniF2FInput.Valid.mathd_algebra_123

theorem algebra_2varlineareq_xpeeq7_2xpeeq3_eeq11_xeqn4 (x e : ℂ) (h₀ : x + e = 7)
    (h₁ : 2 * x + e = 3) : e = 11 ∧ x = -4 := by
  from_input MiniF2FInput.Valid.algebra_2varlineareq_xpeeq7_2xpeeq3_eeq11_xeqn4

theorem imo_1993_p5 : ∃ f : ℕ → ℕ, f 1 = 2 ∧ ∀ n, f (f n) = f n + n ∧ ∀ n, f n < f (n + 1) := by
  from_input MiniF2FInput.Valid.imo_1993_p5

theorem numbertheory_prmdvsneqnsqmodpeq0 (n : ℤ) (p : ℕ) (h₀ : Nat.Prime p) :
    ↑p ∣ n ↔ n ^ 2 % p = 0 := by
  from_input MiniF2FInput.Valid.numbertheory_prmdvsneqnsqmodpeq0

theorem imo_1964_p1_1 (n : ℕ) (h₀ : 7 ∣ 2 ^ n - 1) : 3 ∣ n := by
  from_input MiniF2FInput.Valid.imo_1964_p1_1

theorem imo_1990_p3 : {n : ℕ | 1 < n ∧ n ^ 2 ∣ 2 ^ n + 1} = answer({3}) := by
  from_input MiniF2FInput.Valid.imo_1990_p3

theorem induction_ineq_nsqlefactn (n : ℕ) (h₀ : 4 ≤ n) : n ^ 2 ≤ n ! := by
  from_input MiniF2FInput.Valid.induction_ineq_nsqlefactn

theorem mathd_numbertheory_30 :
    (33818 ^ 2 + 33819 ^ 2 + 33820 ^ 2 + 33821 ^ 2 + 33822 ^ 2) % 17 = answer(0) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_30

theorem mathd_algebra_267 (x : ℝ) (h₀ : x ≠ 1) (h₁ : x ≠ -2)
    (h₂ : (x + 1) / (x - 1) = (x - 2) / (x + 2)) : x = answer(0) := by
  from_input MiniF2FInput.Valid.mathd_algebra_267

theorem mathd_numbertheory_961 : 2003 % 11 = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_961

theorem induction_seq_mul2pnp1 (n : ℕ) (u : ℕ → ℕ) (h₀ : u 0 = 0)
    (h₁ : ∀ n, u (n + 1) = 2 * u n + (n + 1)) : u n = 2 ^ (n + 1) - (n + 2) := by
  from_input MiniF2FInput.Valid.induction_seq_mul2pnp1

theorem amc12a_2002_p12 (f : ℝ → ℝ) (k : ℝ) (h₀ : ∀ x, f x = x ^ 2 - 63 * x + k) (h₁ : ∃ x, f x = 0)
    (h₂ : f ⁻¹' {0} ⊆ {x : ℝ | ∃ n : ℕ, ↑n = x ∧ Nat.Prime n}) : k = answer(122) := by
  from_input MiniF2FInput.Valid.amc12a_2002_p12

theorem algebra_manipexpr_2erprsqpesqeqnrpnesq (e r : ℂ) :
    2 * (e * r) + (e ^ 2 + r ^ 2) = (-r + -e) ^ 2 := by
  from_input MiniF2FInput.Valid.algebra_manipexpr_2erprsqpesqeqnrpnesq

theorem mathd_algebra_119 (d e : ℝ) (h₀ : 2 * d = 17 * e - 8) (h₁ : 2 * e = d - 9) : e = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_119

theorem amc12a_2020_p13 (a b c : ℕ) (n : ℝ)
    -- With h₀: 1 < n, ℝ should be fine over nnreal.
    (h₀ : 1 < n)
    (h₁ : 1 < a ∧ 1 < b ∧ 1 < c)
    (h₂ : (n * (n * n ^ (1 / c : ℝ)) ^ (1 / b : ℝ)) ^ (1 / a : ℝ) = (n ^ 25) ^ (1 / 36 : ℝ)) :
    b = answer(3) := by
  from_input MiniF2FInput.Valid.amc12a_2020_p13

theorem imo_1977_p5 :
  {(a, b) | (a : ℕ) (b : ℕ) (q : ℕ) (r : ℕ)
    (h₀ : r < a + b)
    (h₁ : a^2 + b^2 = (a + b) * q + r)
    (h₂ : q^2 + r = 1977)} =
    answer({(37, 50), (7, 50), (50, 37), (50, 7)}) := by
  from_input MiniF2FInput.Valid.imo_1977_p5

theorem numbertheory_2dvd4expn (n : ℕ) (h₀ : n ≠ 0) : 2 ∣ 4 ^ n := by
  from_input MiniF2FInput.Valid.numbertheory_2dvd4expn

theorem amc12a_2010_p11 (x b : ℝ) (h₀ : 0 < b) (h₁ : (7 : ℝ) ^ (x + 7) = 8 ^ x)
    (h₂ : x = Real.logb b (7 ^ 7)) : b = answer(8 / 7) := by
  from_input MiniF2FInput.Valid.amc12a_2010_p11

theorem amc12a_2003_p24 :
    IsGreatest {y : ℝ | ∃ a b : ℝ, 1 < b ∧ b ≤ a ∧ y = Real.logb a (a / b) + Real.logb b (b / a)}
      answer(0) := by
  from_input MiniF2FInput.Valid.amc12a_2003_p24

theorem amc12a_2002_p1 (f : ℂ → ℂ) (h₀ : ∀ x, f x = (2 * x + 3) * (x - 4) + (2 * x + 3) * (x - 6))
    (h₁ : Fintype (f ⁻¹' {0})) : ∑ y ∈ (f ⁻¹' {0}).toFinset, y = answer(7 / 2) := by
  from_input MiniF2FInput.Valid.amc12a_2002_p1

open scoped Polynomial in
theorem amc12a_2002_p1.variants.Polynomial (f : ℂ[X])
    (hf : f = (2 * Polynomial.X + 3) * (Polynomial.X - 4) + (2 * Polynomial.X + 3) * (Polynomial.X - 6)) :
    ∑ y ∈ (f.rootSet ℂ).toFinset, y = answer(7 / 2) := by
  from_input MiniF2FInput.Valid.amc12a_2002_p1.variants.Polynomial

theorem mathd_algebra_206 (a b : ℝ) (f : ℝ → ℝ) (h₀ : ∀ x, f x = x ^ 2 + a * x + b) (h₁ : 2 * a ≠ b)
    (h₂ : f (2 * a) = 0) (h₃ : f b = 0) : a + b = answer(-1) := by
  from_input MiniF2FInput.Valid.mathd_algebra_206

theorem mathd_numbertheory_92 (n : ℕ) (h₀ : 5 * n % 17 = 8) : n % 17 = answer(5) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_92

theorem mathd_algebra_482 (m n : ℕ) (k : ℝ) (f : ℝ → ℝ) (h₀ : Nat.Prime m) (h₁ : Nat.Prime n)
    (h₂ : ∀ x, f x = x ^ 2 - 12 * x + k) (h₃ : f m = 0) (h₄ : f n = 0) (h₅ : m ≠ n) : k = answer(35) := by
  from_input MiniF2FInput.Valid.mathd_algebra_482

theorem amc12b_2002_p3 (S : Finset ℕ)
    -- note: we use (n^2 + 2 - 3 * n) over (n^2 - 3 * n + 2) because nat subtraction truncates the latter at 1 and 2
    (h₀ : ∀ n : ℕ, n ∈ S ↔ 0 < n ∧ Nat.Prime (n ^ 2 + 2 - 3 * n)) :
    S.card = answer(1) := by
  from_input MiniF2FInput.Valid.amc12b_2002_p3

theorem mathd_numbertheory_668 (l r : ZMod 7) (h₀ : l = (2 + 3)⁻¹) (h₁ : r = 2⁻¹ + 3⁻¹) :
    l - r = answer(1) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_668

theorem mathd_algebra_251 (x : ℝ) (h₀ : x ≠ 0) (h₁ : 3 + 1 / x = 7 / x) : x = answer(2) := by
  from_input MiniF2FInput.Valid.mathd_algebra_251

theorem mathd_numbertheory_84 : Int.floor ((9 : ℝ) / 160 * 100) = answer(5) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_84

theorem mathd_numbertheory_412 (x y : ℕ) (h₀ : x % 19 = 4) (h₁ : y % 19 = 7) :
    (x + 1) ^ 2 * (y + 5) ^ 3 % 19 = answer(13) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_412

theorem mathd_algebra_181 (n : ℝ) (h₀ : n ≠ 3) (h₁ : (n + 5) / (n - 3) = 2) : n = answer(11) := by
  from_input MiniF2FInput.Valid.mathd_algebra_181

theorem amc12a_2016_p3 (f : ℝ → ℝ → ℝ)
    (h₀ : ∀ x, ∀ y ≠ 0, f x y = x - y * Int.floor (x / y)) :
    f (3 / 8) (-(2 / 5)) = answer(-(1 / 40)) := by
  from_input MiniF2FInput.Valid.amc12a_2016_p3

theorem mathd_algebra_247 (t s : ℝ) (n : ℤ) (h₀ : t = 2 * s - s ^ 2) (h₁ : s = n ^ 2 - 2 ^ n + 1)
    (h₂ : n = 3) : t = answer(0) := by
  from_input MiniF2FInput.Valid.mathd_algebra_247

theorem algebra_sqineq_2unitcircatblt1 (a b : ℝ) (h₀ : a ^ 2 + b ^ 2 = 2) : a * b ≤ 1 := by
  from_input MiniF2FInput.Valid.algebra_sqineq_2unitcircatblt1

theorem mathd_numbertheory_629 : IsLeast {t : ℕ | 0 < t ∧ Nat.lcm 12 t ^ 3 = (12 * t) ^ 2} answer(18) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_629

theorem amc12a_2017_p2 (x y : ℝ) (h₀ : x ≠ 0) (h₁ : y ≠ 0) (h₂ : x + y = 4 * (x * y)) :
    1 / x + 1 / y = answer(4) := by
  from_input MiniF2FInput.Valid.amc12a_2017_p2

theorem algebra_amgm_sumasqdivbsqgeqsumbdiva (a b c : ℝ) (h₀ : 0 < a ∧ 0 < b ∧ 0 < c) :
    a ^ 2 / b ^ 2 + b ^ 2 / c ^ 2 + c ^ 2 / a ^ 2 ≥ b / a + c / b + a / c := by
  from_input MiniF2FInput.Valid.algebra_amgm_sumasqdivbsqgeqsumbdiva

theorem mathd_numbertheory_202 : (19 ^ 19 + 99 ^ 99) % 10 = answer(8) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_202

theorem mathd_numbertheory_202.variants.digits :
    (Nat.digits 10 (19 ^ 19 + 99 ^ 99)).headI = answer(8) := by
  from_input MiniF2FInput.Valid.mathd_numbertheory_202.variants.digits

theorem imo_1979_p1 (p q : ℕ) (h₀ : 0 < q)
    (h₁ : ∑ k ∈ Finset.Icc (1 : ℕ) 1319, (-1) ^ (k + 1) * ((1 : ℝ) / k) = p / q) : 1979 ∣ p := by
  from_input MiniF2FInput.Valid.imo_1979_p1

theorem mathd_algebra_51 (a b : ℝ) (h₀ : 0 < a ∧ 0 < b) (h₁ : a + b = 35) (h₂ : a = 2 / 5 * b) :
    b - a = answer(15) := by
  from_input MiniF2FInput.Valid.mathd_algebra_51

theorem mathd_algebra_10 : abs ((120 : ℝ) / 100 * 30 - 130 / 100 * 20) = answer(10) := by
  from_input MiniF2FInput.Valid.mathd_algebra_10

end MiniF2F.Valid
