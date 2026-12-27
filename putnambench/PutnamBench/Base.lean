import Mathlib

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
