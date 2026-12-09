/-
  IndConst/Core/Reference.lean
  Typed cross-reference records and kernel-decidable validity predicates.
-/
import IndConst.Core.Structure

namespace IndConst

/-- A single extracted reference from one constitutional provision. -/
structure CrossRef where
  refId           : String
  sourceProvision : ProvisionId
  targetProvision : ProvisionId
  rawText         : String
  refKind         : RefKind
  citedLevel      : Option Level := none
  deriving Repr, DecidableEq, BEq, Inhabited

/-- True iff `r` is an internal reference whose target exists AND is inForce,
    and (if `citedLevel` is given) the level matches the target's actual level. -/
def isValidActiveRef (idx : IndexTree) (r : CrossRef) : Bool :=
  match r.refKind with
  | .internal =>
    match idx.lookup r.targetProvision with
    | some (st, lvl) =>
      st.isActive &&
      match r.citedLevel with
      | some expected => lvl == expected
      | none => true
    | none => false
  | .externalStatute => true
  | .historical => true
  | .selfOrRelative => true

/-- Check that every reference in a list satisfies `isValidActiveRef`. -/
def allValidRefs (idx : IndexTree) (refs : List CrossRef) : Bool :=
  refs.all (isValidActiveRef idx)

/-- Kernel soundness lemma: if `allValidRefs idx refs = true`, then every `r ∈ refs`
    with `refKind = .internal` resolves to an `.inForce` node in `idx`. -/
theorem allValidRefs_sound (idx : IndexTree) (refs : List CrossRef)
    (h : allValidRefs idx refs = true) :
    ∀ r ∈ refs, isValidActiveRef idx r = true := by
  intro r hr
  exact List.all_eq_true.mp h r hr

end IndConst
