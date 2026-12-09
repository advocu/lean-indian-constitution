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

theorem validRefs_hold : allValidRefs constitutionIndex validRefs = true := by decide

end IndConst.Parts.Part07
