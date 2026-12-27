import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
What the miniF2F statements use beyond Mathlib, from google-deepmind/formal-conjectures at commit f564f8d
(Apache 2.0): `Real.nthRoot` as FormalConjecturesForMathlib/Analysis/SpecialFunctions/NthRoot.lean defines it, and
the `answer(…)` marker of FormalConjectures/Util/Answer. `answer(a)` elaborates as `by exact a`, postponed, so it is
the term `a`; the original also wraps it in an info-tree annotation, left out here.
-/

namespace Real

noncomputable def nthRoot (n : ℕ) (r : ℝ) : ℝ :=
  if Even n then r ^ (n⁻¹ : ℝ) else SignType.sign r ^ n * abs r ^ (n⁻¹ : ℝ)

end Real

/-- Indicates where the answer is in a problem statement. -/
syntax (name := Google.answer) "answer(" term ")" : term

namespace Google

open Lean Elab Term

/-- Indicates where the answer is in a problem statement. -/
@[term_elab answer]
def answerElab : TermElab := fun stx expectedType? => do
  match stx with
  | `(answer($a:term)) => postponeElabTerm (← `(by exact $a)) expectedType?
  | _ => Elab.throwUnsupportedSyntax

end Google

open Lean Elab Tactic Meta in
/-- Closes the goal with the constant `c` applied to the variables and hypotheses of the context, in their order: the
proof of each theorem from its axiom, which has the same binders. Not part of any statement. -/
elab "from_input " c:ident : tactic => withMainContext do
  let args := (← getLCtx).foldl (init := #[]) fun acc d => if d.isImplementationDetail then acc else acc.push d.toExpr
  let e := mkAppN (← mkConstWithLevelParams (← realizeGlobalConstNoOverload c)) args
  let g ← getMainGoal
  unless ← isDefEq (← inferType e) (← g.getType) do
    throwError "from_input: {c} applied to the context does not have the goal's type"
  g.assign e
  replaceMainGoal []
