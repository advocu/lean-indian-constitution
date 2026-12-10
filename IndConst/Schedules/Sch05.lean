/-
  IndConst/Schedules/Sch05.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Schedules.Sch05

def nodes : List ProvisionNode := [
  { id := "sch/5", level := .schedule, parentId := none, designation := "5", title := "FIFTH SCHEDULE", status := .inForce, partId := none, provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/A/para/1", level := .schedulePara, parentId := some "sch/5", designation := "1", title := "Interpretation", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 29 and Sch.", actionType := .omitted, effectiveDate := "1-11-1956", rawFootnote := "The words and letters “means a State specified in Part A or Part B of the First Schedule but” omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11" } },
  { id := "sch/5/part/A/para/2", level := .schedulePara, parentId := some "sch/5", designation := "2", title := "Executive power of a State in Scheduled Areas", status := .inForce, partId := none, provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/A/para/3", level := .schedulePara, parentId := some "sch/5", designation := "3", title := "Report by the Governor *** to the President regarding the administration of Scheduled Areas", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 29 and Sch.", actionType := .omitted, effectiveDate := "1-11-1956", rawFootnote := "The words “or Rajpramukh” omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956)." } },
  { id := "sch/5/part/B/para/4", level := .schedulePara, parentId := some "sch/5", designation := "4", title := "Tribes Advisory Council", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 29 and Sch.", actionType := .omitted, effectiveDate := "1-11-1956", rawFootnote := "The words “or Rajpramukh, as the case may be” omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956)." } },
  { id := "sch/5/part/B/para/5", level := .schedulePara, parentId := some "sch/5", designation := "5", title := "Law applicable to Scheduled Areas", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 29 and Sch.", actionType := .omitted, effectiveDate := "1-11-1956", rawFootnote := "The words “or Rajpramukh, as the case may be” omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956)." } },
  { id := "sch/5/part/C/para/6", level := .schedulePara, parentId := some "sch/5", designation := "6", title := "Scheduled Areas", status := .inForce, partId := none, provenance := { originKind := .statutoryReorganisation, amendmentNumber := none, year := 1976, amendingSection := "s. 2", actionType := .inserted, effectiveDate := "7-9-1976", rawFootnote := "Ins. by the Fifth Schedule to the Constitution (Amendment) Act, 1976 (101 of 1976), s. 2 (w.e.f. 7-9-1976)." } },
  { id := "sch/5/part/D/para/7", level := .schedulePara, parentId := some "sch/5", designation := "7", title := "Amendment of the Schedule", status := .inForce, partId := none, provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } }
]

def validRefs : List CrossRef := [
  { refId := "sch/5::ref_1", sourceProvision := "sch/5", targetProvision := "art/244/cl/1", rawText := "Article 244(1)", refKind := .internal, citedLevel := some .clause },
  { refId := "sch/5::ref_2", sourceProvision := "sch/5", targetProvision := "art/244", rawText := "Article 244(1)", refKind := .internal, citedLevel := some .article },
  { refId := "sch/5/part/A/para/1::ref_1", sourceProvision := "sch/5/part/A/para/1", targetProvision := "rel/this_schedule", rawText := "this Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/5/part/A/para/2::ref_1", sourceProvision := "sch/5/part/A/para/2", targetProvision := "rel/this_schedule", rawText := "this Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/5/part/B/para/5::ref_1", sourceProvision := "sch/5/part/B/para/5", targetProvision := "rel/this_paragraph", rawText := "this paragraph", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/5/part/C/para/6::ref_1", sourceProvision := "sch/5/part/C/para/6", targetProvision := "rel/this_paragraph", rawText := "this paragraph", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/5/part/D/para/7::ref_1", sourceProvision := "sch/5/part/D/para/7", targetProvision := "rel/this_schedule", rawText := "this Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/5/part/D/para/7::ref_2", sourceProvision := "sch/5/part/D/para/7", targetProvision := "rel/this_paragraph", rawText := "this paragraph", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/5/part/D/para/7::ref_3", sourceProvision := "sch/5/part/D/para/7", targetProvision := "art/368", rawText := "article 368", refKind := .internal, citedLevel := some .article }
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
    (allRefs.filter (fun r => r.refKind == .internal)).length = 3 := by
  decide

end IndConst.Schedules.Sch05
