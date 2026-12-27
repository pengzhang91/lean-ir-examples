import Mathlib

/-!
Words of the readings that Lean's side writes with a constant of its own (Grammar/CalcLean.gf). Each constant is an
abbreviation for the Mathlib term beside it, so a reading and the declaration are still compared by definition. Its
arguments say where the word may be used: Lean rejects "the area of S" for a set S that does not lie in a plane.
No statement of the project depends on this file.
-/

open MeasureTheory

namespace Calculus

/-- The spaces whose length, area or volume a reading does not name: ℝ, ℝⁿ, their products and powers, and the sets in
them. A probability space is not one of them. -/
class Standard (α : Type*) : Prop

instance : Standard ℝ := ⟨⟩
instance (n : ℕ) : Standard (EuclideanSpace ℝ (Fin n)) := ⟨⟩
instance (α β : Type*) [Standard α] [Standard β] : Standard (α × β) := ⟨⟩
instance (n : ℕ) (α : Type*) [Standard α] : Standard (Fin n → α) := ⟨⟩
instance (α : Type*) [Standard α] (S : Set α) : Standard S := ⟨⟩

/-- The plane, in its three forms. -/
class Plane (α : Type*) : Prop

instance : Plane (EuclideanSpace ℝ (Fin 2)) := ⟨⟩
instance : Plane (Fin 2 → ℝ) := ⟨⟩
instance : Plane (ℝ × ℝ) := ⟨⟩

/-- Space of three dimensions, in its three forms. -/
class ThreeSpace (α : Type*) : Prop

instance : ThreeSpace (EuclideanSpace ℝ (Fin 3)) := ⟨⟩
instance : ThreeSpace (Fin 3 → ℝ) := ⟨⟩
instance : ThreeSpace (ℝ × ℝ × ℝ) := ⟨⟩

section Measure

variable {α E : Type*} [MeasureSpace α] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- "∫ over x ∈ S of f(x) dx". -/
noncomputable abbrev integralOver [Standard α] (S : Set α) (f : α → E) : E := ∫ x in S, f x

/-- "∫ over T of f(x) dx", for a whole space T. -/
noncomputable abbrev integralAll [Standard α] (f : α → E) : E := ∫ x, f x

/-- "the average of f(x) over all x ∈ S". -/
noncomputable abbrev averageOver [Standard α] (S : Set α) (f : α → E) : E := ⨍ x in S, f x

/-- "the area of S": a real number, 0 when the area is infinite. -/
noncomputable abbrev area [Plane α] (S : Set α) : ℝ := (volume S).toReal

/-- "the volume of S", for a set in space. -/
noncomputable abbrev volumeOf [ThreeSpace α] (S : Set α) : ℝ := (volume S).toReal

/-- "vol(S)": the length, area or volume of S, a number in [0, ∞]. -/
noncomputable abbrev vol [Standard α] (S : Set α) : ENNReal := volume S

end Measure

section Derivative

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- "∂ᵢf(x)": the partial derivative of f at x in the coordinate i, 0 where f is not differentiable. -/
noncomputable abbrev partialDeriv {ι : Type*} [Fintype ι] [DecidableEq ι] (f : (ι → ℝ) → E) (i : ι) (x : ι → ℝ) : E :=
  fderiv ℝ f x (Pi.single i 1)

/-- "∇f(x)" with v below the ∇: the derivative of f at x in the direction v, 0 where f is not differentiable. -/
noncomputable abbrev derivAlong {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (f : V → E) (v x : V) : E :=
  fderiv ℝ f x v

end Derivative

/-- "L[i]": the entry of the list L at the position i, counted from 0. Lean proves that there is one, by the tactic with
which it fills every proof that a reading does not show. -/
abbrev entry {α : Type*} (l : List α) (i : ℕ)
    (h : i < l.length := by
      try simp only [IRStatement.natSub, IRStatement.natDiv] at *
      first | assumption | linarith | positivity | omega | simp_all +zetaDelta) : α := l[i]

/-- The types whose default value is 0: ℕ, ℤ, ℝ, and the functions to them. -/
class ZeroDefault (α : Type*) [Zero α] [Inhabited α] : Prop where
  /-- The default value is 0. -/
  eq : (default : α) = 0

instance : ZeroDefault ℕ := ⟨rfl⟩
instance : ZeroDefault ℤ := ⟨rfl⟩
instance : ZeroDefault ℝ := ⟨rfl⟩
instance (ι α : Type*) [Zero α] [Inhabited α] [ZeroDefault α] : ZeroDefault (ι → α) := ⟨funext fun _ => ZeroDefault.eq⟩

/-- "L[i]" with 0 below it: the entry of the list L at the position i, and 0 where L has no such entry. -/
abbrev entryOrZero {α : Type*} [Zero α] [Inhabited α] [ZeroDefault α] (l : List α) (i : ℕ) : α := l[i]!

/-- The number types of which "{1, 2, …, n}" lists every element from the first number to the last. -/
class WholeNumbers (α : Type*) : Prop

instance : WholeNumbers ℕ := ⟨⟩
instance : WholeNumbers ℤ := ⟨⟩
instance : WholeNumbers ℕ+ := ⟨⟩

/-- "{1, 2, …, n}": the set of all numbers from a to b, empty when b < a. -/
abbrev numbersFrom {α : Type*} [Preorder α] [WholeNumbers α] (a b : α) : Set α := Set.Icc a b

/-- "a + b (mod n)": the sum of two elements of {0, …, n − 1}, with its remainder modulo n. -/
abbrev addMod {n : ℕ} (a b : Fin n) : Fin n := a + b

/-- "a · b (mod n)". -/
abbrev mulMod {n : ℕ} (a b : Fin n) : Fin n := a * b

/-- "−a (mod n)". -/
abbrev negMod {n : ℕ} (a : Fin n) : Fin n := -a

/-- "(a / k rounded down)", for an integer a and a positive natural number k. -/
abbrev divDown (a : ℤ) (k : ℕ) [NeZero k] : ℤ := a / (k : ℤ)

/-- "a ∗ b", for a multiplication that a statement assumes and of which nothing else is known. -/
abbrev star {S : Type*} [Mul S] (a b : S) : S := a * b

end Calculus

/-! In "S = {A, B, C}" Lean must find out that {A, B, C} is a set when nothing else says so. -/
attribute [default_instance] Set.instInsert Set.instSingletonSet
