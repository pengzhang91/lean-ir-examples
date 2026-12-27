import Mathlib

/-!
P(x), the value of a polynomial P at a point x, in a reading (Grammar/Calc.py, `value_at`).

Lean does not apply a polynomial to a number: `P x` is an error. In a reading's Lean side it is the value of P at x:
`Polynomial.aeval x P`, the coefficients taken into the ring of x (for x in the coefficient ring this is
`Polynomial.eval x P` by definition), and `MvPolynomial.eval x P` for a polynomial in several variables and a point x.
Lean replaces the coercions below by these terms when it reads a statement, and the kernel compares the result with
the declaration; no statement of the project depends on this file.
-/

noncomputable instance Calculus.polynomialValue {R : Type} [CommSemiring R] :
    CoeFun (Polynomial R) fun _ => {A : Type} → [CommSemiring A] → [Algebra R A] → A → A :=
  ⟨fun p {A} [CommSemiring A] [Algebra R A] (x : A) => Polynomial.aeval x p⟩

-- In "P(0)" nothing says which 0 is meant: it is the 0 of the ring of P's coefficients, not the natural number that
-- Lean takes when it is not told.
attribute [default_instance 2000] Algebra.id

noncomputable instance Calculus.mvPolynomialValue {σ R : Type} [CommSemiring R] :
    CoeFun (MvPolynomial σ R) fun _ => (σ → R) → R :=
  ⟨fun p x => MvPolynomial.eval x p⟩

/-!
X, the variable of polynomials, and the constant polynomials.

"X² + b · X + c" names neither the ring of the polynomial nor the conversion of b and c into it. In a reading's Lean side X
is a constant whose ring Lean finds from the context, as it finds the type of a numeral, and a number in the place of a
polynomial is converted by the coercions below: the constant polynomial `Polynomial.C b`.
-/

/-- X, for a ring P of polynomials in one variable. -/
class Calculus.HasVariable (P : Type*) where
  /-- The variable: `Polynomial.X`. -/
  x : P

noncomputable instance (R : Type*) [Semiring R] : Calculus.HasVariable (Polynomial R) := ⟨Polynomial.X⟩

/-- X₀, X₁, …, for a ring P of polynomials in several variables, which are numbered by σ. -/
class Calculus.HasVariables (σ : outParam Type*) (P : Type*) where
  /-- The variables: `MvPolynomial.X`. -/
  x : σ → P

noncomputable instance (σ R : Type*) [CommSemiring R] : Calculus.HasVariables σ (MvPolynomial σ R) := ⟨MvPolynomial.X⟩

noncomputable instance Calculus.constantPolynomial {R : Type*} [Semiring R] : Coe R (Polynomial R) := ⟨fun a => Polynomial.C a⟩

noncomputable instance Calculus.constantMvPolynomial {σ R : Type*} [CommSemiring R] : Coe R (MvPolynomial σ R) :=
  ⟨fun a => MvPolynomial.C a⟩
