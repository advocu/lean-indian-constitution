/-
  IndConst/Core/Types.lean
  Core typed ontology for the formal verification of the Constitution of India in Lean 4.
  Covers structural hierarchy, lifecycle statuses, provenance, reference taxonomy,
  and the five-class Indian constitutional fault taxonomy.
-/

namespace IndConst

/-- Canonical provision identifier path (e.g. `preamble`, `part/III`, `art/21A`,
    `art/19/cl/1/scl/a`, `sch/7/list/I/entry/2A`, `app/I`). -/
abbrev ProvisionId := String

/-- Structural hierarchy levels of the Constitution of India. -/
inductive Level where
  | preamble
  | part
  | chapter
  | article
  | clause
  | subClause
  | item
  | subItem
  | proviso
  | explanation
  | schedule
  | scheduleSection
  | schedulePara
  | scheduleSubPara
  | scheduleEntry
  | scheduleForm
  | scheduleTable
  | scheduleLanguage
  | appendix
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Six lifecycle states specific to Indian constitutional provisions. -/
inductive ProvisionStatus where
  | inForce
  | omitted
  | repealed
  | notYetCommenced
  | judiciallyStruckDown
  /-- Text still printed, but declared inoperative, e.g. Art 370 clauses under C.O. 273 -/
  | ceasedToOperate
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Whether a provision status represents active, operative law. -/
def ProvisionStatus.isActive : ProvisionStatus → Bool
  | .inForce => true
  | _ => false

/-- Source instrument category for provenance tracking. -/
inductive OriginKind where
  | original1950
  | amendmentAct
  | presidentialOrder
  | statutoryReorganisation
  | judicialInvalidation
  /-- No footnote attaches to this node's own text; an ancestor's footnote may cover it. -/
  | noOwnFootnote
  /-- Origin could not be established from available footnotes or 1950 text. -/
  | unknown
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Action performed on a provision by an instrument. -/
inductive ActionType where
  | original
  | inserted
  | substituted
  | omitted
  | repealed
  | renumbered
  | presidentialOrder
  | judiciallyInvalidated
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Provenance metadata record linked to every Lean provision node. -/
structure Provenance where
  originKind      : OriginKind
  amendmentNumber : Option Nat := none
  year            : Nat := 0
  amendingSection : String := ""
  actionType      : ActionType := .original
  effectiveDate   : String := ""
  rawFootnote     : String := ""
  deriving Repr, DecidableEq, BEq, Inhabited

/-- Classification of references found inside constitutional text. -/
inductive RefKind where
  | internal
  | externalStatute
  | historical
  | selfOrRelative
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Five-class Indian constitutional error taxonomy. -/
inductive FaultClass where
  | semantic
  | reference
  | textual
  | temporal
  | designation
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Specific defect subtypes across all five classes. -/
inductive FaultKind where
  | danglingRef
  | inactiveRef
  | missingSubdivision
  | duplicateDesignation
  | designationGap
  | levelSlip
  | nestingOrParensFault
  | missingEnablingAuthority
  | overrideClash
  | conflictingThreshold
  | conflictingDefinition
  | circularDefinition
  | vacuousCondition
  | dutyProhibitionClash
  | textualSlip
  | expiredDeadline
  | uncommencedLimbo
  | defunctBodyRef
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Severity grading for confirmed findings. -/
inductive Severity where
  | slip
  | structural
  | substantiveLoophole
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Four-tier evidence verification standard. -/
inductive VerificationTier where
  | tier1LeanKernel
  | tier2MechanicalCheck
  | tier3OfficialOrJudicial
  | tier4AdversarialReading
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

end IndConst
