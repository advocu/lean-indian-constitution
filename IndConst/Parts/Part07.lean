/-
  IndConst/Parts/Part07.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Parts.Part07

def nodes : List ProvisionNode := [
  { id := "part/VII", level := .part, parentId := none, designation := "VII", title := "The States in Part B of the First Schedule", status := .omitted, partId := some "part/VII", provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 29 and Sch.", actionType := .omitted, effectiveDate := "1-11-1956", rawFootnote := "Omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956)" } },
  { id := "art/238", level := .article, parentId := some "part/VII", designation := "238", title := "Omitted.]", status := .omitted, partId := some "part/VII", provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 29 and Sch.", actionType := .omitted, effectiveDate := "1-11-1956", rawFootnote := "Omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956)." } }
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

end IndConst.Parts.Part07
