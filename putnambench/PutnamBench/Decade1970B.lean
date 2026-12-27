import Mathlib
import PutnamBench.Base

set_option autoImplicit false
set_option linter.unusedVariables false

-- Problems of PutnamBench (trishullab/PutnamBench, commit 5fb50bb, lean4/src), the 1970s, part B, written by make.py.
-- The axioms only give the theorems a type to be read, and stand for the answers the benchmark leaves
-- unknown; no problem is solved here.

namespace PutnamBench

section putnam_1970_b1
open Metric Set EuclideanGeometry Filter Topology
axiom putnam_1970_b1_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_1970_b1
: Tendsto (fun n => 1/(n^4) * ∏ i ∈ Finset.Icc (1 : ℤ) (2*n), ((n^2 + i^2) : ℝ)^((1 : ℝ)/n)) atTop (𝓝 putnam_1970_b1_solution)
theorem putnam_1970_b1
: Tendsto (fun n => 1/(n^4) * ∏ i ∈ Finset.Icc (1 : ℤ) (2*n), ((n^2 + i^2) : ℝ)^((1 : ℝ)/n)) atTop (𝓝 putnam_1970_b1_solution) := by
  from_input PutnamBenchInput.putnam_1970_b1
end putnam_1970_b1

section putnam_1970_b2
open Metric Set EuclideanGeometry Filter Topology
axiom _root_.PutnamBenchInput.putnam_1970_b2
(T : ℝ)
(H : Polynomial ℝ)
(hT : T > 0)
(hH : H.degree ≤ 3)
: (H.eval (-T / Real.sqrt 3) + H.eval (T / Real.sqrt 3))/2 = ⨍ t in Set.Icc (-T) T, H.eval t
theorem putnam_1970_b2
(T : ℝ)
(H : Polynomial ℝ)
(hT : T > 0)
(hH : H.degree ≤ 3)
: (H.eval (-T / Real.sqrt 3) + H.eval (T / Real.sqrt 3))/2 = ⨍ t in Set.Icc (-T) T, H.eval t := by
  from_input PutnamBenchInput.putnam_1970_b2
end putnam_1970_b2

section putnam_1970_b3
open Metric Set EuclideanGeometry Filter Topology
axiom _root_.PutnamBenchInput.putnam_1970_b3
(S : Set (ℝ × ℝ))
(a b : ℝ)
(hab : a < b)
(hS : ∀ s ∈ S, s.1 ∈ Ioo a b)
(hSclosed : IsClosed S)
: IsClosed {y | ∃ x : ℝ, ⟨x,y⟩ ∈ S}
theorem putnam_1970_b3
(S : Set (ℝ × ℝ))
(a b : ℝ)
(hab : a < b)
(hS : ∀ s ∈ S, s.1 ∈ Ioo a b)
(hSclosed : IsClosed S)
: IsClosed {y | ∃ x : ℝ, ⟨x,y⟩ ∈ S} := by
  from_input PutnamBenchInput.putnam_1970_b3
end putnam_1970_b3

section putnam_1970_b4
open Metric Set EuclideanGeometry Filter Topology
axiom _root_.PutnamBenchInput.putnam_1970_b4
(x : ℝ → ℝ)
(hdiff : DifferentiableOn ℝ x (Set.Icc 0 1) ∧ DifferentiableOn ℝ (deriv x) (Set.Icc 0 1))
(hx : x 1 - x 0 = 1)
(hv : deriv x 0 = 0 ∧ deriv x 1 = 0)
(hs : ∀ t ∈ Set.Ioo 0 1, |deriv x t| ≤ 3/2)
: ∃ t ∈ Set.Icc 0 1, |(deriv (deriv x)) t| ≥ 9/2
theorem putnam_1970_b4
(x : ℝ → ℝ)
(hdiff : DifferentiableOn ℝ x (Set.Icc 0 1) ∧ DifferentiableOn ℝ (deriv x) (Set.Icc 0 1))
(hx : x 1 - x 0 = 1)
(hv : deriv x 0 = 0 ∧ deriv x 1 = 0)
(hs : ∀ t ∈ Set.Ioo 0 1, |deriv x t| ≤ 3/2)
: ∃ t ∈ Set.Icc 0 1, |(deriv (deriv x)) t| ≥ 9/2 := by
  from_input PutnamBenchInput.putnam_1970_b4
end putnam_1970_b4

section putnam_1970_b5
open Metric Set EuclideanGeometry Filter Topology
axiom _root_.PutnamBenchInput.putnam_1970_b5
(ramp : ℤ → (ℝ → ℝ))
(ramp_def : ramp = fun (n : ℤ) => (fun (x : ℝ) => if x ≤ -n then (-n : ℝ) else (if -n < x ∧ x ≤ n then x else (n : ℝ))))
(F : ℝ → ℝ)
: Continuous F ↔ (∀ n : ℕ, Continuous ((ramp n) ∘ F))
theorem putnam_1970_b5
(ramp : ℤ → (ℝ → ℝ))
(ramp_def : ramp = fun (n : ℤ) => (fun (x : ℝ) => if x ≤ -n then (-n : ℝ) else (if -n < x ∧ x ≤ n then x else (n : ℝ))))
(F : ℝ → ℝ)
: Continuous F ↔ (∀ n : ℕ, Continuous ((ramp n) ∘ F)) := by
  from_input PutnamBenchInput.putnam_1970_b5
end putnam_1970_b5

section putnam_1970_b6
open Metric Set EuclideanGeometry Filter Topology
axiom _root_.PutnamBenchInput.putnam_1970_b6
(L : ZMod 4 → (EuclideanSpace ℝ (Fin 2)))
(S : Set (EuclideanSpace ℝ (Fin 2)))
(S_def : S = {L i | i : ZMod 4})
(hSquad : S.ncard = 4 ∧ ∀ s ⊆ S, s.ncard = 3 → ¬ Collinear ℝ s)
(hlens : dist (L 0) (L 1) > 0 ∧ dist (L 1) (L 2) > 0 ∧ dist (L 2) (L 3) > 0 ∧ dist (L 3) (L 0) > 0)
(horder : ∀ i : ZMod 4, segment ℝ (L i) (L (i + 1)) ∩ interior (convexHull ℝ S) = ∅)
(hcircum : ∃ (O: EuclideanSpace ℝ (Fin 2)) (r : ℝ), O ∈ convexHull ℝ S ∧ r > 0 ∧ ∀ i : ZMod 4,
∃! I : EuclideanSpace ℝ (Fin 2), Collinear ℝ {I, L i, L (i + 1)} ∧ dist O I = r)
(harea : (MeasureTheory.volume (convexHull ℝ S)).toReal =
Real.sqrt (dist (L 0) (L 1) * dist (L 1) (L 2) * dist (L 2) (L 3) * dist (L 3) (L 0)))
: Cospherical S
theorem putnam_1970_b6
(L : ZMod 4 → (EuclideanSpace ℝ (Fin 2)))
(S : Set (EuclideanSpace ℝ (Fin 2)))
(S_def : S = {L i | i : ZMod 4})
(hSquad : S.ncard = 4 ∧ ∀ s ⊆ S, s.ncard = 3 → ¬ Collinear ℝ s)
(hlens : dist (L 0) (L 1) > 0 ∧ dist (L 1) (L 2) > 0 ∧ dist (L 2) (L 3) > 0 ∧ dist (L 3) (L 0) > 0)
(horder : ∀ i : ZMod 4, segment ℝ (L i) (L (i + 1)) ∩ interior (convexHull ℝ S) = ∅)
(hcircum : ∃ (O: EuclideanSpace ℝ (Fin 2)) (r : ℝ), O ∈ convexHull ℝ S ∧ r > 0 ∧ ∀ i : ZMod 4,
∃! I : EuclideanSpace ℝ (Fin 2), Collinear ℝ {I, L i, L (i + 1)} ∧ dist O I = r)
(harea : (MeasureTheory.volume (convexHull ℝ S)).toReal =
Real.sqrt (dist (L 0) (L 1) * dist (L 1) (L 2) * dist (L 2) (L 3) * dist (L 3) (L 0)))
: Cospherical S := by
  from_input PutnamBenchInput.putnam_1970_b6
end putnam_1970_b6

section putnam_1971_b1
open Set MvPolynomial
axiom _root_.PutnamBenchInput.putnam_1971_b1
(S : Type*) [Mul S]
(hself : ∀ x : S, x * x = x)
(h2 : ∀ x y z : S, (x * y) * z = (y * z) * x)
: (∀ x y z : S, (x * y) * z = x * (y * z)) ∧ (∀ x y : S, x * y = y * x)
theorem putnam_1971_b1
(S : Type*) [Mul S]
(hself : ∀ x : S, x * x = x)
(h2 : ∀ x y z : S, (x * y) * z = (y * z) * x)
: (∀ x y z : S, (x * y) * z = x * (y * z)) ∧ (∀ x y : S, x * y = y * x) := by
  from_input PutnamBenchInput.putnam_1971_b1
end putnam_1971_b1

section putnam_1971_b2
open Set MvPolynomial
axiom putnam_1971_b2_solution : Set (ℝ → ℝ)
axiom _root_.PutnamBenchInput.putnam_1971_b2
(S : Set ℝ)
(hS : S = univ \ {0, 1})
(P : (ℝ → ℝ) → Prop)
(hP : P = fun (F : ℝ → ℝ) => ∀ x ∈ S, F x + F ((x - 1)/x) = 1 + x)
: (∀ F ∈ putnam_1971_b2_solution, P F) ∧ ∀ f : ℝ → ℝ, P f → ∃ F ∈ putnam_1971_b2_solution, (∀ x ∈ S, f x = F x)
theorem putnam_1971_b2
(S : Set ℝ)
(hS : S = univ \ {0, 1})
(P : (ℝ → ℝ) → Prop)
(hP : P = fun (F : ℝ → ℝ) => ∀ x ∈ S, F x + F ((x - 1)/x) = 1 + x)
: (∀ F ∈ putnam_1971_b2_solution, P F) ∧ ∀ f : ℝ → ℝ, P f → ∃ F ∈ putnam_1971_b2_solution, (∀ x ∈ S, f x = F x) := by
  from_input PutnamBenchInput.putnam_1971_b2
end putnam_1971_b2

section putnam_1971_b3
open Set MvPolynomial
axiom _root_.PutnamBenchInput.putnam_1971_b3
(T : ℝ)
(hT : T > 0)
: MeasureTheory.volume {t : ℝ | t ≥ T ∧ Nat.floor t = 2 * (Nat.floor (t - T))} = 1
theorem putnam_1971_b3
(T : ℝ)
(hT : T > 0)
: MeasureTheory.volume {t : ℝ | t ≥ T ∧ Nat.floor t = 2 * (Nat.floor (t - T))} = 1 := by
  from_input PutnamBenchInput.putnam_1971_b3
end putnam_1971_b3

section putnam_1971_b6
open Set MvPolynomial
axiom _root_.PutnamBenchInput.putnam_1971_b6
(δ : ℤ → ℤ)
(hδ : δ = fun n => sSup {t | Odd t ∧ t ∣ n})
: ∀ x : ℤ, x > 0 → |∑ i ∈ Finset.Icc 1 x, (δ i)/(i : ℚ) - 2*x/3| < 1
theorem putnam_1971_b6
(δ : ℤ → ℤ)
(hδ : δ = fun n => sSup {t | Odd t ∧ t ∣ n})
: ∀ x : ℤ, x > 0 → |∑ i ∈ Finset.Icc 1 x, (δ i)/(i : ℚ) - 2*x/3| < 1 := by
  from_input PutnamBenchInput.putnam_1971_b6
end putnam_1971_b6

section putnam_1972_b1
open EuclideanGeometry Filter Topology Set MeasureTheory Metric
axiom _root_.PutnamBenchInput.putnam_1972_b1
(S : ℝ → ℝ)
(hS : S = fun (x : ℝ) => ∑' n : ℕ, x^n * (x - 1)^(2*n) / (Nat.factorial n))
(p : ℕ → ℝ)
(hp : ∃ a : ℝ, a > 0 ∧ ∀ x ∈ ball 0 a, ∑' n : ℕ, (p n)*x^n = S x)
: ¬∃ n : ℕ, p n = 0 ∧ p (n + 1) = 0 ∧ p (n + 2) = 0
theorem putnam_1972_b1
(S : ℝ → ℝ)
(hS : S = fun (x : ℝ) => ∑' n : ℕ, x^n * (x - 1)^(2*n) / (Nat.factorial n))
(p : ℕ → ℝ)
(hp : ∃ a : ℝ, a > 0 ∧ ∀ x ∈ ball 0 a, ∑' n : ℕ, (p n)*x^n = S x)
: ¬∃ n : ℕ, p n = 0 ∧ p (n + 1) = 0 ∧ p (n + 2) = 0 := by
  from_input PutnamBenchInput.putnam_1972_b1
end putnam_1972_b1

section putnam_1972_b2
open EuclideanGeometry Filter Topology Set MeasureTheory Metric
axiom putnam_1972_b2_solution : ℝ → ℝ → ℝ
axiom _root_.PutnamBenchInput.putnam_1972_b2
    (s v : ℝ)
    (hs : s > 0)
    (hv : v > 0)
    (valid : ℝ → (ℝ → ℝ) → Prop)
    (hvalid : ∀ t x, valid t x ↔
      DifferentiableOn ℝ x (Set.Icc 0 t) ∧ DifferentiableOn ℝ (deriv x) (Set.Icc 0 t) ∧
      AntitoneOn (deriv (deriv x)) (Set.Icc 0 t) ∧
      deriv x 0 = 0 ∧ deriv x t = v ∧ x t - x 0 = s)
    : IsGreatest {t | ∃ x : ℝ → ℝ, valid t x} (putnam_1972_b2_solution s v)
theorem putnam_1972_b2
    (s v : ℝ)
    (hs : s > 0)
    (hv : v > 0)
    (valid : ℝ → (ℝ → ℝ) → Prop)
    (hvalid : ∀ t x, valid t x ↔
      DifferentiableOn ℝ x (Set.Icc 0 t) ∧ DifferentiableOn ℝ (deriv x) (Set.Icc 0 t) ∧
      AntitoneOn (deriv (deriv x)) (Set.Icc 0 t) ∧
      deriv x 0 = 0 ∧ deriv x t = v ∧ x t - x 0 = s)
    : IsGreatest {t | ∃ x : ℝ → ℝ, valid t x} (putnam_1972_b2_solution s v) := by
  from_input PutnamBenchInput.putnam_1972_b2
end putnam_1972_b2

section putnam_1972_b3
open EuclideanGeometry Filter Topology Set MeasureTheory Metric
axiom _root_.PutnamBenchInput.putnam_1972_b3
(G : Type*) [Group G]
(A B : G)
(hab : A * B * A = B * A^2 * B ∧ A^3 = 1 ∧ (∃ n : ℤ, n > 0 ∧ B^(2*n - 1) = 1))
: B = 1
theorem putnam_1972_b3
(G : Type*) [Group G]
(A B : G)
(hab : A * B * A = B * A^2 * B ∧ A^3 = 1 ∧ (∃ n : ℤ, n > 0 ∧ B^(2*n - 1) = 1))
: B = 1 := by
  from_input PutnamBenchInput.putnam_1972_b3
end putnam_1972_b3

section putnam_1972_b4
open EuclideanGeometry Filter Topology Set MeasureTheory Metric
axiom _root_.PutnamBenchInput.putnam_1972_b4
(n : ℕ)
(hn : n > 1)
(vars : ℤ → ℤ → ℤ → (Fin 3 → ℤ))
(hvars : vars = fun a b c ↦ fun i ↦ ite (i = 0) a (ite (i = 1) b c))
: ∃ P : MvPolynomial (Fin 3) ℤ, ∀ x : ℤ, x = MvPolynomial.eval (vars (x^n) (x^(n+1)) (x + x^(n+2))) P
theorem putnam_1972_b4
(n : ℕ)
(hn : n > 1)
(vars : ℤ → ℤ → ℤ → (Fin 3 → ℤ))
(hvars : vars = fun a b c ↦ fun i ↦ ite (i = 0) a (ite (i = 1) b c))
: ∃ P : MvPolynomial (Fin 3) ℤ, ∀ x : ℤ, x = MvPolynomial.eval (vars (x^n) (x^(n+1)) (x + x^(n+2))) P := by
  from_input PutnamBenchInput.putnam_1972_b4
end putnam_1972_b4

section putnam_1972_b5
open EuclideanGeometry Set Metric
axiom _root_.PutnamBenchInput.putnam_1972_b5
(A B C D : EuclideanSpace ℝ (Fin 3))
(hnonplanar : ¬Coplanar ℝ {A, B, C, D})
(hangles : ∠ A B C = ∠ C D A ∧ ∠ B C D = ∠ D A B)
: dist A B = dist C D ∧ dist B C = dist D A
theorem putnam_1972_b5
(A B C D : EuclideanSpace ℝ (Fin 3))
(hnonplanar : ¬Coplanar ℝ {A, B, C, D})
(hangles : ∠ A B C = ∠ C D A ∧ ∠ B C D = ∠ D A B)
: dist A B = dist C D ∧ dist B C = dist D A := by
  from_input PutnamBenchInput.putnam_1972_b5
end putnam_1972_b5

section putnam_1972_b6
open EuclideanGeometry Filter Topology Set MeasureTheory Metric
axiom _root_.PutnamBenchInput.putnam_1972_b6
(k : ℕ)
(hk : k ≥ 1)
(n : Fin k → ℤ)
(hn : ∀ i : Fin k, n i > 0)
(hn' : ∀ i j : Fin k, i < j → n i < n j)
(zpoly : ℂ → ℂ)
(hzpoly : zpoly = fun z => 1 + ∑ i : Fin k, z^(n i))
: ∀ z : ℂ, z ∈ ball 0 ((Real.sqrt 5 - 1)/2) → zpoly z ≠ 0
theorem putnam_1972_b6
(k : ℕ)
(hk : k ≥ 1)
(n : Fin k → ℤ)
(hn : ∀ i : Fin k, n i > 0)
(hn' : ∀ i j : Fin k, i < j → n i < n j)
(zpoly : ℂ → ℂ)
(hzpoly : zpoly = fun z => 1 + ∑ i : Fin k, z^(n i))
: ∀ z : ℂ, z ∈ ball 0 ((Real.sqrt 5 - 1)/2) → zpoly z ≠ 0 := by
  from_input PutnamBenchInput.putnam_1972_b6
end putnam_1972_b6

section putnam_1973_b1
open Nat Set MeasureTheory Topology Filter
axiom _root_.PutnamBenchInput.putnam_1973_b1
(n : ℕ)
(a : Finset.Icc 1 (2 * n + 1) → ℤ)
(h_remove : ∀ S : Finset (Finset.Icc 1 (2 * n + 1)), S.card = 2*n → ∃ T, T ⊆ S ∧ T.card = n ∧ ∑ i ∈ T, a i = ∑ i ∈ (S \ T), a i)
: ∀ i j : Finset.Icc 1 (2 * n + 1), a i = a j
theorem putnam_1973_b1
(n : ℕ)
(a : Finset.Icc 1 (2 * n + 1) → ℤ)
(h_remove : ∀ S : Finset (Finset.Icc 1 (2 * n + 1)), S.card = 2*n → ∃ T, T ⊆ S ∧ T.card = n ∧ ∑ i ∈ T, a i = ∑ i ∈ (S \ T), a i)
: ∀ i j : Finset.Icc 1 (2 * n + 1), a i = a j := by
  from_input PutnamBenchInput.putnam_1973_b1
end putnam_1973_b1

section putnam_1973_b2
open Nat Set MeasureTheory Topology Filter
axiom _root_.PutnamBenchInput.putnam_1973_b2
(z : ℂ)
(hzrat : ∃ q1 q2 : ℚ, z.re = q1 ∧ z.im = q2)
(hznorm : ‖z‖ = 1)
: ∀ n : ℤ, ∃ q : ℚ, ‖z^(2*n) - 1‖ = q
theorem putnam_1973_b2
(z : ℂ)
(hzrat : ∃ q1 q2 : ℚ, z.re = q1 ∧ z.im = q2)
(hznorm : ‖z‖ = 1)
: ∀ n : ℤ, ∃ q : ℚ, ‖z^(2*n) - 1‖ = q := by
  from_input PutnamBenchInput.putnam_1973_b2
end putnam_1973_b2

section putnam_1973_b3
open Nat Set MeasureTheory Topology Filter
axiom _root_.PutnamBenchInput.putnam_1973_b3
(p : ℕ)
(pgt1 : p > 1)
(hprime : ∀ x ∈ Set.Ico 0 p, Nat.Prime (x^2 - x + p))
: ∃! triple : ℤ × ℤ × ℤ, let (a,b,c) := triple; b^2 - 4*a*c = 1 - 4*p ∧ 0 < a ∧ a ≤ c ∧ -a ≤ b ∧ b < a
theorem putnam_1973_b3
(p : ℕ)
(pgt1 : p > 1)
(hprime : ∀ x ∈ Set.Ico 0 p, Nat.Prime (x^2 - x + p))
: ∃! triple : ℤ × ℤ × ℤ, let (a,b,c) := triple; b^2 - 4*a*c = 1 - 4*p ∧ 0 < a ∧ a ≤ c ∧ -a ≤ b ∧ b < a := by
  from_input PutnamBenchInput.putnam_1973_b3
end putnam_1973_b3

section putnam_1973_b4
open Nat Set MeasureTheory Topology Filter
axiom putnam_1973_b4_solution : ℝ → ℝ
axiom _root_.PutnamBenchInput.putnam_1973_b4
(f : ℝ → ℝ)
(hprop : (ℝ → ℝ) → Prop)
(hprop_def : hprop = fun g => ContDiff ℝ 1 g ∧ (∀ x : ℝ, 0 < deriv g x ∧ deriv g x ≤ 1) ∧ g 0 = 0)
(hf : hprop f)
: (∫ x in Icc 0 1, f x)^2 ≥ ∫ x in Icc 0 1, (f x)^3 ∧ (hprop putnam_1973_b4_solution ∧ (∫ x in Icc 0 1, putnam_1973_b4_solution x)^2 = ∫ x in Icc 0 1, (putnam_1973_b4_solution x)^3)
theorem putnam_1973_b4
(f : ℝ → ℝ)
(hprop : (ℝ → ℝ) → Prop)
(hprop_def : hprop = fun g => ContDiff ℝ 1 g ∧ (∀ x : ℝ, 0 < deriv g x ∧ deriv g x ≤ 1) ∧ g 0 = 0)
(hf : hprop f)
: (∫ x in Icc 0 1, f x)^2 ≥ ∫ x in Icc 0 1, (f x)^3 ∧ (hprop putnam_1973_b4_solution ∧ (∫ x in Icc 0 1, putnam_1973_b4_solution x)^2 = ∫ x in Icc 0 1, (putnam_1973_b4_solution x)^3) := by
  from_input PutnamBenchInput.putnam_1973_b4
end putnam_1973_b4

section putnam_1974_b1
open Set Nat Polynomial
axiom putnam_1974_b1_solution : (Fin 5 → EuclideanSpace ℝ (Fin 2)) → Prop
axiom _root_.PutnamBenchInput.putnam_1974_b1
    (d : (Fin 5 → EuclideanSpace ℝ (Fin 2)) → ℝ)
    (d_def : ∀ p, d p = ∑ ⟨i, j⟩ : Fin 5 × Fin 5, if i < j then dist (p i) (p j) else 0)
    (p : Fin 5 → EuclideanSpace ℝ (Fin 2))
    (hp : ∀ i, ‖p i‖ = 1) :
    d p = sSup {d q | (q) (hq : ∀ i, ‖q i‖ = 1)} ↔ putnam_1974_b1_solution p
theorem putnam_1974_b1
    (d : (Fin 5 → EuclideanSpace ℝ (Fin 2)) → ℝ)
    (d_def : ∀ p, d p = ∑ ⟨i, j⟩ : Fin 5 × Fin 5, if i < j then dist (p i) (p j) else 0)
    (p : Fin 5 → EuclideanSpace ℝ (Fin 2))
    (hp : ∀ i, ‖p i‖ = 1) :
    d p = sSup {d q | (q) (hq : ∀ i, ‖q i‖ = 1)} ↔ putnam_1974_b1_solution p := by
  from_input PutnamBenchInput.putnam_1974_b1
end putnam_1974_b1

section putnam_1974_b2
open Set Nat Polynomial Filter Topology
axiom _root_.PutnamBenchInput.putnam_1974_b2
(y : ℝ → ℝ)
(ycontdiff : ContDiff ℝ 1 y)
(limy : Tendsto (fun x : ℝ => (deriv y x)^2 + (y x)^3) atTop (𝓝 0))
: Tendsto y atTop (𝓝 0) ∧ Tendsto (deriv y) atTop (𝓝 0)
theorem putnam_1974_b2
(y : ℝ → ℝ)
(ycontdiff : ContDiff ℝ 1 y)
(limy : Tendsto (fun x : ℝ => (deriv y x)^2 + (y x)^3) atTop (𝓝 0))
: Tendsto y atTop (𝓝 0) ∧ Tendsto (deriv y) atTop (𝓝 0) := by
  from_input PutnamBenchInput.putnam_1974_b2
end putnam_1974_b2

section putnam_1974_b3
open Set Nat Polynomial Filter Topology
axiom _root_.PutnamBenchInput.putnam_1974_b3
(α : ℝ)
(ha : Real.cos (Real.pi * α) = (1 : ℝ)/3)
: Irrational α
theorem putnam_1974_b3
(α : ℝ)
(ha : Real.cos (Real.pi * α) = (1 : ℝ)/3)
: Irrational α := by
  from_input PutnamBenchInput.putnam_1974_b3
end putnam_1974_b3

section putnam_1974_b4
open Set Nat Polynomial Filter Topology
axiom _root_.PutnamBenchInput.putnam_1974_b4
(f : ℝ × ℝ → ℝ)
(hfcontx : ∀ y : ℝ, Continuous (fun x => f ⟨x, y⟩))
(hfconty : ∀ x : ℝ, Continuous (fun y => f ⟨x, y⟩))
: ∃ g : ℕ → (ℝ × ℝ → ℝ), (∀ n : ℕ, Continuous (g n)) ∧ (∀ x y : ℝ, Tendsto (fun n => g n ⟨x, y⟩) atTop (𝓝 (f ⟨x, y⟩)))
theorem putnam_1974_b4
(f : ℝ × ℝ → ℝ)
(hfcontx : ∀ y : ℝ, Continuous (fun x => f ⟨x, y⟩))
(hfconty : ∀ x : ℝ, Continuous (fun y => f ⟨x, y⟩))
: ∃ g : ℕ → (ℝ × ℝ → ℝ), (∀ n : ℕ, Continuous (g n)) ∧ (∀ x y : ℝ, Tendsto (fun n => g n ⟨x, y⟩) atTop (𝓝 (f ⟨x, y⟩))) := by
  from_input PutnamBenchInput.putnam_1974_b4
end putnam_1974_b4

section putnam_1974_b5
open Set Nat Polynomial Filter Topology
axiom _root_.PutnamBenchInput.putnam_1974_b5
: ∀ n ≥ 0, ∑ i ∈ Finset.Icc (0 : ℕ) n, (n^i : ℝ)/(Nat.factorial i) > (Real.exp n)/2
theorem putnam_1974_b5
: ∀ n ≥ 0, ∑ i ∈ Finset.Icc (0 : ℕ) n, (n^i : ℝ)/(Nat.factorial i) > (Real.exp n)/2 := by
  from_input PutnamBenchInput.putnam_1974_b5
end putnam_1974_b5

section putnam_1974_b6
open Set Nat Polynomial Filter Topology
axiom putnam_1974_b6_solution : (ℕ × ℕ × ℕ)
axiom _root_.PutnamBenchInput.putnam_1974_b6
(n : ℤ)
(hn : n = 1000)
(count0 count1 count2 : ℕ)
(hcount0 : count0 = {S | S ⊆ Finset.Icc 1 n ∧ S.card ≡ 0 [MOD 3]}.ncard)
(hcount1 : count1 = {S | S ⊆ Finset.Icc 1 n ∧ S.card ≡ 1 [MOD 3]}.ncard)
(hcount2 : count2 = {S | S ⊆ Finset.Icc 1 n ∧ S.card ≡ 2 [MOD 3]}.ncard)
: (count0, count1, count2) = putnam_1974_b6_solution
theorem putnam_1974_b6
(n : ℤ)
(hn : n = 1000)
(count0 count1 count2 : ℕ)
(hcount0 : count0 = {S | S ⊆ Finset.Icc 1 n ∧ S.card ≡ 0 [MOD 3]}.ncard)
(hcount1 : count1 = {S | S ⊆ Finset.Icc 1 n ∧ S.card ≡ 1 [MOD 3]}.ncard)
(hcount2 : count2 = {S | S ⊆ Finset.Icc 1 n ∧ S.card ≡ 2 [MOD 3]}.ncard)
: (count0, count1, count2) = putnam_1974_b6_solution := by
  from_input PutnamBenchInput.putnam_1974_b6
end putnam_1974_b6

section putnam_1975_b1
open Polynomial Real Complex
axiom putnam_1975_b1_solution : ℤ
axiom _root_.PutnamBenchInput.putnam_1975_b1
(H : Set (ℤ × ℤ))
(hH : H = {(x, y) : (ℤ × ℤ) | ∃ u v w : ℤ, (x, y) = (u*3 + v*4 + w*5, u*8 + v*(-1) + w*4)})
: (∃ b : ℤ, H = {(x, y) : (ℤ × ℤ) | ∃ u v : ℤ, (x, y) = (u, u*b + v*putnam_1975_b1_solution)}) ∧ putnam_1975_b1_solution > 0
theorem putnam_1975_b1
(H : Set (ℤ × ℤ))
(hH : H = {(x, y) : (ℤ × ℤ) | ∃ u v w : ℤ, (x, y) = (u*3 + v*4 + w*5, u*8 + v*(-1) + w*4)})
: (∃ b : ℤ, H = {(x, y) : (ℤ × ℤ) | ∃ u v : ℤ, (x, y) = (u, u*b + v*putnam_1975_b1_solution)}) ∧ putnam_1975_b1_solution > 0 := by
  from_input PutnamBenchInput.putnam_1975_b1
end putnam_1975_b1

section putnam_1975_b2
open Polynomial Real Complex Matrix Filter Topology
axiom _root_.PutnamBenchInput.putnam_1975_b2
(slab : (Fin 3 → ℝ) → ℝ → ℝ → Set (Fin 3 → ℝ))
(hslab : slab = fun normal offset thickness => {x : Fin 3 → ℝ | offset < normal ⬝ᵥ x ∧ normal ⬝ᵥ x < offset + thickness})
(normals : ℕ → (Fin 3 → ℝ))
(offsets : ℕ → ℝ)
(thicknesses : ℕ → ℝ)
(hnormalsunit : ∀ i : ℕ, ‖normals i‖ = 1)
(hthicknessespos : ∀ i : ℕ, thicknesses i > 0)
(hthicknessesconv : ∃ C : ℝ, Tendsto (fun i : ℕ => ∑ j ∈ Finset.range i, thicknesses j) atTop (𝓝 C))
: Set.univ ≠ ⋃ i : ℕ, slab (normals i) (offsets i) (thicknesses i)
theorem putnam_1975_b2
(slab : (Fin 3 → ℝ) → ℝ → ℝ → Set (Fin 3 → ℝ))
(hslab : slab = fun normal offset thickness => {x : Fin 3 → ℝ | offset < normal ⬝ᵥ x ∧ normal ⬝ᵥ x < offset + thickness})
(normals : ℕ → (Fin 3 → ℝ))
(offsets : ℕ → ℝ)
(thicknesses : ℕ → ℝ)
(hnormalsunit : ∀ i : ℕ, ‖normals i‖ = 1)
(hthicknessespos : ∀ i : ℕ, thicknesses i > 0)
(hthicknessesconv : ∃ C : ℝ, Tendsto (fun i : ℕ => ∑ j ∈ Finset.range i, thicknesses j) atTop (𝓝 C))
: Set.univ ≠ ⋃ i : ℕ, slab (normals i) (offsets i) (thicknesses i) := by
  from_input PutnamBenchInput.putnam_1975_b2
end putnam_1975_b2

section putnam_1975_b3
open Polynomial Real Complex Matrix Filter Topology Multiset
axiom putnam_1975_b3_solution : ℕ → ℝ
axiom _root_.PutnamBenchInput.putnam_1975_b3
: ∀ k : ℕ, k > 0 → (∀ a : Multiset ℝ, (∀ i ∈ a, i > 0) ∧ card a ≥ k →
(esymm a k)/(esymm a 1)^k ≤ putnam_1975_b3_solution k) ∧
∀ M : ℝ, M < putnam_1975_b3_solution k → (∃ a : Multiset ℝ, (∀ i ∈ a, i > 0) ∧ card a ≥ k ∧
(esymm a k)/(esymm a 1)^k > M)
theorem putnam_1975_b3
: ∀ k : ℕ, k > 0 → (∀ a : Multiset ℝ, (∀ i ∈ a, i > 0) ∧ card a ≥ k →
(esymm a k)/(esymm a 1)^k ≤ putnam_1975_b3_solution k) ∧
∀ M : ℝ, M < putnam_1975_b3_solution k → (∃ a : Multiset ℝ, (∀ i ∈ a, i > 0) ∧ card a ≥ k ∧
(esymm a k)/(esymm a 1)^k > M) := by
  from_input PutnamBenchInput.putnam_1975_b3
end putnam_1975_b3

section putnam_1975_b4
open Polynomial Real Complex Matrix Filter Topology Multiset
axiom putnam_1975_b4_solution : Prop
axiom _root_.PutnamBenchInput.putnam_1975_b4
(P : ℝ × ℝ → Prop)
(hP : P = fun (x, y) => x^2 + y^2 = 1)
: (∃ B ⊆ setOf P, IsClosed B ∧ ∀ x y : ℝ, P (x, y) → Xor' ((x, y) ∈ B) ((-x, -y) ∈ B)) ↔ putnam_1975_b4_solution
theorem putnam_1975_b4
(P : ℝ × ℝ → Prop)
(hP : P = fun (x, y) => x^2 + y^2 = 1)
: (∃ B ⊆ setOf P, IsClosed B ∧ ∀ x y : ℝ, P (x, y) → Xor' ((x, y) ∈ B) ((-x, -y) ∈ B)) ↔ putnam_1975_b4_solution := by
  from_input PutnamBenchInput.putnam_1975_b4
end putnam_1975_b4

section putnam_1975_b5
open Polynomial Real Complex Matrix Filter Topology Multiset
axiom _root_.PutnamBenchInput.putnam_1975_b5
(e : ℝ)
(he : e = Real.exp 1)
(f : ℕ → ℝ → ℝ)
(h0 : ∀ x : ℝ, f 0 x = e^x)
(hf : ∀ n : ℕ, ∀ x : ℝ, f (n + 1) x = x * (deriv (f n) x))
: ∑' n : ℕ, (f n 1)/(Nat.factorial n) = e^e
theorem putnam_1975_b5
(e : ℝ)
(he : e = Real.exp 1)
(f : ℕ → ℝ → ℝ)
(h0 : ∀ x : ℝ, f 0 x = e^x)
(hf : ∀ n : ℕ, ∀ x : ℝ, f (n + 1) x = x * (deriv (f n) x))
: ∑' n : ℕ, (f n 1)/(Nat.factorial n) = e^e := by
  from_input PutnamBenchInput.putnam_1975_b5
end putnam_1975_b5

section putnam_1975_b6
open Polynomial Real Complex Matrix Filter Topology Multiset
axiom _root_.PutnamBenchInput.putnam_1975_b6
(s : ℕ → ℝ)
(hs : s = fun (n : ℕ) => ∑ i ∈ Finset.Icc 1 n, 1/(i : ℝ))
: (∀ n : ℕ, n > 1 → n * (n+1 : ℝ)^(1/(n : ℝ)) < n + s n) ∧ (∀ n : ℕ, n > 2 → ((n : ℝ) - 1)*((n : ℝ)^(-1/(n-1 : ℝ))) < n - s n)
theorem putnam_1975_b6
(s : ℕ → ℝ)
(hs : s = fun (n : ℕ) => ∑ i ∈ Finset.Icc 1 n, 1/(i : ℝ))
: (∀ n : ℕ, n > 1 → n * (n+1 : ℝ)^(1/(n : ℝ)) < n + s n) ∧ (∀ n : ℕ, n > 2 → ((n : ℝ) - 1)*((n : ℝ)^(-1/(n-1 : ℝ))) < n - s n) := by
  from_input PutnamBenchInput.putnam_1975_b6
end putnam_1975_b6

section putnam_1976_b1
open Polynomial Filter Topology
axiom putnam_1976_b1_solution : ℕ × ℕ
axiom _root_.PutnamBenchInput.putnam_1976_b1
: Tendsto (fun n : ℕ => ((1 : ℝ)/n)*∑ k ∈ Finset.Icc (1 : ℤ) n, (Int.floor ((2*n)/k) - 2*Int.floor (n/k))) atTop
    (𝓝 (Real.log putnam_1976_b1_solution.1 - putnam_1976_b1_solution.2))
theorem putnam_1976_b1
: Tendsto (fun n : ℕ => ((1 : ℝ)/n)*∑ k ∈ Finset.Icc (1 : ℤ) n, (Int.floor ((2*n)/k) - 2*Int.floor (n/k))) atTop
    (𝓝 (Real.log putnam_1976_b1_solution.1 - putnam_1976_b1_solution.2)) := by
  from_input PutnamBenchInput.putnam_1976_b1
end putnam_1976_b1

section putnam_1976_b2
open Polynomial Filter Topology
axiom putnam_1976_b2_solution : ℕ × Set (List (ℤ × ℤ))
axiom _root_.PutnamBenchInput.putnam_1976_b2
(G : Type*) [Group G]
(A B : G)
(word : List (ℤ × ℤ) → G)
(hword : word = fun w : List (ℤ × ℤ) => (List.map (fun t : ℤ × ℤ => A^(t.1)*B^(t.2)) w).prod)
(hG : ∀ g : G, ∃ w : List (ℤ × ℤ), g = word w)
(hA : A^4 = 1 ∧ A^2 ≠ 1)
(hB : B^7 = 1 ∧ B ≠ 1)
(h1 : A*B*A^(-(1 : ℤ))*B = 1)
(S : Set G)
(hS : S = {g : G | ∃ C : G, C^2 = g})
: S.ncard = putnam_1976_b2_solution.1 ∧ S = {word w | w ∈ putnam_1976_b2_solution.2}
theorem putnam_1976_b2
(G : Type*) [Group G]
(A B : G)
(word : List (ℤ × ℤ) → G)
(hword : word = fun w : List (ℤ × ℤ) => (List.map (fun t : ℤ × ℤ => A^(t.1)*B^(t.2)) w).prod)
(hG : ∀ g : G, ∃ w : List (ℤ × ℤ), g = word w)
(hA : A^4 = 1 ∧ A^2 ≠ 1)
(hB : B^7 = 1 ∧ B ≠ 1)
(h1 : A*B*A^(-(1 : ℤ))*B = 1)
(S : Set G)
(hS : S = {g : G | ∃ C : G, C^2 = g})
: S.ncard = putnam_1976_b2_solution.1 ∧ S = {word w | w ∈ putnam_1976_b2_solution.2} := by
  from_input PutnamBenchInput.putnam_1976_b2
end putnam_1976_b2

section putnam_1976_b3
open Polynomial Filter Topology ProbabilityTheory MeasureTheory
axiom _root_.PutnamBenchInput.putnam_1976_b3
(Ω : Type*)
[MeasurableSpace Ω]
(μ : Measure Ω)
[IsProbabilityMeasure μ]
(n : ℕ)
(hn : n ≥ 1)
(a : ℝ)
(ha : 0 ≤ a ∧ a < 1/4)
(u : ℕ → ℝ)
(hu01 : u 0 = 1 ∧ u 1 = 1 - a)
(huk : ∀ k ≥ 1, u (k + 1) = u k - a * (u (k-1)))
(hupos : ∀ k : ℕ, u k > 0)
(events : Fin n → Set Ω)
(heventsmeas : ∀ i : Fin n, MeasurableSet (events i))
(heventsprob : ∀ i : Fin n, μ (events i) ≥ ENNReal.ofReal (1 - a))
(heventsindep : ∀ i : Fin n,
  ProbabilityTheory.Indep (MeasurableSpace.generateFrom {events i})
    (MeasurableSpace.generateFrom (Set.image events {j : Fin n | (j : ℤ) < (i : ℤ) - 1})) μ)
: μ (⋂ i : Fin n, events i) ≥ ENNReal.ofReal (u n)
theorem putnam_1976_b3
(Ω : Type*)
[MeasurableSpace Ω]
(μ : Measure Ω)
[IsProbabilityMeasure μ]
(n : ℕ)
(hn : n ≥ 1)
(a : ℝ)
(ha : 0 ≤ a ∧ a < 1/4)
(u : ℕ → ℝ)
(hu01 : u 0 = 1 ∧ u 1 = 1 - a)
(huk : ∀ k ≥ 1, u (k + 1) = u k - a * (u (k-1)))
(hupos : ∀ k : ℕ, u k > 0)
(events : Fin n → Set Ω)
(heventsmeas : ∀ i : Fin n, MeasurableSet (events i))
(heventsprob : ∀ i : Fin n, μ (events i) ≥ ENNReal.ofReal (1 - a))
(heventsindep : ∀ i : Fin n,
  ProbabilityTheory.Indep (MeasurableSpace.generateFrom {events i})
    (MeasurableSpace.generateFrom (Set.image events {j : Fin n | (j : ℤ) < (i : ℤ) - 1})) μ)
: μ (⋂ i : Fin n, events i) ≥ ENNReal.ofReal (u n) := by
  from_input PutnamBenchInput.putnam_1976_b3
end putnam_1976_b3

section putnam_1976_b5
open Polynomial Filter Topology ProbabilityTheory MeasureTheory
axiom putnam_1976_b5_solution : ℕ → Polynomial ℤ
axiom _root_.PutnamBenchInput.putnam_1976_b5
: ∀ n : ℕ, ∑ k ∈ Finset.range (n + 1), C ((-(1 : ℤ))^k * Nat.choose n k) * (X - (C (k : ℤ)))^n = putnam_1976_b5_solution n
theorem putnam_1976_b5
: ∀ n : ℕ, ∑ k ∈ Finset.range (n + 1), C ((-(1 : ℤ))^k * Nat.choose n k) * (X - (C (k : ℤ)))^n = putnam_1976_b5_solution n := by
  from_input PutnamBenchInput.putnam_1976_b5
end putnam_1976_b5

section putnam_1976_b6
open Polynomial Filter Topology ProbabilityTheory MeasureTheory
axiom _root_.PutnamBenchInput.putnam_1976_b6
(σ : ℕ → ℤ)
(hσ : σ = fun N : ℕ => ∑ d ∈ Nat.divisors N, (d : ℤ))
(quasiperfect : ℕ → Prop)
(quasiperfect_def : ∀ N, quasiperfect N ↔ σ N = 2*N + 1)
: ∀ N : ℕ, quasiperfect N → ∃ m : ℤ, Odd m ∧ m^2 = N
theorem putnam_1976_b6
(σ : ℕ → ℤ)
(hσ : σ = fun N : ℕ => ∑ d ∈ Nat.divisors N, (d : ℤ))
(quasiperfect : ℕ → Prop)
(quasiperfect_def : ∀ N, quasiperfect N ↔ σ N = 2*N + 1)
: ∀ N : ℕ, quasiperfect N → ∃ m : ℤ, Odd m ∧ m^2 = N := by
  from_input PutnamBenchInput.putnam_1976_b6
end putnam_1976_b6

section putnam_1977_b1
open RingHom Set Nat Filter Topology
axiom putnam_1977_b1_solution : ℝ
axiom _root_.PutnamBenchInput.putnam_1977_b1
: Tendsto (fun N ↦ ∏ n ∈ Finset.Icc (2 : ℤ) N, ((n : ℝ) ^ 3 - 1) / (n ^ 3 + 1)) atTop (𝓝 putnam_1977_b1_solution)
theorem putnam_1977_b1
: Tendsto (fun N ↦ ∏ n ∈ Finset.Icc (2 : ℤ) N, ((n : ℝ) ^ 3 - 1) / (n ^ 3 + 1)) atTop (𝓝 putnam_1977_b1_solution) := by
  from_input PutnamBenchInput.putnam_1977_b1
end putnam_1977_b1

section putnam_1977_b3
open RingHom Set Nat Filter Topology
axiom putnam_1977_b3_solution : Prop
axiom _root_.PutnamBenchInput.putnam_1977_b3
(P balanced: ℝ × ℝ × ℝ → Prop)
(B : ℝ × ℝ × ℝ → ℝ × ℝ × ℝ)
(hP : P = fun (a, b, c) => Irrational a ∧ Irrational b ∧ Irrational c ∧ a > 0 ∧ b > 0 ∧ c > 0 ∧ a + b + c = 1)
(hbalanced : balanced = fun (a, b, c) => a < 1/2 ∧ b < 1/2 ∧ c < 1/2)
(hB : B = fun (a, b, c) => (ite (a > 1/2) (2*a - 1) (2*a), ite (b > 1/2) (2*b - 1) (2*b), ite (c > 1/2) (2*c - 1) (2*c)))
: (∀ t : ℝ × ℝ × ℝ, P t → ∃ n : ℕ, balanced (B^[n] t)) ↔ putnam_1977_b3_solution
theorem putnam_1977_b3
(P balanced: ℝ × ℝ × ℝ → Prop)
(B : ℝ × ℝ × ℝ → ℝ × ℝ × ℝ)
(hP : P = fun (a, b, c) => Irrational a ∧ Irrational b ∧ Irrational c ∧ a > 0 ∧ b > 0 ∧ c > 0 ∧ a + b + c = 1)
(hbalanced : balanced = fun (a, b, c) => a < 1/2 ∧ b < 1/2 ∧ c < 1/2)
(hB : B = fun (a, b, c) => (ite (a > 1/2) (2*a - 1) (2*a), ite (b > 1/2) (2*b - 1) (2*b), ite (c > 1/2) (2*c - 1) (2*c)))
: (∀ t : ℝ × ℝ × ℝ, P t → ∃ n : ℕ, balanced (B^[n] t)) ↔ putnam_1977_b3_solution := by
  from_input PutnamBenchInput.putnam_1977_b3
end putnam_1977_b3

section putnam_1977_b5
open RingHom Set Nat Filter Topology
axiom _root_.PutnamBenchInput.putnam_1977_b5
(n : ℕ)
(hn : n > 1)
(a : Fin n → ℝ)
(A : ℝ)
(hA : A + ∑ i : Fin n, (a i)^2 < (1/((n : ℝ) - 1))*(∑ i : Fin n, a i)^2)
: ∀ i j : Fin n, i < j → A < 2*(a i)*(a j)
theorem putnam_1977_b5
(n : ℕ)
(hn : n > 1)
(a : Fin n → ℝ)
(A : ℝ)
(hA : A + ∑ i : Fin n, (a i)^2 < (1/((n : ℝ) - 1))*(∑ i : Fin n, a i)^2)
: ∀ i j : Fin n, i < j → A < 2*(a i)*(a j) := by
  from_input PutnamBenchInput.putnam_1977_b5
end putnam_1977_b5

section putnam_1977_b6
open RingHom Set Nat Filter Topology
axiom _root_.PutnamBenchInput.putnam_1977_b6
{G : Type*}
[Group G]
(H : Subgroup G)
[Finite H]
(h : ℕ)
(h_def : h = Nat.card H)
(a : G)
(ha : ∀ x : H, (x*a)^3 = 1)
(P : Set G)
(hP : P = {g : G | ∃ xs : List H, (xs.length ≥ 1) ∧ g = (List.map (fun h : H => h*a) xs).prod})
: (Finite P) ∧ (P.ncard ≤ 3*h^2)
theorem putnam_1977_b6
{G : Type*}
[Group G]
(H : Subgroup G)
[Finite H]
(h : ℕ)
(h_def : h = Nat.card H)
(a : G)
(ha : ∀ x : H, (x*a)^3 = 1)
(P : Set G)
(hP : P = {g : G | ∃ xs : List H, (xs.length ≥ 1) ∧ g = (List.map (fun h : H => h*a) xs).prod})
: (Finite P) ∧ (P.ncard ≤ 3*h^2) := by
  from_input PutnamBenchInput.putnam_1977_b6
end putnam_1977_b6

section putnam_1978_b2
open Set Real
axiom putnam_1978_b2_solution : ℚ
axiom _root_.PutnamBenchInput.putnam_1978_b2
: (∑' i : ℕ+, ∑' j : ℕ+, (1 : ℚ) / (i ^ 2 * j + 2 * i * j + i * j ^ 2) = putnam_1978_b2_solution)
theorem putnam_1978_b2
: (∑' i : ℕ+, ∑' j : ℕ+, (1 : ℚ) / (i ^ 2 * j + 2 * i * j + i * j ^ 2) = putnam_1978_b2_solution) := by
  from_input PutnamBenchInput.putnam_1978_b2
end putnam_1978_b2

section putnam_1978_b3
open Set Real Filter Topology Polynomial
axiom _root_.PutnamBenchInput.putnam_1978_b3
(P : ℕ+ → Polynomial ℝ)
(hP1 : P 1 = 1 + X)
(hP2 : P 2 = 1 + 2 * X)
(hPodd : ∀ n, P (2 * n + 1) = P (2 * n) + C ((n : ℝ) + 1) * X * P (2 * n - 1))
(hPeven : ∀ n, P (2 * n + 2) = P (2 * n + 1) + C ((n : ℝ) + 1) * X * P (2 * n))
(a : ℕ+ → ℝ)
(haroot : ∀ n, (P n).eval (a n) = 0)
(haub : ∀ n, ∀ x, (P n).eval x = 0 → x ≤ a n)
: (StrictMono a ∧ Tendsto a atTop (𝓝 0))
theorem putnam_1978_b3
(P : ℕ+ → Polynomial ℝ)
(hP1 : P 1 = 1 + X)
(hP2 : P 2 = 1 + 2 * X)
(hPodd : ∀ n, P (2 * n + 1) = P (2 * n) + C ((n : ℝ) + 1) * X * P (2 * n - 1))
(hPeven : ∀ n, P (2 * n + 2) = P (2 * n + 1) + C ((n : ℝ) + 1) * X * P (2 * n))
(a : ℕ+ → ℝ)
(haroot : ∀ n, (P n).eval (a n) = 0)
(haub : ∀ n, ∀ x, (P n).eval x = 0 → x ≤ a n)
: (StrictMono a ∧ Tendsto a atTop (𝓝 0)) := by
  from_input PutnamBenchInput.putnam_1978_b3
end putnam_1978_b3

section putnam_1978_b4
open Set Real Filter Topology Polynomial
axiom _root_.PutnamBenchInput.putnam_1978_b4 :
  ∀ N : ℝ,
    ∃ a b c d : ℤ,
      a > N ∧ b > N ∧ c > N ∧ d > N ∧
      a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = a * b * c + a * b * d + a * c * d + b * c * d
theorem putnam_1978_b4 :
  ∀ N : ℝ,
    ∃ a b c d : ℤ,
      a > N ∧ b > N ∧ c > N ∧ d > N ∧
      a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = a * b * c + a * b * d + a * c * d + b * c * d := by
  from_input PutnamBenchInput.putnam_1978_b4
end putnam_1978_b4

section putnam_1978_b5
open Set Real Filter Topology Polynomial
axiom putnam_1978_b5_solution : Polynomial ℝ
axiom _root_.PutnamBenchInput.putnam_1978_b5
(S : Set (Polynomial ℝ))
(hS : S = {p : Polynomial ℝ | p.degree = 4 ∧ ∀ x ∈ Icc (-1) 1, p.eval x ∈ Icc 0 1})
: (putnam_1978_b5_solution ∈ S ∧ (∀ p ∈ S, p.coeff 4 ≤ putnam_1978_b5_solution.coeff 4))
theorem putnam_1978_b5
(S : Set (Polynomial ℝ))
(hS : S = {p : Polynomial ℝ | p.degree = 4 ∧ ∀ x ∈ Icc (-1) 1, p.eval x ∈ Icc 0 1})
: (putnam_1978_b5_solution ∈ S ∧ (∀ p ∈ S, p.coeff 4 ≤ putnam_1978_b5_solution.coeff 4)) := by
  from_input PutnamBenchInput.putnam_1978_b5
end putnam_1978_b5

section putnam_1978_b6
open Set Real Filter Topology Polynomial
axiom _root_.PutnamBenchInput.putnam_1978_b6
(a : ℕ → ℕ → ℝ)
(ha : ∀ i j, a i j ∈ Icc 0 1)
(m n : ℕ)
(mnpos : m > 0 ∧ n > 0)
: ((∑ i ∈ Finset.Icc 1 n, ∑ j ∈ Finset.Icc 1 (m * i), a i j / i) ^ 2 ≤ 2 * m * ∑ i ∈ Finset.Icc 1 n, ∑ j ∈ Finset.Icc 1 (m * i), a i j)
theorem putnam_1978_b6
(a : ℕ → ℕ → ℝ)
(ha : ∀ i j, a i j ∈ Icc 0 1)
(m n : ℕ)
(mnpos : m > 0 ∧ n > 0)
: ((∑ i ∈ Finset.Icc 1 n, ∑ j ∈ Finset.Icc 1 (m * i), a i j / i) ^ 2 ≤ 2 * m * ∑ i ∈ Finset.Icc 1 n, ∑ j ∈ Finset.Icc 1 (m * i), a i j) := by
  from_input PutnamBenchInput.putnam_1978_b6
end putnam_1978_b6

section putnam_1979_b2
open Set Topology Filter
axiom putnam_1979_b2_solution : ℝ × ℝ → ℝ
axiom _root_.PutnamBenchInput.putnam_1979_b2
: ∀ a b : ℝ, 0 < a ∧ a < b → Tendsto (fun t : ℝ => (∫ x in Icc 0 1, (b*x + a*(1 - x))^t)^(1/t)) (𝓝[≠] 0) (𝓝 (putnam_1979_b2_solution (a, b)))
theorem putnam_1979_b2
: ∀ a b : ℝ, 0 < a ∧ a < b → Tendsto (fun t : ℝ => (∫ x in Icc 0 1, (b*x + a*(1 - x))^t)^(1/t)) (𝓝[≠] 0) (𝓝 (putnam_1979_b2_solution (a, b))) := by
  from_input PutnamBenchInput.putnam_1979_b2
end putnam_1979_b2

section putnam_1979_b3
open Set Topology Filter Polynomial
axiom putnam_1979_b3_solution : ℕ → ℤ
axiom _root_.PutnamBenchInput.putnam_1979_b3
(F : Type*) [Field F] [Fintype F]
(n : ℕ)
(hn : n = Fintype.card F)
(nodd : Odd n)
(b c : F)
(p : Polynomial F)
(hp : p = X ^ 2 + (C b) * X + (C c) ∧ Irreducible p)
: ({d : F | Irreducible (p + (C d))}.ncard = putnam_1979_b3_solution n)
theorem putnam_1979_b3
(F : Type*) [Field F] [Fintype F]
(n : ℕ)
(hn : n = Fintype.card F)
(nodd : Odd n)
(b c : F)
(p : Polynomial F)
(hp : p = X ^ 2 + (C b) * X + (C c) ∧ Irreducible p)
: ({d : F | Irreducible (p + (C d))}.ncard = putnam_1979_b3_solution n) := by
  from_input PutnamBenchInput.putnam_1979_b3
end putnam_1979_b3

section putnam_1979_b5
open Set Topology Filter Polynomial MeasureTheory
axiom _root_.PutnamBenchInput.putnam_1979_b5
(C : Set (ℝ × ℝ))
(hC : IsClosed C ∧ Convex ℝ C ∧ (0,0) ∈ C)
(hCnint : ∀ a b : ℤ, (a ≠ 0 ∨ b ≠ 0) → ((a : ℝ), (b : ℝ)) ∉ C)
(hCeven : volume (C ∩ {p : ℝ × ℝ | p.1 ≥ 0 ∧ p.2 ≥ 0}) = volume (C ∩ {p : ℝ × ℝ | p.1 ≥ 0 ∧ p.2 ≤ 0}) ∧ volume (C ∩ {p : ℝ × ℝ | p.1 ≥ 0 ∧ p.2 ≤ 0}) = volume (C ∩ {p : ℝ × ℝ | p.1 ≤ 0 ∧ p.2 ≥ 0}) ∧ volume (C ∩ {p : ℝ × ℝ | p.1 ≤ 0 ∧ p.2 ≥ 0}) = volume (C ∩ {p : ℝ × ℝ | p.1 ≤ 0 ∧ p.2 ≤ 0}))
: volume C ≤ 4
theorem putnam_1979_b5
(C : Set (ℝ × ℝ))
(hC : IsClosed C ∧ Convex ℝ C ∧ (0,0) ∈ C)
(hCnint : ∀ a b : ℤ, (a ≠ 0 ∨ b ≠ 0) → ((a : ℝ), (b : ℝ)) ∉ C)
(hCeven : volume (C ∩ {p : ℝ × ℝ | p.1 ≥ 0 ∧ p.2 ≥ 0}) = volume (C ∩ {p : ℝ × ℝ | p.1 ≥ 0 ∧ p.2 ≤ 0}) ∧ volume (C ∩ {p : ℝ × ℝ | p.1 ≥ 0 ∧ p.2 ≤ 0}) = volume (C ∩ {p : ℝ × ℝ | p.1 ≤ 0 ∧ p.2 ≥ 0}) ∧ volume (C ∩ {p : ℝ × ℝ | p.1 ≤ 0 ∧ p.2 ≥ 0}) = volume (C ∩ {p : ℝ × ℝ | p.1 ≤ 0 ∧ p.2 ≤ 0}))
: volume C ≤ 4 := by
  from_input PutnamBenchInput.putnam_1979_b5
end putnam_1979_b5

section putnam_1979_b6
open Set Topology Filter Polynomial MeasureTheory
axiom _root_.PutnamBenchInput.putnam_1979_b6
(n : ℕ)
(z : Fin n → ℂ)
: (|((∑ i : Fin n, (z i) ^ 2) ^ ((1 : ℂ) / 2)).re| ≤ ∑ i : Fin n, |(z i).re|)
theorem putnam_1979_b6
(n : ℕ)
(z : Fin n → ℂ)
: (|((∑ i : Fin n, (z i) ^ 2) ^ ((1 : ℂ) / 2)).re| ≤ ∑ i : Fin n, |(z i).re|) := by
  from_input PutnamBenchInput.putnam_1979_b6
end putnam_1979_b6

end PutnamBench
