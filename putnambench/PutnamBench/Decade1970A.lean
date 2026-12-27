import Mathlib
import PutnamBench.Base

set_option autoImplicit false
set_option linter.unusedVariables false

-- Problems of PutnamBench (trishullab/PutnamBench, commit 5fb50bb, lean4/src), the 1970s, part A, written by make.py.
-- The axioms only give the theorems a type to be read, and stand for the answers the benchmark leaves
-- unknown; no problem is solved here.

namespace PutnamBench

section putnam_1970_a1
open Metric Set EuclideanGeometry
axiom _root_.PutnamBenchInput.putnam_1970_a1
(a b : ℝ)
(ha : a > 0)
(hb : b > 0)
(f : ℝ → ℝ)
(f_def : f = fun x : ℝ => Real.exp (a*x) * Real.cos (b*x))
(p : ℕ → ℝ)
(hp : ∃ c : ℝ, c > 0 ∧ ∀ x ∈ ball 0 c, ∑' n : ℕ, (p n)*x^n = f x)
(S : Set ℕ)
(S_def : S = {n : ℕ | p n = 0})
: S = ∅ ∨ ¬Finite S
theorem putnam_1970_a1
(a b : ℝ)
(ha : a > 0)
(hb : b > 0)
(f : ℝ → ℝ)
(f_def : f = fun x : ℝ => Real.exp (a*x) * Real.cos (b*x))
(p : ℕ → ℝ)
(hp : ∃ c : ℝ, c > 0 ∧ ∀ x ∈ ball 0 c, ∑' n : ℕ, (p n)*x^n = f x)
(S : Set ℕ)
(S_def : S = {n : ℕ | p n = 0})
: S = ∅ ∨ ¬Finite S := by
  from_input PutnamBenchInput.putnam_1970_a1
end putnam_1970_a1

section putnam_1970_a2
open Metric Set EuclideanGeometry
axiom _root_.PutnamBenchInput.putnam_1970_a2
(A B C D E F G : ℝ)
(hle : B^2 - 4*A*C < 0)
: ∃ δ > 0, ¬∃ x y : ℝ, x^2 + y^2 ∈ Set.Ioo 0 (δ^2) ∧
A*x^2 + B*x*y + C*y^2 + D*x^3 + E*x^2*y + F*x*y^2 + G*y^3 = 0
theorem putnam_1970_a2
(A B C D E F G : ℝ)
(hle : B^2 - 4*A*C < 0)
: ∃ δ > 0, ¬∃ x y : ℝ, x^2 + y^2 ∈ Set.Ioo 0 (δ^2) ∧
A*x^2 + B*x*y + C*y^2 + D*x^3 + E*x^2*y + F*x*y^2 + G*y^3 = 0 := by
  from_input PutnamBenchInput.putnam_1970_a2
end putnam_1970_a2

section putnam_1970_a3
open Metric Set EuclideanGeometry
axiom putnam_1970_a3_solution : ℕ × ℕ
axiom _root_.PutnamBenchInput.putnam_1970_a3
(L : ℕ → ℕ)
(hL : ∀ n : ℕ, L n ≤ (Nat.digits 10 n).length ∧
(∀ k : ℕ, k < L n → (Nat.digits 10 n)[k]! = (Nat.digits 10 n)[0]!) ∧
(L n ≠ (Nat.digits 10 n).length → (Nat.digits 10 n)[L n]! ≠ (Nat.digits 10 n)[0]!))
: (∃ n : ℕ, (Nat.digits 10 (n^2))[0]! ≠ 0 ∧ L (n^2) = putnam_1970_a3_solution.1) ∧
(∀ n : ℕ, (Nat.digits 10 (n^2))[0]! ≠ 0 → L (n^2) ≤ putnam_1970_a3_solution.1) ∧
(∃ m : ℕ, m^2 = putnam_1970_a3_solution.2) ∧
L (putnam_1970_a3_solution.2) = putnam_1970_a3_solution.1 ∧
(Nat.digits 10 putnam_1970_a3_solution.2)[0]! ≠ 0 ∧
∀ n : ℕ, (Nat.digits 10 (n^2))[0]! ≠ 0 ∧ L (n^2) = putnam_1970_a3_solution.1 → n^2 ≥ putnam_1970_a3_solution.2
theorem putnam_1970_a3
(L : ℕ → ℕ)
(hL : ∀ n : ℕ, L n ≤ (Nat.digits 10 n).length ∧
(∀ k : ℕ, k < L n → (Nat.digits 10 n)[k]! = (Nat.digits 10 n)[0]!) ∧
(L n ≠ (Nat.digits 10 n).length → (Nat.digits 10 n)[L n]! ≠ (Nat.digits 10 n)[0]!))
: (∃ n : ℕ, (Nat.digits 10 (n^2))[0]! ≠ 0 ∧ L (n^2) = putnam_1970_a3_solution.1) ∧
(∀ n : ℕ, (Nat.digits 10 (n^2))[0]! ≠ 0 → L (n^2) ≤ putnam_1970_a3_solution.1) ∧
(∃ m : ℕ, m^2 = putnam_1970_a3_solution.2) ∧
L (putnam_1970_a3_solution.2) = putnam_1970_a3_solution.1 ∧
(Nat.digits 10 putnam_1970_a3_solution.2)[0]! ≠ 0 ∧
∀ n : ℕ, (Nat.digits 10 (n^2))[0]! ≠ 0 ∧ L (n^2) = putnam_1970_a3_solution.1 → n^2 ≥ putnam_1970_a3_solution.2 := by
  from_input PutnamBenchInput.putnam_1970_a3
end putnam_1970_a3

section putnam_1970_a4
open Metric Set EuclideanGeometry Filter Topology
axiom _root_.PutnamBenchInput.putnam_1970_a4
(x : ℕ → ℝ)
(hxlim : Tendsto (fun n => x (n+2) - x n) atTop (𝓝 0))
: Tendsto (fun n => (x (n+1) - x (n))/(n+1)) atTop (𝓝 0)
theorem putnam_1970_a4
(x : ℕ → ℝ)
(hxlim : Tendsto (fun n => x (n+2) - x n) atTop (𝓝 0))
: Tendsto (fun n => (x (n+1) - x (n))/(n+1)) atTop (𝓝 0) := by
  from_input PutnamBenchInput.putnam_1970_a4
end putnam_1970_a4

section putnam_1971_a1
open Set
axiom _root_.PutnamBenchInput.putnam_1971_a1
(S : Set (ℤ × ℤ × ℤ))
(hS : S.ncard = 9)
(L : (ℤ × ℤ × ℤ) × (ℤ × ℤ × ℤ) → Set (ℝ × ℝ × ℝ))
(hL : L = fun ((a, b, c), (d, e, f)) =>
{(t*a + (1-t)*d, t*b + (1-t)*e, t*c + (1-t)*f) | t ∈ Ioo (0 : ℝ) 1})
: ∃ x y z : ℤ, ∃ P Q : ℤ × ℤ × ℤ, P ∈ S ∧ Q ∈ S ∧ P ≠ Q ∧ ((x : ℝ), (y : ℝ), (z : ℝ)) ∈ L (P, Q)
theorem putnam_1971_a1
(S : Set (ℤ × ℤ × ℤ))
(hS : S.ncard = 9)
(L : (ℤ × ℤ × ℤ) × (ℤ × ℤ × ℤ) → Set (ℝ × ℝ × ℝ))
(hL : L = fun ((a, b, c), (d, e, f)) =>
{(t*a + (1-t)*d, t*b + (1-t)*e, t*c + (1-t)*f) | t ∈ Ioo (0 : ℝ) 1})
: ∃ x y z : ℤ, ∃ P Q : ℤ × ℤ × ℤ, P ∈ S ∧ Q ∈ S ∧ P ≠ Q ∧ ((x : ℝ), (y : ℝ), (z : ℝ)) ∈ L (P, Q) := by
  from_input PutnamBenchInput.putnam_1971_a1
end putnam_1971_a1

section putnam_1971_a2
open Set
axiom putnam_1971_a2_solution : Set (Polynomial ℝ)
axiom _root_.PutnamBenchInput.putnam_1971_a2
    (P : Polynomial ℝ) :
    (P.eval 0 = 0 ∧ (∀ x : ℝ, P.eval (x^2 + 1) = (P.eval x)^2 + 1)) ↔ P ∈ putnam_1971_a2_solution
theorem putnam_1971_a2
    (P : Polynomial ℝ) :
    (P.eval 0 = 0 ∧ (∀ x : ℝ, P.eval (x^2 + 1) = (P.eval x)^2 + 1)) ↔ P ∈ putnam_1971_a2_solution := by
  from_input PutnamBenchInput.putnam_1971_a2
end putnam_1971_a2

section putnam_1971_a3
open Set
axiom _root_.PutnamBenchInput.putnam_1971_a3
    (a b c : ℝ × ℝ)
    (R : ℝ)
    (habclattice : a.1 = round a.1 ∧ a.2 = round a.2 ∧ b.1 = round b.1 ∧ b.2 = round b.2 ∧ c.1 = round c.1 ∧ c.2 = round c.2)
    (habcneq : a ≠ b ∧ a ≠ c ∧ b ≠ c)
    (hR : R > 0)
    (hcircle : ∃ C : ℝ × ℝ,
      √((a.1 - C.1)^2 + (a.2 - C.2)^2) = R ∧
      √((b.1 - C.1)^2 + (b.2 - C.2)^2) = R ∧
      √((c.1 - C.1)^2 + (c.2 - C.2)^2) = R) :
    (√((a.1 - b.1)^2 + (a.2 - b.2)^2)) * (√((a.1 - c.1)^2 + (a.2 - c.2)^2)) * (√((b.1 - c.1)^2 + (b.2 - c.2)^2)) ≥ 2 * R
theorem putnam_1971_a3
    (a b c : ℝ × ℝ)
    (R : ℝ)
    (habclattice : a.1 = round a.1 ∧ a.2 = round a.2 ∧ b.1 = round b.1 ∧ b.2 = round b.2 ∧ c.1 = round c.1 ∧ c.2 = round c.2)
    (habcneq : a ≠ b ∧ a ≠ c ∧ b ≠ c)
    (hR : R > 0)
    (hcircle : ∃ C : ℝ × ℝ,
      √((a.1 - C.1)^2 + (a.2 - C.2)^2) = R ∧
      √((b.1 - C.1)^2 + (b.2 - C.2)^2) = R ∧
      √((c.1 - C.1)^2 + (c.2 - C.2)^2) = R) :
    (√((a.1 - b.1)^2 + (a.2 - b.2)^2)) * (√((a.1 - c.1)^2 + (a.2 - c.2)^2)) * (√((b.1 - c.1)^2 + (b.2 - c.2)^2)) ≥ 2 * R := by
  from_input PutnamBenchInput.putnam_1971_a3
end putnam_1971_a3

section putnam_1971_a5
open Set MvPolynomial
axiom putnam_1971_a5_solution : ℤ × ℤ
axiom _root_.PutnamBenchInput.putnam_1971_a5
    (a b : ℤ)
    (hab : a > 0 ∧ b > 0 ∧ a > b)
    (pab : ℤ → ℤ → Prop)
    (hpab : ∀ x y, pab x y ↔
      {s : ℕ | ¬∃ m n : ℕ, m*x + n*y = s}.ncard = 35 ∧
      ¬∃ m n : ℕ, m*x + n*y = 58) :
    pab a b ↔ a = putnam_1971_a5_solution.1 ∧ b = putnam_1971_a5_solution.2
theorem putnam_1971_a5
    (a b : ℤ)
    (hab : a > 0 ∧ b > 0 ∧ a > b)
    (pab : ℤ → ℤ → Prop)
    (hpab : ∀ x y, pab x y ↔
      {s : ℕ | ¬∃ m n : ℕ, m*x + n*y = s}.ncard = 35 ∧
      ¬∃ m n : ℕ, m*x + n*y = 58) :
    pab a b ↔ a = putnam_1971_a5_solution.1 ∧ b = putnam_1971_a5_solution.2 := by
  from_input PutnamBenchInput.putnam_1971_a5
end putnam_1971_a5

section putnam_1971_a6
open Set MvPolynomial
axiom _root_.PutnamBenchInput.putnam_1971_a6
(c : ℝ)
(hc : ∀ n : ℤ, n > 0 → ∃ m : ℤ, (n : ℝ)^c = m)
: ∃ m : ℤ, m ≥ 0 ∧ c = m
theorem putnam_1971_a6
(c : ℝ)
(hc : ∀ n : ℤ, n > 0 → ∃ m : ℤ, (n : ℝ)^c = m)
: ∃ m : ℤ, m ≥ 0 ∧ c = m := by
  from_input PutnamBenchInput.putnam_1971_a6
end putnam_1971_a6

section putnam_1972_a1
open EuclideanGeometry Filter Topology Set
axiom _root_.PutnamBenchInput.putnam_1972_a1
    (n : ℕ) (hn : n > 0)
    (fourAP : ℤ → ℤ → ℤ → ℤ → Prop)
    (hfourAP : ∀ n1 n2 n3 n4, fourAP n1 n2 n3 n4 ↔ n4-n3 = n3-n2 ∧ n3-n2 = n2-n1) :
    ¬ ∃ r : ℕ, r > 0 ∧ r + 3 ≤ n ∧ fourAP (n.choose r) (n.choose (r+1)) (n.choose (r+2)) (n.choose (r+3))
theorem putnam_1972_a1
    (n : ℕ) (hn : n > 0)
    (fourAP : ℤ → ℤ → ℤ → ℤ → Prop)
    (hfourAP : ∀ n1 n2 n3 n4, fourAP n1 n2 n3 n4 ↔ n4-n3 = n3-n2 ∧ n3-n2 = n2-n1) :
    ¬ ∃ r : ℕ, r > 0 ∧ r + 3 ≤ n ∧ fourAP (n.choose r) (n.choose (r+1)) (n.choose (r+2)) (n.choose (r+3)) := by
  from_input PutnamBenchInput.putnam_1972_a1
end putnam_1972_a1

section putnam_1972_a2
open EuclideanGeometry Filter Topology Set
axiom _root_.PutnamBenchInput.putnam_1972_a2
: (∀ (S : Type*) (_ : Mul S), (∀ x y : S, x * (x * y) = y ∧ ((y * x) * x) = y) → (∀ x y : S, x * y = y * x)) ∧ ∃ (S : Type*) (_ : Mul S), (∀ x y : S, x * (x * y) = y ∧ ((y * x) * x) = y) ∧ ¬(∀ x y z : S, x * (y * z) = (x * y) * z)
theorem putnam_1972_a2
: (∀ (S : Type*) (_ : Mul S), (∀ x y : S, x * (x * y) = y ∧ ((y * x) * x) = y) → (∀ x y : S, x * y = y * x)) ∧ ∃ (S : Type*) (_ : Mul S), (∀ x y : S, x * (x * y) = y ∧ ((y * x) * x) = y) ∧ ¬(∀ x y z : S, x * (y * z) = (x * y) * z) := by
  from_input PutnamBenchInput.putnam_1972_a2
end putnam_1972_a2

section putnam_1972_a3
open EuclideanGeometry Filter Topology Set
axiom putnam_1972_a3_solution : Set (ℝ → ℝ)
axiom _root_.PutnamBenchInput.putnam_1972_a3
    (climit_exists : (ℕ → ℝ) → Prop)
    (supercontinuous : (ℝ → ℝ) → Prop)
    (hclimit_exists : ∀ x, climit_exists x ↔ ∃ C : ℝ, Tendsto (fun n => (∑ i ∈ Finset.range n, (x i))/(n : ℝ)) atTop (𝓝 C))
    (hsupercontinuous : ∀ f, supercontinuous f ↔ ∀ (x : ℕ → ℝ), (∀ i : ℕ, x i ∈ Icc 0 1) → climit_exists x → climit_exists (fun i => f (x i))) :
    {f | supercontinuous f} = putnam_1972_a3_solution
theorem putnam_1972_a3
    (climit_exists : (ℕ → ℝ) → Prop)
    (supercontinuous : (ℝ → ℝ) → Prop)
    (hclimit_exists : ∀ x, climit_exists x ↔ ∃ C : ℝ, Tendsto (fun n => (∑ i ∈ Finset.range n, (x i))/(n : ℝ)) atTop (𝓝 C))
    (hsupercontinuous : ∀ f, supercontinuous f ↔ ∀ (x : ℕ → ℝ), (∀ i : ℕ, x i ∈ Icc 0 1) → climit_exists x → climit_exists (fun i => f (x i))) :
    {f | supercontinuous f} = putnam_1972_a3_solution := by
  from_input PutnamBenchInput.putnam_1972_a3
end putnam_1972_a3

section putnam_1972_a5
open EuclideanGeometry Filter Topology Set
axiom _root_.PutnamBenchInput.putnam_1972_a5
(n : ℕ)
(hn : n > 1)
: ¬((n : ℤ) ∣ 2^n - 1)
theorem putnam_1972_a5
(n : ℕ)
(hn : n > 1)
: ¬((n : ℤ) ∣ 2^n - 1) := by
  from_input PutnamBenchInput.putnam_1972_a5
end putnam_1972_a5

section putnam_1972_a6
open EuclideanGeometry Filter Topology Set MeasureTheory
axiom _root_.PutnamBenchInput.putnam_1972_a6
(f : ℝ → ℝ)
(n : ℤ)
(hn : n ≥ 0)
(hfintegrable: IntegrableOn f (Icc 0 1))
(hfint : ∀ i ∈ Icc 0 (n-1), ∫ x in Icc 0 1, x^i*(f x) = 0)
(hfintlast : ∫ x in Icc 0 1, x^n*(f x) = 1)
: ∃ S, S ⊆ Icc (0 : ℝ) 1 ∧ MeasurableSet S ∧ volume S > 0 ∧ ∀ x ∈ S, |f x| ≥ 2^n * (n + 1)
theorem putnam_1972_a6
(f : ℝ → ℝ)
(n : ℤ)
(hn : n ≥ 0)
(hfintegrable: IntegrableOn f (Icc 0 1))
(hfint : ∀ i ∈ Icc 0 (n-1), ∫ x in Icc 0 1, x^i*(f x) = 0)
(hfintlast : ∫ x in Icc 0 1, x^n*(f x) = 1)
: ∃ S, S ⊆ Icc (0 : ℝ) 1 ∧ MeasurableSet S ∧ volume S > 0 ∧ ∀ x ∈ S, |f x| ≥ 2^n * (n + 1) := by
  from_input PutnamBenchInput.putnam_1972_a6
end putnam_1972_a6

section putnam_1973_a1
open Nat Set MeasureTheory Topology Filter
axiom _root_.PutnamBenchInput.putnam_1973_a1
(A B C X Y Z : EuclideanSpace ℝ (Fin 2))
(hnoncol : ¬Collinear ℝ {A, B, C})
(hX : X ∈ segment ℝ B C)
(hY : Y ∈ segment ℝ C A)
(hZ : Z ∈ segment ℝ A B)
: ((dist B X ≤ dist X C ∧ dist C Y ≤ dist Y A ∧ dist A Z ≤ dist Z B) →
volume (convexHull ℝ {X, Y, Z}) ≥ (1/4) * volume (convexHull ℝ {A, B, C})) ∧
sInf {volume (convexHull ℝ {A, Z, Y}), volume (convexHull ℝ {B, X, Z}), volume (convexHull ℝ {C, Y, X})} ≤ volume (convexHull ℝ {X, Y, Z})
theorem putnam_1973_a1
(A B C X Y Z : EuclideanSpace ℝ (Fin 2))
(hnoncol : ¬Collinear ℝ {A, B, C})
(hX : X ∈ segment ℝ B C)
(hY : Y ∈ segment ℝ C A)
(hZ : Z ∈ segment ℝ A B)
: ((dist B X ≤ dist X C ∧ dist C Y ≤ dist Y A ∧ dist A Z ≤ dist Z B) →
volume (convexHull ℝ {X, Y, Z}) ≥ (1/4) * volume (convexHull ℝ {A, B, C})) ∧
sInf {volume (convexHull ℝ {A, Z, Y}), volume (convexHull ℝ {B, X, Z}), volume (convexHull ℝ {C, Y, X})} ≤ volume (convexHull ℝ {X, Y, Z}) := by
  from_input PutnamBenchInput.putnam_1973_a1
end putnam_1973_a1

section putnam_1973_a2
open Nat Set MeasureTheory Topology Filter
axiom putnam_1973_a2_solution : Prop
axiom _root_.PutnamBenchInput.putnam_1973_a2
(L : List ℝ)
(hL : L.length = 8 ∧ ∀ i : Fin L.length, L[i] = 1 ∨ L[i] = -1)
(pluses : ℕ)
(hpluses : pluses = {i : Fin L.length | L[i] = 1}.ncard)
(S : ℕ → ℝ)
(hS : S = fun n : ℕ ↦ ∑ i ∈ Finset.Icc 1 n, L[i % 8]/i)
: (pluses = 4 → ∃ l : ℝ, Tendsto S atTop (𝓝 l)) ∧ (putnam_1973_a2_solution ↔ ((∃ l : ℝ, Tendsto S atTop (𝓝 l)) → pluses = 4))
theorem putnam_1973_a2
(L : List ℝ)
(hL : L.length = 8 ∧ ∀ i : Fin L.length, L[i] = 1 ∨ L[i] = -1)
(pluses : ℕ)
(hpluses : pluses = {i : Fin L.length | L[i] = 1}.ncard)
(S : ℕ → ℝ)
(hS : S = fun n : ℕ ↦ ∑ i ∈ Finset.Icc 1 n, L[i % 8]/i)
: (pluses = 4 → ∃ l : ℝ, Tendsto S atTop (𝓝 l)) ∧ (putnam_1973_a2_solution ↔ ((∃ l : ℝ, Tendsto S atTop (𝓝 l)) → pluses = 4)) := by
  from_input PutnamBenchInput.putnam_1973_a2
end putnam_1973_a2

section putnam_1973_a3
open Nat Set MeasureTheory Topology Filter
axiom _root_.PutnamBenchInput.putnam_1973_a3
(b : ℤ → ℝ)
(hb : b = fun (n : ℤ) => sInf {k + (n : ℝ)/(k : ℝ) | k > (0 : ℤ)})
: ∀ n : ℤ, n > 0 → floor (b n) = floor (Real.sqrt (4 * n + 1))
theorem putnam_1973_a3
(b : ℤ → ℝ)
(hb : b = fun (n : ℤ) => sInf {k + (n : ℝ)/(k : ℝ) | k > (0 : ℤ)})
: ∀ n : ℤ, n > 0 → floor (b n) = floor (Real.sqrt (4 * n + 1)) := by
  from_input PutnamBenchInput.putnam_1973_a3
end putnam_1973_a3

section putnam_1973_a4
open Nat Set MeasureTheory Topology Filter
axiom putnam_1973_a4_solution : ℕ
axiom _root_.PutnamBenchInput.putnam_1973_a4
(f : ℝ → ℝ)
(hf : f = fun x => 2^x - 1 - x^2)
: putnam_1973_a4_solution = {x : ℝ | f x = 0}.ncard
theorem putnam_1973_a4
(f : ℝ → ℝ)
(hf : f = fun x => 2^x - 1 - x^2)
: putnam_1973_a4_solution = {x : ℝ | f x = 0}.ncard := by
  from_input PutnamBenchInput.putnam_1973_a4
end putnam_1973_a4

section putnam_1973_a6
open Nat Set MeasureTheory Topology Filter
axiom _root_.PutnamBenchInput.putnam_1973_a6
(nint : ℕ → (Fin 7 → (ℝ × ℝ)) → ℕ)
(h_nint : nint = fun n lines => {p : ℝ × ℝ | ∃! S : Set (Fin 7), S.ncard = n ∧ p ∈ ⋂ i ∈ S, {pts | pts.2 = (lines i).1 * pts.1 + (lines i).2}}.ncard)
: ¬ ∃ lines : Fin 7 → (ℝ × ℝ), (∀ i j : Fin 7, i ≠ j → lines i ≠ lines j) ∧ nint 3 lines ≥ 6 ∧ nint 2 lines ≥ 4
theorem putnam_1973_a6
(nint : ℕ → (Fin 7 → (ℝ × ℝ)) → ℕ)
(h_nint : nint = fun n lines => {p : ℝ × ℝ | ∃! S : Set (Fin 7), S.ncard = n ∧ p ∈ ⋂ i ∈ S, {pts | pts.2 = (lines i).1 * pts.1 + (lines i).2}}.ncard)
: ¬ ∃ lines : Fin 7 → (ℝ × ℝ), (∀ i j : Fin 7, i ≠ j → lines i ≠ lines j) ∧ nint 3 lines ≥ 6 ∧ nint 2 lines ≥ 4 := by
  from_input PutnamBenchInput.putnam_1973_a6
end putnam_1973_a6

section putnam_1974_a1
open Set
axiom putnam_1974_a1_solution : ℕ
axiom _root_.PutnamBenchInput.putnam_1974_a1
    (conspiratorial : Set ℤ → Prop)
    (hconspiratorial : ∀ S, conspiratorial S ↔ ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, (a > 0 ∧ b > 0 ∧ c > 0) ∧ ((a ≠ b ∧ b ≠ c ∧ a ≠ c) → (Int.gcd a b > 1 ∨ Int.gcd b c > 1 ∨ Int.gcd a c > 1))) :
    IsGreatest {k | ∃ S, S ⊆ Icc 1 16 ∧ conspiratorial S ∧ S.encard = k} putnam_1974_a1_solution
theorem putnam_1974_a1
    (conspiratorial : Set ℤ → Prop)
    (hconspiratorial : ∀ S, conspiratorial S ↔ ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, (a > 0 ∧ b > 0 ∧ c > 0) ∧ ((a ≠ b ∧ b ≠ c ∧ a ≠ c) → (Int.gcd a b > 1 ∨ Int.gcd b c > 1 ∨ Int.gcd a c > 1))) :
    IsGreatest {k | ∃ S, S ⊆ Icc 1 16 ∧ conspiratorial S ∧ S.encard = k} putnam_1974_a1_solution := by
  from_input PutnamBenchInput.putnam_1974_a1
end putnam_1974_a1

section putnam_1974_a3
open Set
axiom putnam_1974_a3_solution : (Set ℕ) × (Set ℕ)
axiom _root_.PutnamBenchInput.putnam_1974_a3
(assmption : ∀ p : ℕ, p.Prime ∧ p > 2 → ((∃ m n : ℤ, p = m^2 + n^2) ↔ p ≡ 1 [MOD 4]))
: ∀ p : ℕ, ((p.Prime ∧ p > 2 ∧ (∃ x y : ℤ, p = x^2 + 16*y^2)) ↔ p ∈ putnam_1974_a3_solution.1) ∧ ((p.Prime ∧ p > 2 ∧ (∃ x y : ℤ, p = 4*x^2 + 4*x*y + 5*y^2)) ↔ p ∈ putnam_1974_a3_solution.2)
theorem putnam_1974_a3
(assmption : ∀ p : ℕ, p.Prime ∧ p > 2 → ((∃ m n : ℤ, p = m^2 + n^2) ↔ p ≡ 1 [MOD 4]))
: ∀ p : ℕ, ((p.Prime ∧ p > 2 ∧ (∃ x y : ℤ, p = x^2 + 16*y^2)) ↔ p ∈ putnam_1974_a3_solution.1) ∧ ((p.Prime ∧ p > 2 ∧ (∃ x y : ℤ, p = 4*x^2 + 4*x*y + 5*y^2)) ↔ p ∈ putnam_1974_a3_solution.2) := by
  from_input PutnamBenchInput.putnam_1974_a3
end putnam_1974_a3

section putnam_1974_a4
open Set Nat
axiom putnam_1974_a4_solution : ℕ → ℚ
axiom _root_.PutnamBenchInput.putnam_1974_a4
    (n : ℕ)
    (hn : 0 < n) :
    (1 : ℚ) / (2 ^ (n - 1)) * ∑ k ∈ Finset.Icc 0 ⌊n / 2⌋₊, (n - 2 * k) * (n.choose k) =
    putnam_1974_a4_solution n
theorem putnam_1974_a4
    (n : ℕ)
    (hn : 0 < n) :
    (1 : ℚ) / (2 ^ (n - 1)) * ∑ k ∈ Finset.Icc 0 ⌊n / 2⌋₊, (n - 2 * k) * (n.choose k) =
    putnam_1974_a4_solution n := by
  from_input PutnamBenchInput.putnam_1974_a4
end putnam_1974_a4

section putnam_1974_a6
open Set Nat Polynomial
axiom putnam_1974_a6_solution : ℕ
axiom _root_.PutnamBenchInput.putnam_1974_a6
(hdivnallx : Polynomial ℤ → Prop)
(hdivnallx_def : hdivnallx = fun f => Monic f ∧ (∀ x : ℤ, (10^6 : ℤ) ∣ f.eval x))
: sInf {d : ℕ | ∃ f : Polynomial ℤ, hdivnallx f ∧ d = f.natDegree} = putnam_1974_a6_solution
theorem putnam_1974_a6
(hdivnallx : Polynomial ℤ → Prop)
(hdivnallx_def : hdivnallx = fun f => Monic f ∧ (∀ x : ℤ, (10^6 : ℤ) ∣ f.eval x))
: sInf {d : ℕ | ∃ f : Polynomial ℤ, hdivnallx f ∧ d = f.natDegree} = putnam_1974_a6_solution := by
  from_input PutnamBenchInput.putnam_1974_a6
end putnam_1974_a6

section putnam_1975_a1
open Polynomial
axiom putnam_1975_a1_solution : ((ℤ × ℤ) → ℤ) × ((ℤ × ℤ) → ℤ)
axiom _root_.PutnamBenchInput.putnam_1975_a1
(nab nxy : (ℤ × ℤ × ℤ) → Prop)
(hnab : nab = fun (n, a, b) => n = (a^2 + (a : ℚ))/2 + (b^2 + (b : ℚ))/2)
(hnxy : nxy = fun (n, x, y) => 4*n + 1 = x^2 + y^2)
: (∀ n a b : ℤ, nab (n, a, b) → nxy (n, putnam_1975_a1_solution.1 (a, b), putnam_1975_a1_solution.2 (a, b))) ∧
∀ n : ℤ, (∃ x y : ℤ, nxy (n, x, y)) → ∃ a b : ℤ, nab (n, a, b)
theorem putnam_1975_a1
(nab nxy : (ℤ × ℤ × ℤ) → Prop)
(hnab : nab = fun (n, a, b) => n = (a^2 + (a : ℚ))/2 + (b^2 + (b : ℚ))/2)
(hnxy : nxy = fun (n, x, y) => 4*n + 1 = x^2 + y^2)
: (∀ n a b : ℤ, nab (n, a, b) → nxy (n, putnam_1975_a1_solution.1 (a, b), putnam_1975_a1_solution.2 (a, b))) ∧
∀ n : ℤ, (∃ x y : ℤ, nxy (n, x, y)) → ∃ a b : ℤ, nab (n, a, b) := by
  from_input PutnamBenchInput.putnam_1975_a1
end putnam_1975_a1

section putnam_1975_a2
open Polynomial
axiom putnam_1975_a2_solution : (ℝ × ℝ) → Prop
axiom _root_.PutnamBenchInput.putnam_1975_a2
: ∀ b c : ℝ, (∀ z : ℂ, (X^2 + (C (b : ℂ))*X + (C (c : ℂ)) : Polynomial ℂ).eval z = 0 → ‖z‖ < 1) ↔ putnam_1975_a2_solution (b, c)
theorem putnam_1975_a2
: ∀ b c : ℝ, (∀ z : ℂ, (X^2 + (C (b : ℂ))*X + (C (c : ℂ)) : Polynomial ℂ).eval z = 0 → ‖z‖ < 1) ↔ putnam_1975_a2_solution (b, c) := by
  from_input PutnamBenchInput.putnam_1975_a2
end putnam_1975_a2

section putnam_1975_a3
open Polynomial
axiom putnam_1975_a3_solution : ((ℝ × ℝ × ℝ) → (ℝ × ℝ × ℝ)) × ((ℝ × ℝ × ℝ) → (ℝ × ℝ × ℝ))
axiom _root_.PutnamBenchInput.putnam_1975_a3
(a b c : ℝ)
(hi : 0 < a ∧ a < b ∧ b < c)
(P : (ℝ × ℝ × ℝ) → Prop)
(f : (ℝ × ℝ × ℝ) → ℝ)
(hP : P = fun (x, y, z) => x ≥ 0 ∧ y ≥ 0 ∧ z ≥ 0 ∧ x^b + y^b + z^b = 1)
(hf : f = fun (x, y, z) => x^a + y^b + z^c)
: (P (putnam_1975_a3_solution.1 (a, b, c)) ∧ ∀ x y z : ℝ, P (x, y, z) →
f (x, y, z) ≤ f (putnam_1975_a3_solution.1 (a, b, c))) ∧
(P (putnam_1975_a3_solution.2 (a, b, c)) ∧ ∀ x y z : ℝ, P (x, y, z) →
f (x, y, z) ≥ f (putnam_1975_a3_solution.2 (a, b, c)))
theorem putnam_1975_a3
(a b c : ℝ)
(hi : 0 < a ∧ a < b ∧ b < c)
(P : (ℝ × ℝ × ℝ) → Prop)
(f : (ℝ × ℝ × ℝ) → ℝ)
(hP : P = fun (x, y, z) => x ≥ 0 ∧ y ≥ 0 ∧ z ≥ 0 ∧ x^b + y^b + z^b = 1)
(hf : f = fun (x, y, z) => x^a + y^b + z^c)
: (P (putnam_1975_a3_solution.1 (a, b, c)) ∧ ∀ x y z : ℝ, P (x, y, z) →
f (x, y, z) ≤ f (putnam_1975_a3_solution.1 (a, b, c))) ∧
(P (putnam_1975_a3_solution.2 (a, b, c)) ∧ ∀ x y z : ℝ, P (x, y, z) →
f (x, y, z) ≥ f (putnam_1975_a3_solution.2 (a, b, c))) := by
  from_input PutnamBenchInput.putnam_1975_a3
end putnam_1975_a3

section putnam_1975_a4
open Polynomial Real Complex
axiom putnam_1975_a4_solution : ℕ → Polynomial ℤ
axiom _root_.PutnamBenchInput.putnam_1975_a4
(m : ℕ)
(hm : Odd m ∧ m > 1)
(θ : ℂ)
(hθ : θ = cexp (2 * Real.pi * I / (2 * m)))
: 1/(1 - θ) = Polynomial.aeval θ (putnam_1975_a4_solution m)
theorem putnam_1975_a4
(m : ℕ)
(hm : Odd m ∧ m > 1)
(θ : ℂ)
(hθ : θ = cexp (2 * Real.pi * I / (2 * m)))
: 1/(1 - θ) = Polynomial.aeval θ (putnam_1975_a4_solution m) := by
  from_input PutnamBenchInput.putnam_1975_a4
end putnam_1975_a4

section putnam_1975_a5
open Polynomial Real Complex
axiom _root_.PutnamBenchInput.putnam_1975_a5
(I : Interval ℝ)
(f y1 y2 : ℝ → ℝ)
(hfcont : Continuous f)
(hycdiff : ContDiff ℝ 2 y1 ∧ ContDiff ℝ 2 y2)
(hy1sol : ∀ x : ℝ, iteratedDeriv 2 y1 x = (f x) * (y1 x))
(hy2sol : ∀ x : ℝ, iteratedDeriv 2 y2 x = (f x) * (y2 x))
(hylinindep : ∀ c1 c2 : ℝ, (∀ x : ℝ, c1 * y1 x + c2 * y2 x = 0) → (c1 = 0 ∧ c2 = 0))
(hyI : ∀ x ∈ I, y1 x > 0 ∧ y2 x > 0)
: ∃ c : ℝ, c > 0 ∧ (let z : ℝ → ℝ := fun x => c * Real.sqrt ((y1 x) * (y2 x)); ∀ x ∈ I, iteratedDeriv 2 z x + 1/(z x)^3 = (f x) * (z x))
theorem putnam_1975_a5
(I : Interval ℝ)
(f y1 y2 : ℝ → ℝ)
(hfcont : Continuous f)
(hycdiff : ContDiff ℝ 2 y1 ∧ ContDiff ℝ 2 y2)
(hy1sol : ∀ x : ℝ, iteratedDeriv 2 y1 x = (f x) * (y1 x))
(hy2sol : ∀ x : ℝ, iteratedDeriv 2 y2 x = (f x) * (y2 x))
(hylinindep : ∀ c1 c2 : ℝ, (∀ x : ℝ, c1 * y1 x + c2 * y2 x = 0) → (c1 = 0 ∧ c2 = 0))
(hyI : ∀ x ∈ I, y1 x > 0 ∧ y2 x > 0)
: ∃ c : ℝ, c > 0 ∧ (let z : ℝ → ℝ := fun x => c * Real.sqrt ((y1 x) * (y2 x)); ∀ x ∈ I, iteratedDeriv 2 z x + 1/(z x)^3 = (f x) * (z x)) := by
  from_input PutnamBenchInput.putnam_1975_a5
end putnam_1975_a5

section putnam_1976_a2
open MvPolynomial
axiom _root_.PutnamBenchInput.putnam_1976_a2
    (P Q : MvPolynomial (Fin 2) ℤ)
    (hP : P = X 0 ^ 2 * X 1 + X 0 * X 1 ^ 2)
    (hQ : Q = X 0 ^ 2 + X 0 * X 1 + X 1 ^ 2)
    (F G : ℕ → MvPolynomial (Fin 2) ℤ)
    (hF : ∀ n, F n = (X 0 + X 1) ^ n - X 0 ^ n - X 1 ^ n)
    (hG : ∀ n, G n = (X 0 + X 1) ^ n + X 0 ^ n + X 1 ^ n)
    (n : ℕ)
    (hn : 0 < n) :
    ∃ A : MvPolynomial (Fin 2) ℤ,
      F n = aeval ![P, Q] A ∨
      G n = aeval ![P, Q] A
theorem putnam_1976_a2
    (P Q : MvPolynomial (Fin 2) ℤ)
    (hP : P = X 0 ^ 2 * X 1 + X 0 * X 1 ^ 2)
    (hQ : Q = X 0 ^ 2 + X 0 * X 1 + X 1 ^ 2)
    (F G : ℕ → MvPolynomial (Fin 2) ℤ)
    (hF : ∀ n, F n = (X 0 + X 1) ^ n - X 0 ^ n - X 1 ^ n)
    (hG : ∀ n, G n = (X 0 + X 1) ^ n + X 0 ^ n + X 1 ^ n)
    (n : ℕ)
    (hn : 0 < n) :
    ∃ A : MvPolynomial (Fin 2) ℤ,
      F n = aeval ![P, Q] A ∨
      G n = aeval ![P, Q] A := by
  from_input PutnamBenchInput.putnam_1976_a2
end putnam_1976_a2

section putnam_1976_a3
axiom putnam_1976_a3_solution : Set (ℕ × ℕ × ℕ × ℕ)
axiom _root_.PutnamBenchInput.putnam_1976_a3
: {(p, r, q, s) : ℕ × ℕ × ℕ × ℕ | Nat.Prime p ∧ Nat.Prime q ∧ r > 1 ∧ s > 1 ∧ |(p^r : ℤ) - q^s| = 1} = putnam_1976_a3_solution
theorem putnam_1976_a3
: {(p, r, q, s) : ℕ × ℕ × ℕ × ℕ | Nat.Prime p ∧ Nat.Prime q ∧ r > 1 ∧ s > 1 ∧ |(p^r : ℤ) - q^s| = 1} = putnam_1976_a3_solution := by
  from_input PutnamBenchInput.putnam_1976_a3
end putnam_1976_a3

section putnam_1976_a4
open Polynomial
axiom putnam_1976_a4_solution : (ℝ → ℝ) × (ℝ → ℝ)
axiom _root_.PutnamBenchInput.putnam_1976_a4
(a b c d : ℤ)
(r : ℝ)
(P Q: Polynomial ℚ)
(hP : P = X^3 + (C (a : ℚ))*X^2 + (C (b : ℚ))*X - (C 1) ∧ aeval r P = 0 ∧ Irreducible P)
(hQ : Q =  X^3 + (C (c : ℚ))*X^2 + (C (d : ℚ))*X + (C 1) ∧ aeval (r + 1) Q = 0)
: ∃ s : ℝ, aeval s P = 0 ∧ (s = putnam_1976_a4_solution.1 r ∨ s = putnam_1976_a4_solution.2 r)
theorem putnam_1976_a4
(a b c d : ℤ)
(r : ℝ)
(P Q: Polynomial ℚ)
(hP : P = X^3 + (C (a : ℚ))*X^2 + (C (b : ℚ))*X - (C 1) ∧ aeval r P = 0 ∧ Irreducible P)
(hQ : Q =  X^3 + (C (c : ℚ))*X^2 + (C (d : ℚ))*X + (C 1) ∧ aeval (r + 1) Q = 0)
: ∃ s : ℝ, aeval s P = 0 ∧ (s = putnam_1976_a4_solution.1 r ∨ s = putnam_1976_a4_solution.2 r) := by
  from_input PutnamBenchInput.putnam_1976_a4
end putnam_1976_a4

section putnam_1976_a6
open Polynomial
axiom _root_.PutnamBenchInput.putnam_1976_a6
(f : ℝ → ℝ)
(hfdiff : ContDiff ℝ 2 f)
(hfbd : ∀ x : ℝ, |f x| ≤ 1)
(hf0 : (f 0)^2 + (deriv f 0)^2 = 4)
: ∃ y : ℝ, (f y) + (iteratedDeriv 2 f y) = 0
theorem putnam_1976_a6
(f : ℝ → ℝ)
(hfdiff : ContDiff ℝ 2 f)
(hfbd : ∀ x : ℝ, |f x| ≤ 1)
(hf0 : (f 0)^2 + (deriv f 0)^2 = 4)
: ∃ y : ℝ, (f y) + (iteratedDeriv 2 f y) = 0 := by
  from_input PutnamBenchInput.putnam_1976_a6
end putnam_1976_a6

section putnam_1977_a1
axiom putnam_1977_a1_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_1977_a1
(y : ℝ → ℝ)
(hy : y = fun x ↦ 2 * x ^ 4 + 7 * x ^ 3 + 3 * x - 5)
(S : Finset ℝ)
(hS : S.card = 4)
: (Collinear ℝ {P : Fin 2 → ℝ | P 0 ∈ S ∧ P 1 = y (P 0)} → (∑ x ∈ S, x) / 4 = putnam_1977_a1_solution)
theorem putnam_1977_a1
(y : ℝ → ℝ)
(hy : y = fun x ↦ 2 * x ^ 4 + 7 * x ^ 3 + 3 * x - 5)
(S : Finset ℝ)
(hS : S.card = 4)
: (Collinear ℝ {P : Fin 2 → ℝ | P 0 ∈ S ∧ P 1 = y (P 0)} → (∑ x ∈ S, x) / 4 = putnam_1977_a1_solution) := by
  from_input PutnamBenchInput.putnam_1977_a1
end putnam_1977_a1

section putnam_1977_a2
axiom putnam_1977_a2_solution : ℝ → ℝ → ℝ → ℝ → Prop
axiom _root_.PutnamBenchInput.putnam_1977_a2 :
    ∀ a b c d : ℝ,
      a ≠ 0 → b ≠ 0 → c ≠ 0 → d ≠ 0 →
        (putnam_1977_a2_solution a b c d ↔
          (a + b + c = d ∧ 1 / a + 1 / b + 1 / c = 1 / d))
theorem putnam_1977_a2 :
    ∀ a b c d : ℝ,
      a ≠ 0 → b ≠ 0 → c ≠ 0 → d ≠ 0 →
        (putnam_1977_a2_solution a b c d ↔
          (a + b + c = d ∧ 1 / a + 1 / b + 1 / c = 1 / d)) := by
  from_input PutnamBenchInput.putnam_1977_a2
end putnam_1977_a2

section putnam_1977_a3
axiom putnam_1977_a3_solution : (ℝ → ℝ) → (ℝ → ℝ) → (ℝ → ℝ)
axiom _root_.PutnamBenchInput.putnam_1977_a3
    (f g h : ℝ → ℝ)
    (hf : ∀ x, f x = (h (x + 1) + h (x - 1)) / 2)
    (hg : ∀ x, g x = (h (x + 4) + h (x - 4)) / 2) :
    h = putnam_1977_a3_solution f g
theorem putnam_1977_a3
    (f g h : ℝ → ℝ)
    (hf : ∀ x, f x = (h (x + 1) + h (x - 1)) / 2)
    (hg : ∀ x, g x = (h (x + 4) + h (x - 4)) / 2) :
    h = putnam_1977_a3_solution f g := by
  from_input PutnamBenchInput.putnam_1977_a3
end putnam_1977_a3

section putnam_1977_a4
open RingHom Set
axiom putnam_1977_a4_solution : RatFunc ℝ
axiom _root_.PutnamBenchInput.putnam_1977_a4 :
    ∀ x ∈ Ioo 0 1,
      putnam_1977_a4_solution.eval (id ℝ) x = ∑' n : ℕ, x ^ 2 ^ n / (1 - x ^ 2 ^ (n + 1))
theorem putnam_1977_a4 :
    ∀ x ∈ Ioo 0 1,
      putnam_1977_a4_solution.eval (id ℝ) x = ∑' n : ℕ, x ^ 2 ^ n / (1 - x ^ 2 ^ (n + 1)) := by
  from_input PutnamBenchInput.putnam_1977_a4
end putnam_1977_a4

section putnam_1977_a5
open RingHom Set Nat
axiom _root_.PutnamBenchInput.putnam_1977_a5
(p m n : ℕ)
(hp : Nat.Prime p)
(hmgen : m ≥ n)
: (choose (p * m) (p * n) ≡ choose m n [MOD p])
theorem putnam_1977_a5
(p m n : ℕ)
(hp : Nat.Prime p)
(hmgen : m ≥ n)
: (choose (p * m) (p * n) ≡ choose m n [MOD p]) := by
  from_input PutnamBenchInput.putnam_1977_a5
end putnam_1977_a5

section putnam_1977_a6
open RingHom Set Nat
axiom putnam_1977_a6_solution : Prop
axiom _root_.PutnamBenchInput.putnam_1977_a6
(X : Set (ℝ × ℝ))
(hX : X = Set.prod (Icc 0 1) (Icc 0 1))
(room : (ℝ × ℝ) → ℝ)
(hroom : room = fun (a,b) ↦ min (min a (1 - a)) (min b (1 - b)))
: ((∀ f : (ℝ × ℝ) → ℝ, Continuous f → (∀ P ∈ X, ∫ x in (P.1 - room P)..(P.1 + room P), ∫ y in (P.2 - room P)..(P.2 + room P), f (x, y) = 0) → (∀ P ∈ X, f P = 0)) ↔ putnam_1977_a6_solution)
theorem putnam_1977_a6
(X : Set (ℝ × ℝ))
(hX : X = Set.prod (Icc 0 1) (Icc 0 1))
(room : (ℝ × ℝ) → ℝ)
(hroom : room = fun (a,b) ↦ min (min a (1 - a)) (min b (1 - b)))
: ((∀ f : (ℝ × ℝ) → ℝ, Continuous f → (∀ P ∈ X, ∫ x in (P.1 - room P)..(P.1 + room P), ∫ y in (P.2 - room P)..(P.2 + room P), f (x, y) = 0) → (∀ P ∈ X, f P = 0)) ↔ putnam_1977_a6_solution) := by
  from_input PutnamBenchInput.putnam_1977_a6
end putnam_1977_a6

section putnam_1978_a1
axiom _root_.PutnamBenchInput.putnam_1978_a1
(S T : Set ℤ)
(hS : S = {k | ∃ j : ℤ, 0 ≤ j ∧ j ≤ 33 ∧ k = 3 * j + 1})
(hT : T ⊆ S ∧ T.ncard = 20)
: (∃ m ∈ T, ∃ n ∈ T, m ≠ n ∧ m + n = 104)
theorem putnam_1978_a1
(S T : Set ℤ)
(hS : S = {k | ∃ j : ℤ, 0 ≤ j ∧ j ≤ 33 ∧ k = 3 * j + 1})
(hT : T ⊆ S ∧ T.ncard = 20)
: (∃ m ∈ T, ∃ n ∈ T, m ≠ n ∧ m + n = 104) := by
  from_input PutnamBenchInput.putnam_1978_a1
end putnam_1978_a1

section putnam_1978_a2
axiom _root_.PutnamBenchInput.putnam_1978_a2
(n : ℕ)
(npos : n > 0)
(a b : ℝ)
(hab : a ≠ b)
(c : Fin n → ℝ)
(A : Matrix (Fin n) (Fin n) ℝ)
(hA : A = fun i j ↦ ite (i < j) a (ite (i > j) b (c i)))
(p : ℝ → ℝ)
(hp : p = fun x ↦ ∏ i : Fin n, (c i - x))
: (A.det = ((b * p a - a * p b) / (b - a)))
theorem putnam_1978_a2
(n : ℕ)
(npos : n > 0)
(a b : ℝ)
(hab : a ≠ b)
(c : Fin n → ℝ)
(A : Matrix (Fin n) (Fin n) ℝ)
(hA : A = fun i j ↦ ite (i < j) a (ite (i > j) b (c i)))
(p : ℝ → ℝ)
(hp : p = fun x ↦ ∏ i : Fin n, (c i - x))
: (A.det = ((b * p a - a * p b) / (b - a))) := by
  from_input PutnamBenchInput.putnam_1978_a2
end putnam_1978_a2

section putnam_1978_a3
open Set Polynomial
axiom putnam_1978_a3_solution : ℕ
axiom _root_.PutnamBenchInput.putnam_1978_a3
    (p : Polynomial ℝ)
    (hp : p = 2 * (X ^ 6 + 1) + 4 * (X ^ 5 + X) + 3 * (X ^ 4 + X ^ 2) + 5 * X ^ 3)
    (I : ℕ → ℝ)
    (hI : I = fun k ↦ ∫ x in Ioi 0, x ^ k / p.eval x) :
    IsLeast {y | ∃ k ∈ Ioo 0 5, I k = y} (I putnam_1978_a3_solution)
theorem putnam_1978_a3
    (p : Polynomial ℝ)
    (hp : p = 2 * (X ^ 6 + 1) + 4 * (X ^ 5 + X) + 3 * (X ^ 4 + X ^ 2) + 5 * X ^ 3)
    (I : ℕ → ℝ)
    (hI : I = fun k ↦ ∫ x in Ioi 0, x ^ k / p.eval x) :
    IsLeast {y | ∃ k ∈ Ioo 0 5, I k = y} (I putnam_1978_a3_solution) := by
  from_input PutnamBenchInput.putnam_1978_a3
end putnam_1978_a3

section putnam_1978_a4
open Set
axiom _root_.PutnamBenchInput.putnam_1978_a4
(bypass : (S : Type) → [inst : Mul S] → Prop)
(hbypass : bypass = fun S [Mul S] ↦ ∀ a b c d : S, (a * b) * (c * d) = a * d)
: ((∀ (S : Type) (_ : Mul S), bypass S → ∀ a b c : S, a * b = c → (c * c = c ∧ ∀ d : S, a * d = c * d))
  ∧ (∃ (S : Type) (_ : Mul S) (_ : Fintype S), bypass S ∧ (∀ a : S, a * a = a) ∧ (∃ a b : S, a * b = a ∧ a ≠ b) ∧ (∃ a b : S, a * b ≠ a)))
theorem putnam_1978_a4
(bypass : (S : Type) → [inst : Mul S] → Prop)
(hbypass : bypass = fun S [Mul S] ↦ ∀ a b c d : S, (a * b) * (c * d) = a * d)
: ((∀ (S : Type) (_ : Mul S), bypass S → ∀ a b c : S, a * b = c → (c * c = c ∧ ∀ d : S, a * d = c * d))
  ∧ (∃ (S : Type) (_ : Mul S) (_ : Fintype S), bypass S ∧ (∀ a : S, a * a = a) ∧ (∃ a b : S, a * b = a ∧ a ≠ b) ∧ (∃ a b : S, a * b ≠ a))) := by
  from_input PutnamBenchInput.putnam_1978_a4
end putnam_1978_a4

section putnam_1978_a5
open Set Real
axiom _root_.PutnamBenchInput.putnam_1978_a5
(n : ℕ)
(npos : n > 0)
(a : Fin n → ℝ)
(ha : ∀ i : Fin n, a i ∈ Ioo 0 Real.pi)
(μ : ℝ)
(hμ : μ = ∑ i : Fin n, a i / n)
: (∏ i : Fin n, sin (a i) / (a i) ≤ (sin μ / μ) ^ n)
theorem putnam_1978_a5
(n : ℕ)
(npos : n > 0)
(a : Fin n → ℝ)
(ha : ∀ i : Fin n, a i ∈ Ioo 0 Real.pi)
(μ : ℝ)
(hμ : μ = ∑ i : Fin n, a i / n)
: (∏ i : Fin n, sin (a i) / (a i) ≤ (sin μ / μ) ^ n) := by
  from_input PutnamBenchInput.putnam_1978_a5
end putnam_1978_a5

section putnam_1978_a6
open Set Real
axiom _root_.PutnamBenchInput.putnam_1978_a6
(S : Finset (EuclideanSpace ℝ (Fin 2)))
(n : ℕ)
(hn : n = S.card)
(npos : n > 0)
: ({pair : Set (EuclideanSpace ℝ (Fin 2)) | ∃ P ∈ S, ∃ Q ∈ S, pair = {P, Q} ∧ dist P Q = 1}.ncard < 2 * (n : ℝ) ^ ((3 : ℝ) / 2))
theorem putnam_1978_a6
(S : Finset (EuclideanSpace ℝ (Fin 2)))
(n : ℕ)
(hn : n = S.card)
(npos : n > 0)
: ({pair : Set (EuclideanSpace ℝ (Fin 2)) | ∃ P ∈ S, ∃ Q ∈ S, pair = {P, Q} ∧ dist P Q = 1}.ncard < 2 * (n : ℝ) ^ ((3 : ℝ) / 2)) := by
  from_input PutnamBenchInput.putnam_1978_a6
end putnam_1978_a6

section putnam_1979_a1
axiom putnam_1979_a1_solution : Multiset ℕ
axiom _root_.PutnamBenchInput.putnam_1979_a1
    (P : Multiset ℕ → Prop)
    (hP : ∀ a, P a ↔ Multiset.card a > 0 ∧ (∀ i ∈ a, i > 0) ∧ a.sum = 1979) :
    P putnam_1979_a1_solution ∧ ∀ a : Multiset ℕ, P a → putnam_1979_a1_solution.prod ≥ a.prod
theorem putnam_1979_a1
    (P : Multiset ℕ → Prop)
    (hP : ∀ a, P a ↔ Multiset.card a > 0 ∧ (∀ i ∈ a, i > 0) ∧ a.sum = 1979) :
    P putnam_1979_a1_solution ∧ ∀ a : Multiset ℕ, P a → putnam_1979_a1_solution.prod ≥ a.prod := by
  from_input PutnamBenchInput.putnam_1979_a1
end putnam_1979_a1

section putnam_1979_a2
axiom putnam_1979_a2_solution : ℝ → Prop
axiom _root_.PutnamBenchInput.putnam_1979_a2
: ∀ k : ℝ, (∃ f : ℝ → ℝ, Continuous f ∧ ∀ x : ℝ, f (f x) = k*x^9) ↔ putnam_1979_a2_solution k
theorem putnam_1979_a2
: ∀ k : ℝ, (∃ f : ℝ → ℝ, Continuous f ∧ ∀ x : ℝ, f (f x) = k*x^9) ↔ putnam_1979_a2_solution k := by
  from_input PutnamBenchInput.putnam_1979_a2
end putnam_1979_a2

section putnam_1979_a3
axiom putnam_1979_a3_solution : (ℝ × ℝ) → Prop
axiom _root_.PutnamBenchInput.putnam_1979_a3
(x : ℕ → ℝ)
(hx : ∀ n : ℕ, x n ≠ 0 ∧ (n ≥ 3 → x n = (x (n - 2))*(x (n - 1))/(2*(x (n - 2)) - (x (n - 1)))))
: (∀ m : ℕ, ∃ n : ℕ, n > m ∧ ∃ a : ℤ, a = x n) ↔ putnam_1979_a3_solution (x 1, x 2)
theorem putnam_1979_a3
(x : ℕ → ℝ)
(hx : ∀ n : ℕ, x n ≠ 0 ∧ (n ≥ 3 → x n = (x (n - 2))*(x (n - 1))/(2*(x (n - 2)) - (x (n - 1)))))
: (∀ m : ℕ, ∃ n : ℕ, n > m ∧ ∃ a : ℤ, a = x n) ↔ putnam_1979_a3_solution (x 1, x 2) := by
  from_input PutnamBenchInput.putnam_1979_a3
end putnam_1979_a3

section putnam_1979_a4
open Set
axiom putnam_1979_a4_solution : Prop
axiom _root_.PutnamBenchInput.putnam_1979_a4
    (A : Finset (Fin 2 → ℝ) × Finset (Fin 2 → ℝ) → Prop)
    (hA : A = fun (R, B) => R.card = B.card ∧ R ∩ B = ∅ ∧
      ∀ u : Finset (Fin 2 → ℝ), u ⊆ R ∪ B → u.card = 3 → ¬Collinear ℝ (u : Set (Fin 2 → ℝ)))
    (w : (Fin 2 → ℝ) × (Fin 2 → ℝ) → ℝ → (Fin 2 → ℝ))
    (hw : w = fun (P, Q) => fun x : ℝ => fun i : Fin 2 => x * P i + (1 - x) * Q i) :
    putnam_1979_a4_solution ↔
      (∀ R B, A (R, B) →
        ∃ v : Finset ((Fin 2 → ℝ) × (Fin 2 → ℝ)),
          (∀ L ∈ v, ∀ M ∈ v, L ≠ M → ∀ x ∈ Icc 0 1, ∀ y ∈ Icc 0 1,
          Real.sqrt ((w (L.1, L.2) x 0 - w (M.1, M.2) y 0)^2 + (w (L.1, L.2) x 1 - w (M.1, M.2) y 1)^2) ≠ 0) ∧
        v.card = R.card ∧ ∀ L ∈ v, L.1 ∈ R ∧ L.2 ∈ B)
theorem putnam_1979_a4
    (A : Finset (Fin 2 → ℝ) × Finset (Fin 2 → ℝ) → Prop)
    (hA : A = fun (R, B) => R.card = B.card ∧ R ∩ B = ∅ ∧
      ∀ u : Finset (Fin 2 → ℝ), u ⊆ R ∪ B → u.card = 3 → ¬Collinear ℝ (u : Set (Fin 2 → ℝ)))
    (w : (Fin 2 → ℝ) × (Fin 2 → ℝ) → ℝ → (Fin 2 → ℝ))
    (hw : w = fun (P, Q) => fun x : ℝ => fun i : Fin 2 => x * P i + (1 - x) * Q i) :
    putnam_1979_a4_solution ↔
      (∀ R B, A (R, B) →
        ∃ v : Finset ((Fin 2 → ℝ) × (Fin 2 → ℝ)),
          (∀ L ∈ v, ∀ M ∈ v, L ≠ M → ∀ x ∈ Icc 0 1, ∀ y ∈ Icc 0 1,
          Real.sqrt ((w (L.1, L.2) x 0 - w (M.1, M.2) y 0)^2 + (w (L.1, L.2) x 1 - w (M.1, M.2) y 1)^2) ≠ 0) ∧
        v.card = R.card ∧ ∀ L ∈ v, L.1 ∈ R ∧ L.2 ∈ B) := by
  from_input PutnamBenchInput.putnam_1979_a4
end putnam_1979_a4

section putnam_1979_a5
open Set
axiom _root_.PutnamBenchInput.putnam_1979_a5
(S : ℝ → ℕ → ℤ)
(hS : S = fun x : ℝ => fun n : ℕ => Int.floor (n*x))
(P : ℝ → Prop)
(hP : ∀ x, P x ↔ x^3 - 10*x^2 + 29*x - 25 = 0)
: ∃ α β : ℝ, α ≠ β ∧ P α ∧ P β ∧ ∀ n : ℕ, ∃ m : ℤ, m > n ∧ ∃ c d : ℕ, S α c = m ∧ S β d = m
theorem putnam_1979_a5
(S : ℝ → ℕ → ℤ)
(hS : S = fun x : ℝ => fun n : ℕ => Int.floor (n*x))
(P : ℝ → Prop)
(hP : ∀ x, P x ↔ x^3 - 10*x^2 + 29*x - 25 = 0)
: ∃ α β : ℝ, α ≠ β ∧ P α ∧ P β ∧ ∀ n : ℕ, ∃ m : ℤ, m > n ∧ ∃ c d : ℕ, S α c = m ∧ S β d = m := by
  from_input PutnamBenchInput.putnam_1979_a5
end putnam_1979_a5

section putnam_1979_a6
open Set
axiom _root_.PutnamBenchInput.putnam_1979_a6
(n : ℕ)
(p : ℕ → ℝ)
(hp : ∀ i ∈ Finset.range n, p i ∈ Icc 0 1)
: ∃ x ∈ Icc 0 1, (∀ i ∈ Finset.range n, x ≠ p i) ∧ ∑ i ∈ Finset.range n, 1/|x - p i| ≤ 8*n*∑ i ∈ Finset.range n, (1 : ℝ)/(2*i + 1)
theorem putnam_1979_a6
(n : ℕ)
(p : ℕ → ℝ)
(hp : ∀ i ∈ Finset.range n, p i ∈ Icc 0 1)
: ∃ x ∈ Icc 0 1, (∀ i ∈ Finset.range n, x ≠ p i) ∧ ∑ i ∈ Finset.range n, 1/|x - p i| ≤ 8*n*∑ i ∈ Finset.range n, (1 : ℝ)/(2*i + 1) := by
  from_input PutnamBenchInput.putnam_1979_a6
end putnam_1979_a6

end PutnamBench
