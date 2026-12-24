import EFMW_OMI.Ablation

namespace EFMW_OMI

/-- A candidate domain on which the independently defined invariant,
    residual evaluator, and ablation protocol can be compared. -/
structure ExperimentalModel (S R : Type) [Zero R] [DecidableEq R] where
  omi : OMIInvariant S
  residual : ResidualEvaluator S R
  ablation : AblationProtocol S R
  candidate : S → Prop

/-- The intersection property is stated as a proposition, not an axiom.
    Its truth depends on the chosen operational definitions and evidence. -/
def ZeroPointIntersection {S R : Type} [Zero R] [DecidableEq R]
    (model : ExperimentalModel S R) : Prop :=
  ∀ s, model.candidate s →
    OMIResidualIntersection model.omi model.residual s

/-- A counterexample to the intersection property. -/
def HasIntersectionCounterexample {S R : Type} [Zero R] [DecidableEq R]
    (model : ExperimentalModel S R) : Prop :=
  ∃ s, model.candidate s ∧
    ¬ OMIResidualIntersection model.omi model.residual s

/-- The protocol has an observable result for a state and configuration. -/
def HasDefinedMeasurement {S R : Type}
    (model : ExperimentalModel S R) (configuration : Configuration) (s : S) : Prop :=
  ∃ value, model.ablation.run configuration s = .measured value

/-- A result is undefined or invalid; neither is silently treated as zero. -/
def MeasurementUnavailableOrInvalid {S R : Type}
    (model : ExperimentalModel S R) (configuration : Configuration) (s : S) : Prop :=
  model.ablation.run configuration s = .undefined ∨
  ∃ reason, model.ablation.run configuration s = .invalid reason

end EFMW_OMI
