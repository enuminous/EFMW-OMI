namespace EFMW_OMI

/-- Abstract experimental states. Concrete studies should instantiate this type. -/
abbrev State := Type

/-- An experimental parameter space. -/
abbrev Parameters := Type

/-- Observer identities or observer configurations. -/
abbrev Observer := Type

/-- Measurement outcomes preserve the distinction between zero, nonzero,
    unavailable, and invalid observations. -/
inductive Measurement (R : Type) where
  | measured (value : R)
  | undefined
  | invalid (reason : String)
  deriving Repr, DecidableEq

/-- A residual evaluator is an independent, explicit function on states.
    It is not defined in terms of the OM-I invariant. -/
structure ResidualEvaluator (S R : Type) where
  evaluate : S → Measurement R

end EFMW_OMI
