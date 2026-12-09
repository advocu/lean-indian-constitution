/-
  IndConst/Core/Rules.lean
  Typed semantic rules layer covering constitutional actors, modalities,
  numeric parameters, override precedence edges, definitions, and verbatim quotes.
-/
import IndConst.Core.Types

namespace IndConst

/-- Standardized Indian constitutional actors. -/
inductive Actor where
  | unionOfIndia
  | state
  | parliament
  | lokSabha
  | rajyaSabha
  | president
  | vicePresident
  | primeMinister
  | councilOfMinistersUnion
  | governor
  | stateLegislature
  | legislativeAssembly
  | legislativeCouncil
  | chiefMinister
  | councilOfMinistersState
  | supremeCourt
  | highCourt
  | subordinateCourt
  | electionCommission
  | comptrollerAuditorGeneral
  | upsc
  | statePsc
  | financeCommission
  | gstCouncil
  | attorneyGeneral
  | advocateGeneral
  | speaker
  | chairman
  | citizen
  | person
  | panchayat
  | municipality
  | cooperativeSociety
  | tribunal
  | armedForces
  | otherActor
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Deontic / structural modality of a constitutional rule. -/
inductive Modality where
  | mandatoryDuty
  | discretionaryPower
  | prohibition
  | fundamentalRight
  | immunity
  | definition
  | procedure
  | qualification
  | disqualification
  | exception
  | transitional
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Classification of override / precedence clauses. -/
inductive OverrideKind where
  | nonObstante
  | subjectTo
  | withoutPrejudiceTo
  | saveAsOtherwiseProvided
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- A directed override / precedence edge from source to target provision/scope. -/
structure OverrideEdge where
  kind   : OverrideKind
  target : String
  deriving Repr, DecidableEq, BEq, Inhabited

/-- Scope of a constitutional definition. -/
inductive DefinitionScope where
  | wholeConstitution
  | part
  | article
  | clause
  | schedule
  deriving Repr, DecidableEq, BEq, Hashable, Inhabited

/-- Numeric parameter extracted from an operative rule (quorum, majority, age, window, seats). -/
structure NumericParam where
  paramKind : String
  value     : Nat
  unit      : String
  deriving Repr, DecidableEq, BEq, Inhabited

/-- Complete typed semantic rule corresponding to an operative constitutional unit. -/
structure TypedRule where
  ruleId           : String
  sourceProvision  : ProvisionId
  /-- Heuristic label from `pipeline/extract_typed_rules.py`; not checked against the text, and must not be relied on by any theorem without a hand check. -/
  actor            : Actor
  /-- Heuristic label from `pipeline/extract_typed_rules.py`; not checked against the text, and must not be relied on by any theorem without a hand check. -/
  modality         : Modality
  actionSummary    : String
  condition        : Option String := none
  temporalBound    : Option String := none
  numericParams    : List NumericParam := []
  /-- Heuristic label from `pipeline/extract_typed_rules.py`; not checked against the text, and must not be relied on by any theorem without a hand check. -/
  overrideEdges    : List OverrideEdge := []
  definitionTerm   : Option String := none
  definitionScope  : Option DefinitionScope := none
  verbatimQuote    : String
  deriving Repr, DecidableEq, BEq, Inhabited

end IndConst
