/-
  IndConst/Schedules/Sch05.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Schedules.Sch05

def nodes : List ProvisionNode := [
  { id := "sch/5", level := .schedule, parentId := none, designation := "5", title := "FIFTH SCHEDULE", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/A/para/1", level := .schedulePara, parentId := some "sch/5", designation := "1", title := "sch/5/part/A/para/1", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/A/para/2", level := .schedulePara, parentId := some "sch/5", designation := "2", title := "sch/5/part/A/para/2", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/A/para/3", level := .schedulePara, parentId := some "sch/5", designation := "3", title := "sch/5/part/A/para/3", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/B/para/4", level := .schedulePara, parentId := some "sch/5", designation := "4", title := "sch/5/part/B/para/4", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/B/para/5", level := .schedulePara, parentId := some "sch/5", designation := "5", title := "sch/5/part/B/para/5", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/C/para/6", level := .schedulePara, parentId := some "sch/5", designation := "6", title := "sch/5/part/C/para/6", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/5/part/D/para/7", level := .schedulePara, parentId := some "sch/5", designation := "7", title := "sch/5/part/D/para/7", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } }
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

theorem validRefs_hold : allValidRefs constitutionIndex validRefs = true := by decide

end IndConst.Schedules.Sch05
