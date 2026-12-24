import EFMW_OMI.Core

namespace EFMW_OMI

/-- Recursive lattice interface. The level predicate and transition relation
    are left open for a canonical EFMW operational definition. -/
structure RecursiveLattice (S : Type) where
  level : Nat → S → Prop
  step : S → S → Prop

/-- Observer-inclusive audit interface. A concrete model must define what
    an observation means and what makes a state auditable. -/
structure AuditInterface (S O V : Type) where
  observe : O → S → Measurement V
  auditable : S → Prop

/-- A single witnessed transition, retaining both endpoints. -/
structure TransitionWitness (S : Type) where
  before : S
  after : S

def TransitionValid {S : Type} (lattice : RecursiveLattice S)
    (w : TransitionWitness S) : Prop :=
  lattice.step w.before w.after

end EFMW_OMI
