import EFMW_OMI.Core

namespace EFMW_OMI

/-- Parameter-free invariant interface.
    Its lack of a parameter argument is intentional; the invariant's
    substantive definition must be supplied by the research specification. -/
structure OMIInvariant (S : Type) where
  holds : S → Prop

/-- Zero residual is a proposition over an independently supplied evaluator.
    Equality and the residual codomain are supplied by the concrete model. -/
def IsZeroResidual {S R : Type} [Zero R] [DecidableEq R]
    (residual : ResidualEvaluator S R) (s : S) : Prop :=
  residual.evaluate s = Measurement.measured 0

/-- The invariant and residual condition are separately testable predicates. -/
def OMIResidualIntersection {S R : Type} [Zero R] [DecidableEq R]
    (omi : OMIInvariant S) (residual : ResidualEvaluator S R) (s : S) : Prop :=
  omi.holds s ∧ IsZeroResidual residual s

end EFMW_OMI
