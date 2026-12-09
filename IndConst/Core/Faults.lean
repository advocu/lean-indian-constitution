/-
  IndConst/Core/Faults.lean
  Kernel-checked fault evidence and validators for structural, reference,
  enabling-authority, and designation defects in the Constitution of India.
-/
import IndConst.Core.Reference

namespace IndConst

/-- Constructive evidence witness for a fault verifiable against the AST/Index. -/
inductive FaultEvidence where
  | danglingTarget (source : ProvisionId) (target : ProvisionId) (quote : String)
  | inactiveTarget (source : ProvisionId) (target : ProvisionId) (actualStatus : ProvisionStatus) (quote : String)
  | missingSubdiv (source : ProvisionId) (parentTarget : ProvisionId) (missingChild : ProvisionId) (quote : String)
  | duplicateDesig (parentId : ProvisionId) (designation : String) (firstId : ProvisionId) (secondId : ProvisionId)
  | gapDesig (parentId : ProvisionId) (prevDesig : String) (nextDesig : String) (missingDesig : String)
  | levelMismatch (source : ProvisionId) (target : ProvisionId) (citedLevel : Level) (actualLevel : Level) (quote : String)
  | brokenEnablingAuthority (scheduleId : ProvisionId) (citedArticle : ProvisionId) (reason : String)
  | structuralSyntax (source : ProvisionId) (detail : String) (quote : String)
  deriving Repr, DecidableEq, BEq, Inhabited

/-- A formal fault record bound to a Lean kernel theorem. -/
structure ProvedFault where
  faultId        : String
  faultClass     : FaultClass
  faultKind      : FaultKind
  severity       : Severity
  primaryCulprit : ProvisionId
  affected       : List ProvisionId
  evidence       : FaultEvidence
  deriving Repr, DecidableEq, BEq, Inhabited

/-- Check whether `FaultEvidence` actually holds against `idx` (and sibling list when needed). -/
def checkFaultEvidence (idx : IndexTree) (ev : FaultEvidence) : Bool :=
  match ev with
  | .danglingTarget src tgt _ =>
    idx.contains src && !(idx.contains tgt)
  | .inactiveTarget src tgt expectedSt _ =>
    idx.contains src &&
    match idx.lookupStatus tgt with
    | some st => st == expectedSt && !st.isActive
    | none => false
  | .missingSubdiv src parentTgt missingChild _ =>
    idx.contains src && idx.contains parentTgt && !(idx.contains missingChild)
  | .duplicateDesig _ _ id1 id2 =>
    idx.contains id1 && idx.contains id2 && (id1 != id2)
  | .gapDesig parentId _ _ missingId =>
    (parentId == "constitution" || idx.contains parentId) && !(idx.contains missingId)
  | .levelMismatch src tgt citedLvl actualLvl _ =>
    idx.contains src &&
    match idx.lookupLevel tgt with
    | some lvl => (lvl == actualLvl) && (citedLvl != lvl)
    | none => false
  | .brokenEnablingAuthority schId citedArt _ =>
    idx.contains schId &&
    match idx.lookupStatus citedArt with
    | some st => !st.isActive
    | none => true
  | .structuralSyntax src _ _ =>
    idx.contains src

/-- Check an entire list of proved faults against `idx`. -/
def allFaultsHold (idx : IndexTree) (faults : List ProvedFault) : Bool :=
  faults.all (fun f => checkFaultEvidence idx f.evidence)

end IndConst
