# EFMW × OM-I Formalization

A Lean 4 research scaffold for independently formalizing the proposed complementarity between OM-I and EFMW, and for making the Zero-Point Intersection Conjecture testable without assuming its conclusion.

**Status:** research scaffold. Definitions are provisional; no empirical result or proof of the conjecture is claimed.

## Research principle

- **OM-I:** parameter-free invariant predicate and independently specified zero-residual condition.
- **EFMW:** recursive lattice interface, observer-inclusive measurements, and auditable transitions.
- **Intersection conjecture:** a proposition to investigate, not an axiom or an implementation invariant.

The residual evaluator is deliberately separate from the OM-I predicate. The code does not assume that any state has zero residual. An unavailable or invalid measurement is never interpreted as zero.

## Repository map

- `EFMW_OMI/Core.lean` — shared types and measurement outcomes.
- `EFMW_OMI/OMI.lean` — parameter-free invariant interface.
- `EFMW_OMI/EFMW.lean` — recursive lattice and audit interfaces.
- `EFMW_OMI/Ablation.lean` — four configurations and measurement protocol.
- `EFMW_OMI/Conjecture.lean` — conjecture and falsification predicates.
- `EFMW_OMI.lean` — root import.
- `CoherenceLab/index.html` — browser-based conceptual lab for exploring configurations and recording hypotheses; it does not execute Lean or validate empirical claims.

## Build

Requires Lean 4 and Lake.

```sh
lake build
```

## Methodological safeguards

1. No axiom asserts the Zero-Point Intersection Conjecture.
2. The residual is supplied independently of the invariant.
3. Parameter independence is represented by an invariant that takes no parameter argument.
4. Ablations are explicit and do not presume their outcomes.
5. `Undefined` and `Invalid` are distinct from `Measured 0`.
6. Formal consistency does not establish empirical adequacy. Operational definitions, independent evaluators, perturbation protocols, and executed experiments remain necessary.

## Research status

This repository is an initial formal interface, not a completed mathematical theory. Replace provisional interfaces only with definitions grounded in canonical OM-I and EFMW specifications. Keep assumptions explicit and document every change that narrows the space of possible countermodels.
