import EFMW_OMI.OMI
import EFMW_OMI.EFMW

namespace EFMW_OMI

/-- The four required experimental configurations. -/
inductive Configuration where
  | full
  | withoutOMI
  | withoutEFMW
  | neither
  deriving Repr, DecidableEq, BEq

/-- Each configuration receives an explicit experimental state.
    This interface does not prescribe the observed result. -/
structure AblationProtocol (S R : Type) where
  run : Configuration → S → Measurement R

/-- A result counts as a measured zero only when the protocol returns
    an actual measured value equal to zero. Undefined and invalid outcomes
    remain distinct. -/
def ReportsZero {R : Type} [Zero R] [DecidableEq R]
    (result : Measurement R) : Prop :=
  result = Measurement.measured 0

def ReportsNonzero {R : Type} [Zero R] [DecidableEq R]
    (result : Measurement R) : Prop :=
  match result with
  | .measured value => value != 0
  | .undefined => False
  | .invalid _ => False

def IsUnavailable {R : Type} (result : Measurement R) : Prop :=
  result = .undefined

def IsInvalid {R : Type} (result : Measurement R) : Prop :=
  ∃ reason, result = .invalid reason

end EFMW_OMI
