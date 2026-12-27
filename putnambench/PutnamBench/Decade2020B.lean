import Mathlib
import PutnamBench.Base

set_option autoImplicit false
set_option linter.unusedVariables false

-- Problems of PutnamBench (trishullab/PutnamBench, commit 5fb50bb, lean4/src), the 2020s, part B, written by make.py.
-- The axioms only give the theorems a type to be read, and stand for the answers the benchmark leaves
-- unknown; no problem is solved here.

namespace PutnamBench

section putnam_2020_b1
open Filter Topology Set
axiom putnam_2020_b1_solution : ℕ
axiom _root_.PutnamBenchInput.putnam_2020_b1
(d : ℕ → ℕ)
(S : ℤ)
(hd : d = fun n : ℕ => ∑ i : Fin (Nat.digits 2 n).length, (Nat.digits 2 n)[i]!)
(hS : S = ∑ k : Icc 1 2020, ((-1 : ℤ)^(d k))*(k : ℤ)^3)
: S % 2020 = putnam_2020_b1_solution
theorem putnam_2020_b1
(d : ℕ → ℕ)
(S : ℤ)
(hd : d = fun n : ℕ => ∑ i : Fin (Nat.digits 2 n).length, (Nat.digits 2 n)[i]!)
(hS : S = ∑ k : Icc 1 2020, ((-1 : ℤ)^(d k))*(k : ℤ)^3)
: S % 2020 = putnam_2020_b1_solution := by
  from_input PutnamBenchInput.putnam_2020_b1
end putnam_2020_b1

section putnam_2020_b4
open Filter Topology Set
axiom putnam_2020_b4_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_2020_b4
(V : ℕ → Set (ℕ → ℤ))
(q : ℕ → (ℕ → ℤ) → ℝ)
(M : ℕ → ℝ)
(hV : V = fun n ↦ ({s : ℕ → ℤ | s 0 = 0 ∧ (∀ j ≥ 2 * n, s j = 0) ∧ (∀ j ∈ Icc 1 (2 * n), |s j - s (j - 1)| = 1)}))
(hq : q = fun n s ↦ 1 + ∑ j ∈ Finset.Icc 1 (2 * n - 1), 3 ^ (s j))
(hM : M = fun n ↦ (∑' v : V n, 1 / (q n v)) / (V n).ncard)
: (M 2020 = putnam_2020_b4_solution)
theorem putnam_2020_b4
(V : ℕ → Set (ℕ → ℤ))
(q : ℕ → (ℕ → ℤ) → ℝ)
(M : ℕ → ℝ)
(hV : V = fun n ↦ ({s : ℕ → ℤ | s 0 = 0 ∧ (∀ j ≥ 2 * n, s j = 0) ∧ (∀ j ∈ Icc 1 (2 * n), |s j - s (j - 1)| = 1)}))
(hq : q = fun n s ↦ 1 + ∑ j ∈ Finset.Icc 1 (2 * n - 1), 3 ^ (s j))
(hM : M = fun n ↦ (∑' v : V n, 1 / (q n v)) / (V n).ncard)
: (M 2020 = putnam_2020_b4_solution) := by
  from_input PutnamBenchInput.putnam_2020_b4
end putnam_2020_b4

section putnam_2020_b5
open Filter Topology Set
axiom _root_.PutnamBenchInput.putnam_2020_b5
(z : Fin 4 → ℂ)
(hzle1 : ∀ n, ‖z n‖ = 1)
(hzne1 : ∀ n, z n ≠ 1)
: 3 - z 0 - z 1 - z 2 - z 3 + (z 0) * (z 1) * (z 2) * (z 3) ≠ 0
theorem putnam_2020_b5
(z : Fin 4 → ℂ)
(hzle1 : ∀ n, ‖z n‖ = 1)
(hzne1 : ∀ n, z n ≠ 1)
: 3 - z 0 - z 1 - z 2 - z 3 + (z 0) * (z 1) * (z 2) * (z 3) ≠ 0 := by
  from_input PutnamBenchInput.putnam_2020_b5
end putnam_2020_b5

section putnam_2020_b6
open Filter Topology Set
axiom _root_.PutnamBenchInput.putnam_2020_b6
(n : ℕ)
(npos : n > 0)
: ∑ k ∈ Finset.Icc 1 n, ((-1) ^ Int.floor (k * (Real.sqrt 2 - 1)) : ℝ) ≥ 0
theorem putnam_2020_b6
(n : ℕ)
(npos : n > 0)
: ∑ k ∈ Finset.Icc 1 n, ((-1) ^ Int.floor (k * (Real.sqrt 2 - 1)) : ℝ) ≥ 0 := by
  from_input PutnamBenchInput.putnam_2020_b6
end putnam_2020_b6

section putnam_2021_b2
open Filter Topology
axiom putnam_2021_b2_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_2021_b2 :
    IsGreatest
      {S | ∃ a : ℕ+ → ℝ, (∑' k, a k = 1) ∧ (∀ k, 0 ≤ a k) ∧
        S = ∑' n : ℕ+, n / 2 ^ (n : ℕ) * (∏ k ∈ Finset.Icc 1 n, a k) ^ (1 / n : ℝ)}
      putnam_2021_b2_solution
theorem putnam_2021_b2 :
    IsGreatest
      {S | ∃ a : ℕ+ → ℝ, (∑' k, a k = 1) ∧ (∀ k, 0 ≤ a k) ∧
        S = ∑' n : ℕ+, n / 2 ^ (n : ℕ) * (∏ k ∈ Finset.Icc 1 n, a k) ^ (1 / n : ℝ)}
      putnam_2021_b2_solution := by
  from_input PutnamBenchInput.putnam_2021_b2
end putnam_2021_b2

section putnam_2021_b3
open Filter Topology Metric
axiom putnam_2021_b3_solution : Prop
axiom _root_.PutnamBenchInput.putnam_2021_b3
  (rho : ((EuclideanSpace ℝ (Fin 2)) → ℝ) → (EuclideanSpace ℝ (Fin 2)) → ℝ)
  (rho_def : ∀ (h : (EuclideanSpace ℝ (Fin 2)) → ℝ) (p : EuclideanSpace ℝ (Fin 2)),
    rho h p = (p 1) *
      deriv (fun x' : ℝ => h !₂[x', p 1]) (p 0)
      - (p 0) * deriv (fun y' : ℝ => h !₂[p 0, y']) (p 1)) :
  (∀ h : (EuclideanSpace ℝ (Fin 2)) → ℝ, ContDiff ℝ 2 h →
    (∀ d > 0, ∀ r > 0, d > r → (∃ c : EuclideanSpace ℝ (Fin 2), dist c 0 = d ∧ (∫ p in (ball c r), rho h p) = 0)))
  ↔ putnam_2021_b3_solution
theorem putnam_2021_b3
  (rho : ((EuclideanSpace ℝ (Fin 2)) → ℝ) → (EuclideanSpace ℝ (Fin 2)) → ℝ)
  (rho_def : ∀ (h : (EuclideanSpace ℝ (Fin 2)) → ℝ) (p : EuclideanSpace ℝ (Fin 2)),
    rho h p = (p 1) *
      deriv (fun x' : ℝ => h !₂[x', p 1]) (p 0)
      - (p 0) * deriv (fun y' : ℝ => h !₂[p 0, y']) (p 1)) :
  (∀ h : (EuclideanSpace ℝ (Fin 2)) → ℝ, ContDiff ℝ 2 h →
    (∀ d > 0, ∀ r > 0, d > r → (∃ c : EuclideanSpace ℝ (Fin 2), dist c 0 = d ∧ (∫ p in (ball c r), rho h p) = 0)))
  ↔ putnam_2021_b3_solution := by
  from_input PutnamBenchInput.putnam_2021_b3
end putnam_2021_b3

section putnam_2021_b4
open Filter Topology
axiom _root_.PutnamBenchInput.putnam_2021_b4
(F : ℕ → ℕ)
(hF : ∀ n, F (n + 2) = F (n + 1) + F n)
(F01 : F 0 = 0 ∧ F 1 = 1)
: ∀ m, m > 2 → (∃ p, (∏ k : Set.Icc 1 (F m - 1),  (k.1 ^ k.1)) % F m = F p)
theorem putnam_2021_b4
(F : ℕ → ℕ)
(hF : ∀ n, F (n + 2) = F (n + 1) + F n)
(F01 : F 0 = 0 ∧ F 1 = 1)
: ∀ m, m > 2 → (∃ p, (∏ k : Set.Icc 1 (F m - 1),  (k.1 ^ k.1)) % F m = F p) := by
  from_input PutnamBenchInput.putnam_2021_b4
end putnam_2021_b4

section putnam_2021_b5
open Filter Topology
axiom _root_.PutnamBenchInput.putnam_2021_b5
(n : ℕ)
(npos : n ≥ 1)
(veryodd : Matrix (Fin n) (Fin n) ℤ → Prop)
(hveryodd : ∀ A, veryodd A ↔ ∀ m ∈ Set.Icc 1 n, ∀ reind : Fin m → Fin n, Function.Injective reind → Odd (A.submatrix reind reind).det)
: ∀ A, veryodd A → (∀ k ≥ 1, veryodd (A ^ k))
theorem putnam_2021_b5
(n : ℕ)
(npos : n ≥ 1)
(veryodd : Matrix (Fin n) (Fin n) ℤ → Prop)
(hveryodd : ∀ A, veryodd A ↔ ∀ m ∈ Set.Icc 1 n, ∀ reind : Fin m → Fin n, Function.Injective reind → Odd (A.submatrix reind reind).det)
: ∀ A, veryodd A → (∀ k ≥ 1, veryodd (A ^ k)) := by
  from_input PutnamBenchInput.putnam_2021_b5
end putnam_2021_b5

section putnam_2022_b1
open Polynomial
axiom _root_.PutnamBenchInput.putnam_2022_b1
    (P : Polynomial ℤ)
    (b : ℕ → ℝ)
    (Pconst : P.coeff 0 = 0)
    (Podd : Odd (P.coeff 1))
    (hB : ∀ x : ℝ, HasSum (fun i => b i * x ^ i) (Real.exp (aeval x P))) :
    ∀ k : ℕ, b k ≠ 0
theorem putnam_2022_b1
    (P : Polynomial ℤ)
    (b : ℕ → ℝ)
    (Pconst : P.coeff 0 = 0)
    (Podd : Odd (P.coeff 1))
    (hB : ∀ x : ℝ, HasSum (fun i => b i * x ^ i) (Real.exp (aeval x P))) :
    ∀ k : ℕ, b k ≠ 0 := by
  from_input PutnamBenchInput.putnam_2022_b1
end putnam_2022_b1

section putnam_2022_b2
open Polynomial
axiom putnam_2022_b2_solution : Set ℕ
axiom _root_.PutnamBenchInput.putnam_2022_b2
  (n : ℕ)
  (P : Finset (Fin 3 → ℝ) → Prop)
  (P_def : ∀ S : Finset (Fin 3 → ℝ), P S ↔ (S = {u : Fin 3 → ℝ | ∃ v w : S, u = crossProduct v w})) :
  (0 < n ∧ ∃ S : Finset (Fin 3 → ℝ), S.card = n ∧ P S) ↔ n ∈ putnam_2022_b2_solution
theorem putnam_2022_b2
  (n : ℕ)
  (P : Finset (Fin 3 → ℝ) → Prop)
  (P_def : ∀ S : Finset (Fin 3 → ℝ), P S ↔ (S = {u : Fin 3 → ℝ | ∃ v w : S, u = crossProduct v w})) :
  (0 < n ∧ ∃ S : Finset (Fin 3 → ℝ), S.card = n ∧ P S) ↔ n ∈ putnam_2022_b2_solution := by
  from_input PutnamBenchInput.putnam_2022_b2
end putnam_2022_b2

section putnam_2022_b3
open Polynomial
axiom putnam_2022_b3_solution : Prop
axiom _root_.PutnamBenchInput.putnam_2022_b3
  (recolor : (ℝ → Prop) → (ℝ → Prop))
  (hrecolor : ∀ isred d, recolor isred d ↔ ∃ p q : ℝ, p > 0 ∧ q > 0 ∧ p < q ∧ isred p = isred q ∧ q - p = d) :
  (∀ isred, (∃ k, ∀ p > 0, (recolor^[k] isred) p)) ↔ putnam_2022_b3_solution
theorem putnam_2022_b3
  (recolor : (ℝ → Prop) → (ℝ → Prop))
  (hrecolor : ∀ isred d, recolor isred d ↔ ∃ p q : ℝ, p > 0 ∧ q > 0 ∧ p < q ∧ isred p = isred q ∧ q - p = d) :
  (∀ isred, (∃ k, ∀ p > 0, (recolor^[k] isred) p)) ↔ putnam_2022_b3_solution := by
  from_input PutnamBenchInput.putnam_2022_b3
end putnam_2022_b3

section putnam_2022_b4
open Polynomial
axiom putnam_2022_b4_solution : Set ℕ
axiom _root_.PutnamBenchInput.putnam_2022_b4
  (n : ℕ)
  (hn : n ≥ 4)
  (ap3 : ℝ → ℝ → ℝ → Prop)
  (xprog : (ℕ → ℝ) → Prop)
  (hap3 : ∀ x0 x1 x2, ap3 x0 x1 x2 ↔ ∀ o0 o1 o2 : ℝ, (o0 < o1 ∧ o1 < o2 ∧ ({o0, o1, o2} : Set ℝ) = {x0, x1, x2}) → (o1 - o0 = o2 - o1))
  (hxprog : ∀ x, xprog x ↔
    ((∀ i j : Fin n, i.1 ≠ j.1 → x i.1 ≠ x j.1) ∧ (∀ i : Fin n, ap3 (x i.1) (x ((i.1 + 1) % n)) (x ((i.1 + 2) % n))))) :
  (∃ x, xprog x) ↔ n ∈ putnam_2022_b4_solution
theorem putnam_2022_b4
  (n : ℕ)
  (hn : n ≥ 4)
  (ap3 : ℝ → ℝ → ℝ → Prop)
  (xprog : (ℕ → ℝ) → Prop)
  (hap3 : ∀ x0 x1 x2, ap3 x0 x1 x2 ↔ ∀ o0 o1 o2 : ℝ, (o0 < o1 ∧ o1 < o2 ∧ ({o0, o1, o2} : Set ℝ) = {x0, x1, x2}) → (o1 - o0 = o2 - o1))
  (hxprog : ∀ x, xprog x ↔
    ((∀ i j : Fin n, i.1 ≠ j.1 → x i.1 ≠ x j.1) ∧ (∀ i : Fin n, ap3 (x i.1) (x ((i.1 + 1) % n)) (x ((i.1 + 2) % n))))) :
  (∃ x, xprog x) ↔ n ∈ putnam_2022_b4_solution := by
  from_input PutnamBenchInput.putnam_2022_b4
end putnam_2022_b4

section putnam_2022_b5
open Polynomial
axiom putnam_2022_b5_solution : Set ℝ
axiom _root_.PutnamBenchInput.putnam_2022_b5
(p : ℝ)
(Xset : (n : ℕ) → Set (Fin n → ℤ))
(Xprob : (n : ℕ) → (Fin n → ℤ) → ℝ)
(P : (n : ℕ) → ℤ → (Fin n → ℤ) → ℝ)
(hXset : ∀ n > 0, Xset n = {X : Fin n → ℤ | ∀ i : Fin n, X i = 1 ∨ X i = -1 ∨ X i = 0})
(hXprob : ∀ n > 0, ∀ X : Fin n → ℤ, Xprob n X = ∏ i : Fin n, if (X i = 1 ∨ X i = -1) then p else (1 - 2 * p))
(hP : ∀ n > 0, ∀ (b : ℤ) (a : Fin n → ℤ), P n b a = ∑' X : {X' ∈ Xset n | (∑ i : Fin n, a i * X' i) = b}, Xprob n X)
: (0 ≤ p ∧ p ≤ 1 / 2 ∧ (∀ n > 0, ∀ (b : ℤ) (a : Fin n → ℤ), P n 0 a ≥ P n b a)) ↔ p ∈ putnam_2022_b5_solution
theorem putnam_2022_b5
(p : ℝ)
(Xset : (n : ℕ) → Set (Fin n → ℤ))
(Xprob : (n : ℕ) → (Fin n → ℤ) → ℝ)
(P : (n : ℕ) → ℤ → (Fin n → ℤ) → ℝ)
(hXset : ∀ n > 0, Xset n = {X : Fin n → ℤ | ∀ i : Fin n, X i = 1 ∨ X i = -1 ∨ X i = 0})
(hXprob : ∀ n > 0, ∀ X : Fin n → ℤ, Xprob n X = ∏ i : Fin n, if (X i = 1 ∨ X i = -1) then p else (1 - 2 * p))
(hP : ∀ n > 0, ∀ (b : ℤ) (a : Fin n → ℤ), P n b a = ∑' X : {X' ∈ Xset n | (∑ i : Fin n, a i * X' i) = b}, Xprob n X)
: (0 ≤ p ∧ p ≤ 1 / 2 ∧ (∀ n > 0, ∀ (b : ℤ) (a : Fin n → ℤ), P n 0 a ≥ P n b a)) ↔ p ∈ putnam_2022_b5_solution := by
  from_input PutnamBenchInput.putnam_2022_b5
end putnam_2022_b5

section putnam_2022_b6
open Polynomial
axiom putnam_2022_b6_solution : Set (Set.Ioi (0 : ℝ) → Set.Ioi (0 : ℝ))
axiom _root_.PutnamBenchInput.putnam_2022_b6
  (f : Set.Ioi (0 : ℝ) → Set.Ioi (0 : ℝ))
  (hf : Continuous f) :
  (∃ fr : ℝ → ℝ, (∀ x : Set.Ioi (0 : ℝ), fr x = f x) ∧ (∀ x y : Set.Ioi (0 : ℝ), fr (x * fr y) + fr (y * fr x) = 1 + fr (x + y)))
  ↔ f ∈ putnam_2022_b6_solution
theorem putnam_2022_b6
  (f : Set.Ioi (0 : ℝ) → Set.Ioi (0 : ℝ))
  (hf : Continuous f) :
  (∃ fr : ℝ → ℝ, (∀ x : Set.Ioi (0 : ℝ), fr x = f x) ∧ (∀ x y : Set.Ioi (0 : ℝ), fr (x * fr y) + fr (y * fr x) = 1 + fr (x + y)))
  ↔ f ∈ putnam_2022_b6_solution := by
  from_input PutnamBenchInput.putnam_2022_b6
end putnam_2022_b6

section putnam_2023_b1
open Nat
axiom putnam_2023_b1_solution : ℕ → ℕ → ℕ
axiom _root_.PutnamBenchInput.putnam_2023_b1
(m n : ℕ)
(initcoins : ℕ → ℕ → Bool)
(hinitcoins : initcoins = (fun i j : ℕ => (i ≤ m - 2 ∧ j ≤ n - 2 : Bool)))
(IsLegalMove : (ℕ → ℕ → Bool) → (ℕ → ℕ → Bool) → Prop)
(IsLegalMove_def : ∀ coins1 coins2,
  IsLegalMove coins1 coins2 ↔
    ∃ i j, i < m - 1 ∧ j < n - 1 ∧
      coins1 i j ∧ !coins1 (i + 1) j ∧ !coins1 i (j + 1) ∧ !coins1 (i + 1) (j + 1) ∧
      !coins2 i j ∧ !coins2 (i + 1) j ∧ !coins2 i (j + 1) ∧ coins2 (i + 1) (j + 1) ∧
      (∀ i' j', ((i', j') ≠ (i, j) ∧ (i', j') ≠ (i + 1, j) ∧ (i', j') ≠ (i, j + 1) ∧ (i', j') ≠ (i + 1, j + 1))
        → coins1 i' j' = coins2 i' j'))
(IsLegalSeq : List (ℕ → ℕ → Bool) → Prop)
(IsLegalSeq_def : ∀ seq, IsLegalSeq seq ↔ seq.length ≥ 1 ∧ seq[0]! = initcoins ∧ (∀ i < seq.length - 1, IsLegalMove seq[i]! seq[i + 1]!))
(mnpos : 1 < m ∧ 1 < n)
: {config : ℕ → ℕ → Bool | ∃ seq : List (ℕ → ℕ → Bool), IsLegalSeq seq ∧ config = seq.getLast!}.encard = putnam_2023_b1_solution m n
theorem putnam_2023_b1
(m n : ℕ)
(initcoins : ℕ → ℕ → Bool)
(hinitcoins : initcoins = (fun i j : ℕ => (i ≤ m - 2 ∧ j ≤ n - 2 : Bool)))
(IsLegalMove : (ℕ → ℕ → Bool) → (ℕ → ℕ → Bool) → Prop)
(IsLegalMove_def : ∀ coins1 coins2,
  IsLegalMove coins1 coins2 ↔
    ∃ i j, i < m - 1 ∧ j < n - 1 ∧
      coins1 i j ∧ !coins1 (i + 1) j ∧ !coins1 i (j + 1) ∧ !coins1 (i + 1) (j + 1) ∧
      !coins2 i j ∧ !coins2 (i + 1) j ∧ !coins2 i (j + 1) ∧ coins2 (i + 1) (j + 1) ∧
      (∀ i' j', ((i', j') ≠ (i, j) ∧ (i', j') ≠ (i + 1, j) ∧ (i', j') ≠ (i, j + 1) ∧ (i', j') ≠ (i + 1, j + 1))
        → coins1 i' j' = coins2 i' j'))
(IsLegalSeq : List (ℕ → ℕ → Bool) → Prop)
(IsLegalSeq_def : ∀ seq, IsLegalSeq seq ↔ seq.length ≥ 1 ∧ seq[0]! = initcoins ∧ (∀ i < seq.length - 1, IsLegalMove seq[i]! seq[i + 1]!))
(mnpos : 1 < m ∧ 1 < n)
: {config : ℕ → ℕ → Bool | ∃ seq : List (ℕ → ℕ → Bool), IsLegalSeq seq ∧ config = seq.getLast!}.encard = putnam_2023_b1_solution m n := by
  from_input PutnamBenchInput.putnam_2023_b1
end putnam_2023_b1

section putnam_2023_b2
open Nat
axiom putnam_2023_b2_solution : ℕ
axiom _root_.PutnamBenchInput.putnam_2023_b2
: sInf {(digits 2 (2023*n)).sum | n > 0} = putnam_2023_b2_solution
theorem putnam_2023_b2
: sInf {(digits 2 (2023*n)).sum | n > 0} = putnam_2023_b2_solution := by
  from_input PutnamBenchInput.putnam_2023_b2
end putnam_2023_b2

section putnam_2023_b3
open ProbabilityTheory Set
axiom putnam_2023_b3_solution : ℕ → ℝ
axiom _root_.PutnamBenchInput.putnam_2023_b3
    (IsZigZag : {k : ℕ} → (Fin k → ℝ) → Prop)
    (IsZigZag_def : ∀ (k : ℕ) [NeZero k] (y : Fin k → ℝ),
      IsZigZag y ↔ k = 1 ∨ ((∀ i : Fin k, i + 1 < k → y (i + 1) ≠ y i)) ∧
        (∀ i : Fin k, i + 2 < k → (y (i + 2) < y (i + 1) ↔ y i < y (i + 1))))
    (n : ℕ)
    (hn : 2 ≤ n)
    (a : (Fin n → Icc (0 : ℝ) 1) → ℕ)
    (ha : ∀ x, IsGreatest {k | ∃ i : Fin k ↪o Fin n, IsZigZag ((↑) ∘ x ∘ i)} (a x)) :
    𝔼[(↑) ∘ a] = putnam_2023_b3_solution n
theorem putnam_2023_b3
    (IsZigZag : {k : ℕ} → (Fin k → ℝ) → Prop)
    (IsZigZag_def : ∀ (k : ℕ) [NeZero k] (y : Fin k → ℝ),
      IsZigZag y ↔ k = 1 ∨ ((∀ i : Fin k, i + 1 < k → y (i + 1) ≠ y i)) ∧
        (∀ i : Fin k, i + 2 < k → (y (i + 2) < y (i + 1) ↔ y i < y (i + 1))))
    (n : ℕ)
    (hn : 2 ≤ n)
    (a : (Fin n → Icc (0 : ℝ) 1) → ℕ)
    (ha : ∀ x, IsGreatest {k | ∃ i : Fin k ↪o Fin n, IsZigZag ((↑) ∘ x ∘ i)} (a x)) :
    𝔼[(↑) ∘ a] = putnam_2023_b3_solution n := by
  from_input PutnamBenchInput.putnam_2023_b3
end putnam_2023_b3

section putnam_2023_b4
open Nat Topology Filter
axiom putnam_2023_b4_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_2023_b4
    (tne : ℕ → (ℕ → ℝ) → Set ℝ)
    (htne : ∀ n ts, tne n ts = {t | t > ts 0 ∧ ∀ i : Fin n, t ≠ ts (i.1 + 1)}) :
    IsLeast
    {(T : ℝ) | 0 ≤ T ∧ ∃ (n : ℕ) (ts : ℕ → ℝ) (f : ℝ → ℝ),
      (∀ k : Fin n, ts (k.1 + 1) ≥ ts k.1 + 1) ∧
      ContinuousOn f (Set.Ici (ts 0)) ∧
      ContDiffOn ℝ 1 f (tne n ts) ∧
      DifferentiableOn ℝ (derivWithin f (tne n ts)) (tne n ts) ∧
      f (ts 0) = 0.5 ∧
      (∀ k : Fin (n + 1),
        Tendsto (derivWithin f (tne n ts)) (𝓝[>] (ts k.1)) (𝓝 0)) ∧
      (∀ k : Fin n,
        ∀ t ∈ Set.Ioo (ts k.1) (ts (k.1 + 1)),
          iteratedDerivWithin 2 f (tne n ts) t = k.1 + 1) ∧
      (∀ t > ts n,
        iteratedDerivWithin 2 f (tne n ts) t = n + 1) ∧
      f (ts 0 + T) = 2023}
    putnam_2023_b4_solution
theorem putnam_2023_b4
    (tne : ℕ → (ℕ → ℝ) → Set ℝ)
    (htne : ∀ n ts, tne n ts = {t | t > ts 0 ∧ ∀ i : Fin n, t ≠ ts (i.1 + 1)}) :
    IsLeast
    {(T : ℝ) | 0 ≤ T ∧ ∃ (n : ℕ) (ts : ℕ → ℝ) (f : ℝ → ℝ),
      (∀ k : Fin n, ts (k.1 + 1) ≥ ts k.1 + 1) ∧
      ContinuousOn f (Set.Ici (ts 0)) ∧
      ContDiffOn ℝ 1 f (tne n ts) ∧
      DifferentiableOn ℝ (derivWithin f (tne n ts)) (tne n ts) ∧
      f (ts 0) = 0.5 ∧
      (∀ k : Fin (n + 1),
        Tendsto (derivWithin f (tne n ts)) (𝓝[>] (ts k.1)) (𝓝 0)) ∧
      (∀ k : Fin n,
        ∀ t ∈ Set.Ioo (ts k.1) (ts (k.1 + 1)),
          iteratedDerivWithin 2 f (tne n ts) t = k.1 + 1) ∧
      (∀ t > ts n,
        iteratedDerivWithin 2 f (tne n ts) t = n + 1) ∧
      f (ts 0 + T) = 2023}
    putnam_2023_b4_solution := by
  from_input PutnamBenchInput.putnam_2023_b4
end putnam_2023_b4

section putnam_2023_b5
open Nat Topology Filter
axiom putnam_2023_b5_solution : Set ℕ
axiom _root_.PutnamBenchInput.putnam_2023_b5
  (n : ℕ) :
  n ∈ putnam_2023_b5_solution ↔
    0 < n ∧
    (∀ m : ℤ, IsRelPrime m n → ∃ p : Equiv.Perm (Fin n),
      ∀ k : Fin n, (p (p k)).1 + 1 ≡ m * (k.1 + 1) [ZMOD n])
theorem putnam_2023_b5
  (n : ℕ) :
  n ∈ putnam_2023_b5_solution ↔
    0 < n ∧
    (∀ m : ℤ, IsRelPrime m n → ∃ p : Equiv.Perm (Fin n),
      ∀ k : Fin n, (p (p k)).1 + 1 ≡ m * (k.1 + 1) [ZMOD n]) := by
  from_input PutnamBenchInput.putnam_2023_b5
end putnam_2023_b5

section putnam_2023_b6
open Nat Topology Filter
axiom putnam_2023_b6_solution : ℕ → ℤ
axiom _root_.PutnamBenchInput.putnam_2023_b6
(n : ℕ)
(S : Matrix (Fin n) (Fin n) ℤ)
(npos : n > 0)
(hS : ∀ i j : Fin n, S i j = ∑' a : ℕ, ∑' b : ℕ, if a * (i.1 + 1) + b * (j.1 + 1) = (n : ℤ) then 1 else 0)
: S.det = putnam_2023_b6_solution n
theorem putnam_2023_b6
(n : ℕ)
(S : Matrix (Fin n) (Fin n) ℤ)
(npos : n > 0)
(hS : ∀ i j : Fin n, S i j = ∑' a : ℕ, ∑' b : ℕ, if a * (i.1 + 1) + b * (j.1 + 1) = (n : ℤ) then 1 else 0)
: S.det = putnam_2023_b6_solution n := by
  from_input PutnamBenchInput.putnam_2023_b6
end putnam_2023_b6

section putnam_2024_b1
axiom putnam_2024_b1_solution : Set (ℕ × ℕ)
axiom _root_.PutnamBenchInput.putnam_2024_b1
    (grid : (n : ℕ) → ℕ → Fin n → Fin n → ℤ)
    (grid_def : ∀ n k i j, grid n k i j = i.succ + j.succ - k)
    (valid : ℕ → ℕ → Prop)
    (valid_def : ∀ n k, valid n k ↔ 0 < n ∧ 0 < k ∧
      ∃ (f : Fin n → Fin n), f.Injective ∧
        Set.range (fun i => grid n k i (f i)) = Set.Icc (1 : ℤ) n) :
    { (n, k) | valid n k } = putnam_2024_b1_solution
theorem putnam_2024_b1
    (grid : (n : ℕ) → ℕ → Fin n → Fin n → ℤ)
    (grid_def : ∀ n k i j, grid n k i j = i.succ + j.succ - k)
    (valid : ℕ → ℕ → Prop)
    (valid_def : ∀ n k, valid n k ↔ 0 < n ∧ 0 < k ∧
      ∃ (f : Fin n → Fin n), f.Injective ∧
        Set.range (fun i => grid n k i (f i)) = Set.Icc (1 : ℤ) n) :
    { (n, k) | valid n k } = putnam_2024_b1_solution := by
  from_input PutnamBenchInput.putnam_2024_b1
end putnam_2024_b1

section putnam_2024_b3
axiom _root_.PutnamBenchInput.putnam_2024_b3
    (r : ℕ+ → ℝ)
    (r_def : StrictMono r ∧
      (∀ x ∈ Set.Ioo 0 (r 1), Real.tan x ≠ x) ∧ ∀ n,
        0 < r n ∧
        Real.tan (r n) = r n ∧
        ∀ x, x ∈ Set.Ioo (r n) (r (n + 1)) → Real.tan x ≠ x)
    (n : ℕ+) :
    r (n + 1) - r n - Real.pi ∈ Set.Ioo (0 : ℝ) (1 / ((n ^ 2 + n) * Real.pi))
theorem putnam_2024_b3
    (r : ℕ+ → ℝ)
    (r_def : StrictMono r ∧
      (∀ x ∈ Set.Ioo 0 (r 1), Real.tan x ≠ x) ∧ ∀ n,
        0 < r n ∧
        Real.tan (r n) = r n ∧
        ∀ x, x ∈ Set.Ioo (r n) (r (n + 1)) → Real.tan x ≠ x)
    (n : ℕ+) :
    r (n + 1) - r n - Real.pi ∈ Set.Ioo (0 : ℝ) (1 / ((n ^ 2 + n) * Real.pi)) := by
  from_input PutnamBenchInput.putnam_2024_b3
end putnam_2024_b3

section putnam_2024_b4
open MeasureTheory
open scoped ProbabilityTheory
open scoped Topology
open scoped Real
axiom putnam_2024_b4_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_2024_b4
    {Ω : Type*}
    [MeasureSpace Ω]
    [IsProbabilityMeasure (ℙ : Measure Ω)]
    (m a : ℕ → ℕ → Ω → ℤ)
    (h₀ : ∀ n > 0, a n 0 = 1)
    (h₁ : ∀ n k, 0 < n → pdf.IsUniform (m n k) (Set.Icc 1 n) ℙ (ProbabilityTheory.uniformOn <| Set.Icc 1 n))
    (h₂ : ∀ n k ω, 0 < n →
      a n (k + 1) ω =
        if m n k ω > a n k ω then
          a n k ω + 1
        else if m n k ω = a n k ω then
          a n k ω
        else
          a n k ω - 1)
    (h₃ : ProbabilityTheory.iIndepFun m.uncurry ℙ) :
    Filter.Tendsto (fun n => (∫ ω, a n n ω : ℝ) / n) Filter.atTop (𝓝 putnam_2024_b4_solution)
theorem putnam_2024_b4
    {Ω : Type*}
    [MeasureSpace Ω]
    [IsProbabilityMeasure (ℙ : Measure Ω)]
    (m a : ℕ → ℕ → Ω → ℤ)
    (h₀ : ∀ n > 0, a n 0 = 1)
    (h₁ : ∀ n k, 0 < n → pdf.IsUniform (m n k) (Set.Icc 1 n) ℙ (ProbabilityTheory.uniformOn <| Set.Icc 1 n))
    (h₂ : ∀ n k ω, 0 < n →
      a n (k + 1) ω =
        if m n k ω > a n k ω then
          a n k ω + 1
        else if m n k ω = a n k ω then
          a n k ω
        else
          a n k ω - 1)
    (h₃ : ProbabilityTheory.iIndepFun m.uncurry ℙ) :
    Filter.Tendsto (fun n => (∫ ω, a n n ω : ℝ) / n) Filter.atTop (𝓝 putnam_2024_b4_solution) := by
  from_input PutnamBenchInput.putnam_2024_b4
end putnam_2024_b4

section putnam_2024_b5
open Polynomial
axiom _root_.PutnamBenchInput.putnam_2024_b5
    (IsQualifyingSeq : {q : ℕ} → (Fin q → ℕ) → ℕ → Prop)
    (IsQualifyingSeq_def : ∀ q w z, ∀ [NeZero q],
      IsQualifyingSeq w z ↔ Monotone w ∧ 1 ≤ w 0 ∧ w (-1 : Fin q) ≤ z)
    (k m : ℕ) [NeZero k] [NeZero m]
    (f : ℕ → ℕ)
    (f_def : ∀ n,
      f n = {(x, y, z) : (Fin k → ℕ) × (Fin m → ℕ) × ℕ |
        IsQualifyingSeq x z ∧ IsQualifyingSeq y z ∧ z ≤ n}.ncard) :
    ∃ P : ℚ[X],
      (∀ n > 0, f n = P.eval (n : ℚ)) ∧
      (∀ i, 0 ≤ P.coeff i)
theorem putnam_2024_b5
    (IsQualifyingSeq : {q : ℕ} → (Fin q → ℕ) → ℕ → Prop)
    (IsQualifyingSeq_def : ∀ q w z, ∀ [NeZero q],
      IsQualifyingSeq w z ↔ Monotone w ∧ 1 ≤ w 0 ∧ w (-1 : Fin q) ≤ z)
    (k m : ℕ) [NeZero k] [NeZero m]
    (f : ℕ → ℕ)
    (f_def : ∀ n,
      f n = {(x, y, z) : (Fin k → ℕ) × (Fin m → ℕ) × ℕ |
        IsQualifyingSeq x z ∧ IsQualifyingSeq y z ∧ z ≤ n}.ncard) :
    ∃ P : ℚ[X],
      (∀ n > 0, f n = P.eval (n : ℚ)) ∧
      (∀ i, 0 ≤ P.coeff i) := by
  from_input PutnamBenchInput.putnam_2024_b5
end putnam_2024_b5

section putnam_2024_b6
open scoped Real
open scoped Topology
axiom putnam_2024_b6_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_2024_b6
    (F : ℝ → ℝ → ℝ) (c : ℝ)
    (hF : ∀ a, ∀ x ∈ Set.Ico 0 1,
      HasSum (fun (n : ℕ) => (n+1)^a * rexp (2*(n+1)) * x^(n+1)^2) (F a x)) :
    ((∀ a < c, Filter.Tendsto (fun x => F a x * rexp (- 1 / (1-x))) (𝓝[<] 1) (𝓝 0)) ∧
    (∀ a > c, Filter.Tendsto (fun x => F a x * rexp (- 1 / (1-x))) (𝓝[<] 1) Filter.atTop))
    ↔ c = putnam_2024_b6_solution
theorem putnam_2024_b6
    (F : ℝ → ℝ → ℝ) (c : ℝ)
    (hF : ∀ a, ∀ x ∈ Set.Ico 0 1,
      HasSum (fun (n : ℕ) => (n+1)^a * rexp (2*(n+1)) * x^(n+1)^2) (F a x)) :
    ((∀ a < c, Filter.Tendsto (fun x => F a x * rexp (- 1 / (1-x))) (𝓝[<] 1) (𝓝 0)) ∧
    (∀ a > c, Filter.Tendsto (fun x => F a x * rexp (- 1 / (1-x))) (𝓝[<] 1) Filter.atTop))
    ↔ c = putnam_2024_b6_solution := by
  from_input PutnamBenchInput.putnam_2024_b6
end putnam_2024_b6

section putnam_2025_b1
open Affine EuclideanGeometry
axiom _root_.PutnamBenchInput.putnam_2025_b1
    (color : EuclideanSpace ℝ (Fin 2) → Bool)
    (h : ∀ (s : Simplex ℝ (EuclideanSpace ℝ (Fin 2)) 2),
      (∀ i j : Fin 3, color (s.points i) = color (s.points j)) →
      color s.circumcenter = color (s.points 0)) :
    ∃ c : Bool, ∀ P : EuclideanSpace ℝ (Fin 2), color P = c
theorem putnam_2025_b1
    (color : EuclideanSpace ℝ (Fin 2) → Bool)
    (h : ∀ (s : Simplex ℝ (EuclideanSpace ℝ (Fin 2)) 2),
      (∀ i j : Fin 3, color (s.points i) = color (s.points j)) →
      color s.circumcenter = color (s.points 0)) :
    ∃ c : Bool, ∀ P : EuclideanSpace ℝ (Fin 2), color P = c := by
  from_input PutnamBenchInput.putnam_2025_b1
end putnam_2025_b1

section putnam_2025_b2
open Set Real MeasureTheory Interval
axiom _root_.PutnamBenchInput.putnam_2025_b2
    (f : ℝ → ℝ)
    (hf_cont : ContinuousOn f (Icc 0 1))
    (hf_mono : StrictMonoOn f (Icc 0 1))
    (hf_nonneg : ∀ x ∈ Icc (0 : ℝ) 1, 0 ≤ f x) :
    (∫ x in (0:ℝ)..1, x * f x) / (∫ x in (0:ℝ)..1, f x) <
    (∫ x in (0:ℝ)..1, x * (f x) ^ 2) / (∫ x in (0:ℝ)..1, (f x) ^ 2)
theorem putnam_2025_b2
    (f : ℝ → ℝ)
    (hf_cont : ContinuousOn f (Icc 0 1))
    (hf_mono : StrictMonoOn f (Icc 0 1))
    (hf_nonneg : ∀ x ∈ Icc (0 : ℝ) 1, 0 ≤ f x) :
    (∫ x in (0:ℝ)..1, x * f x) / (∫ x in (0:ℝ)..1, f x) <
    (∫ x in (0:ℝ)..1, x * (f x) ^ 2) / (∫ x in (0:ℝ)..1, (f x) ^ 2) := by
  from_input PutnamBenchInput.putnam_2025_b2
end putnam_2025_b2

section putnam_2025_b3
open Finset
axiom putnam_2025_b3_solution : Prop
axiom _root_.PutnamBenchInput.putnam_2025_b3 :
    putnam_2025_b3_solution ↔
    ∀ S : Set ℕ,
      S.Nonempty →
      (∀ n ∈ S, 0 < n) →
      (∀ n ∈ S, ∀ d : ℕ, 0 < d → d ∣ (2025 ^ n - 15 ^ n) → d ∈ S) →
      S = {n : ℕ | 0 < n}
theorem putnam_2025_b3 :
    putnam_2025_b3_solution ↔
    ∀ S : Set ℕ,
      S.Nonempty →
      (∀ n ∈ S, 0 < n) →
      (∀ n ∈ S, ∀ d : ℕ, 0 < d → d ∣ (2025 ^ n - 15 ^ n) → d ∈ S) →
      S = {n : ℕ | 0 < n} := by
  from_input PutnamBenchInput.putnam_2025_b3
end putnam_2025_b3

section putnam_2025_b4
open BigOperators Finset Matrix
axiom _root_.PutnamBenchInput.putnam_2025_b4
    (m : ℕ)
    (A : Matrix (Fin (m + 2)) (Fin (m + 2)) ℕ)
    (ha : ∀ (i j : Fin (m + 2)), (i : ℕ) + (j : ℕ) ≤ m → A i j = 0)
    (hb : ∀ (i : Fin (m + 1)) (j : Fin (m + 2)),
      A (Fin.succ i) j = A (Fin.castSucc i) j ∨
      A (Fin.succ i) j = A (Fin.castSucc i) j + 1)
    (hc : ∀ (i : Fin (m + 2)) (j : Fin (m + 1)),
      A i (Fin.succ j) = A i (Fin.castSucc j) ∨
      A i (Fin.succ j) = A i (Fin.castSucc j) + 1)
    (S : ℕ)
    (hS : S = ∑ i : Fin (m + 2), ∑ j : Fin (m + 2), A i j)
    (N : ℕ)
    (hN : N = #{p : Fin (m + 2) × Fin (m + 2) | A p.1 p.2 ≠ 0}) :
    3 * S ≤ (m + 4) * N
theorem putnam_2025_b4
    (m : ℕ)
    (A : Matrix (Fin (m + 2)) (Fin (m + 2)) ℕ)
    (ha : ∀ (i j : Fin (m + 2)), (i : ℕ) + (j : ℕ) ≤ m → A i j = 0)
    (hb : ∀ (i : Fin (m + 1)) (j : Fin (m + 2)),
      A (Fin.succ i) j = A (Fin.castSucc i) j ∨
      A (Fin.succ i) j = A (Fin.castSucc i) j + 1)
    (hc : ∀ (i : Fin (m + 2)) (j : Fin (m + 1)),
      A i (Fin.succ j) = A i (Fin.castSucc j) ∨
      A i (Fin.succ j) = A i (Fin.castSucc j) + 1)
    (S : ℕ)
    (hS : S = ∑ i : Fin (m + 2), ∑ j : Fin (m + 2), A i j)
    (N : ℕ)
    (hN : N = #{p : Fin (m + 2) × Fin (m + 2) | A p.1 p.2 ≠ 0}) :
    3 * S ≤ (m + 4) * N := by
  from_input PutnamBenchInput.putnam_2025_b4
end putnam_2025_b4

section putnam_2025_b5
open Finset BigOperators
def modInv (p : ℕ) (k : ℕ) : ℕ := ZMod.val ((k : ZMod p)⁻¹)
def descentCount (p : ℕ) : ℕ :=
  #{k ∈ Finset.Icc 1 (p - 2) | modInv p (k + 1) < modInv p k}
axiom _root_.PutnamBenchInput.putnam_2025_b5
    (p : ℕ)
    (hp_prime : p.Prime)
    (hp_gt : 3 < p) :
    (p : ℚ) / 4 - 1 < descentCount p
theorem putnam_2025_b5
    (p : ℕ)
    (hp_prime : p.Prime)
    (hp_gt : 3 < p) :
    (p : ℚ) / 4 - 1 < descentCount p := by
  from_input PutnamBenchInput.putnam_2025_b5
end putnam_2025_b5

section putnam_2025_b6
open Real
axiom putnam_2025_b6_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_2025_b6 :
    IsGreatest
      {r : ℝ | ∃ g : ℕ → ℕ, (∀ n : ℕ, 0 < n → 0 < g n) ∧
        ∀ n : ℕ, 0 < n → ((g (g n) : ℝ) ^ r) ≤ (g (n + 1) : ℝ) - (g n : ℝ)}
      putnam_2025_b6_solution
theorem putnam_2025_b6 :
    IsGreatest
      {r : ℝ | ∃ g : ℕ → ℕ, (∀ n : ℕ, 0 < n → 0 < g n) ∧
        ∀ n : ℕ, 0 < n → ((g (g n) : ℝ) ^ r) ≤ (g (n + 1) : ℝ) - (g n : ℝ)}
      putnam_2025_b6_solution := by
  from_input PutnamBenchInput.putnam_2025_b6
end putnam_2025_b6

end PutnamBench
