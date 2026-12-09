/-
  IndConst/Parts/Preamble.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Parts.Preamble

def nodes : List ProvisionNode := [
  { id := "preamble", level := .preamble, parentId := none, designation := "preamble", title := "Preamble", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 42, year := 1976, amendingSection := "s.2", actionType := .substituted, effectiveDate := "3-1-1977", rawFootnote := "Subs. by the Constitution (Forty-second Amendment) Act, 1976, s.2, for “SOVEREIGN DEMOCRATIC REPUBLIC” (w.e.f. 3-1-1977)." } }
]

def validRefs : List CrossRef := [

]

def nonInternalOrFlaggedRefs : List CrossRef := [

]

/-- the index agrees with the refs the pipeline classified valid -/
theorem validRefs_hold : allValidRefs constitutionIndex validRefs = true := by decide

def allRefs : List CrossRef := validRefs ++ nonInternalOrFlaggedRefs

def failingRefIds : List String := []

/-- Exact list of refIds in `allRefs` that fail `isValidActiveRef constitutionIndex`. -/
theorem refs_exceptions_exact :
    (allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) = failingRefIds := by
  decide

/-- Exact count of internal refs in `allRefs`. -/
theorem internalRefs_count :
    (allRefs.filter (fun r => r.refKind == .internal)).length = 0 := by
  decide

end IndConst.Parts.Preamble
