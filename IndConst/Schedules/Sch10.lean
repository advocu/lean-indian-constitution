/-
  IndConst/Schedules/Sch10.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Schedules.Sch10

def nodes : List ProvisionNode := [
  { id := "sch/10", level := .schedule, parentId := none, designation := "10", title := "TENTH SCHEDULE", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 52, year := 1985, amendingSection := "s. 6", actionType := .inserted, effectiveDate := "1-3-1985", rawFootnote := "Tenth Schedule added by the Constitution (Fifty-second Amendment) Act, 1985, s. 6 (w.e.f. 1-3-1985)." } },
  { id := "sch/10/para/1", level := .schedulePara, parentId := some "sch/10", designation := "1", title := "Interpretation", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 52, year := 1985, amendingSection := "s. 6", actionType := .inserted, effectiveDate := "1-3-1985", rawFootnote := "Tenth Schedule added by the Constitution (Fifty-second Amendment) Act, 1985, s. 6 (w.e.f. 1-3-1985)." } },
  { id := "sch/10/para/2", level := .schedulePara, parentId := some "sch/10", designation := "2", title := "Disqualification on ground of defection", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 52, year := 1985, amendingSection := "s. 6", actionType := .inserted, effectiveDate := "1-3-1985", rawFootnote := "Tenth Schedule added by the Constitution (Fifty-second Amendment) Act, 1985, s. 6 (w.e.f. 1-3-1985)." } },
  { id := "sch/10/para/3", level := .schedulePara, parentId := some "sch/10", designation := "3", title := "Disqualification on ground of defection not to apply in case of split", status := .omitted, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 91, year := 2003, amendingSection := "s. 5", actionType := .omitted, effectiveDate := "1-1-2004", rawFootnote := "Paragraph 3 omitted by the Constitution (Ninety-first Amendment) Act, 2003, s. 5 (w.e.f. 1-1-2004)." } },
  { id := "sch/10/para/4", level := .schedulePara, parentId := some "sch/10", designation := "4", title := "Disqualification on ground of defection not to apply in case of merger", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 52, year := 1985, amendingSection := "s. 6", actionType := .inserted, effectiveDate := "1-3-1985", rawFootnote := "Tenth Schedule added by the Constitution (Fifty-second Amendment) Act, 1985, s. 6 (w.e.f. 1-3-1985)." } },
  { id := "sch/10/para/5", level := .schedulePara, parentId := some "sch/10", designation := "5", title := "Exemption", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 52, year := 1985, amendingSection := "s. 6", actionType := .inserted, effectiveDate := "1-3-1985", rawFootnote := "Tenth Schedule added by the Constitution (Fifty-second Amendment) Act, 1985, s. 6 (w.e.f. 1-3-1985)." } },
  { id := "sch/10/para/6", level := .schedulePara, parentId := some "sch/10", designation := "6", title := "Decision on questions as to disqualification on ground of defection", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 52, year := 1985, amendingSection := "s. 6", actionType := .inserted, effectiveDate := "1-3-1985", rawFootnote := "Tenth Schedule added by the Constitution (Fifty-second Amendment) Act, 1985, s. 6 (w.e.f. 1-3-1985)." } },
  { id := "sch/10/para/7", level := .schedulePara, parentId := some "sch/10", designation := "7", title := "Bar of jurisdiction of courts", status := .judiciallyStruckDown, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 52, year := 1985, amendingSection := "s. 6", actionType := .inserted, effectiveDate := "1-3-1985", rawFootnote := "Tenth Schedule added by the Constitution (Fifty-second Amendment) Act, 1985, s. 6 (w.e.f. 1-3-1985)." } },
  { id := "sch/10/para/8", level := .schedulePara, parentId := some "sch/10", designation := "8", title := "Rules", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 52, year := 1985, amendingSection := "s. 6", actionType := .inserted, effectiveDate := "1-3-1985", rawFootnote := "Tenth Schedule added by the Constitution (Fifty-second Amendment) Act, 1985, s. 6 (w.e.f. 1-3-1985)." } }
]

def validRefs : List CrossRef := [
  { refId := "sch/10::ref_1", sourceProvision := "sch/10", targetProvision := "art/102", rawText := "Articles 102(2) and 191(2)", refKind := .internal, citedLevel := some .article },
  { refId := "sch/10::ref_2", sourceProvision := "sch/10", targetProvision := "art/191", rawText := "Articles 102(2) and 191(2)", refKind := .internal, citedLevel := some .article },
  { refId := "sch/10/para/1::ref_1", sourceProvision := "sch/10/para/1", targetProvision := "rel/this_schedule", rawText := "this Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/1::ref_2", sourceProvision := "sch/10/para/1", targetProvision := "sch/10/para/2", rawText := "paragraph 2", refKind := .internal, citedLevel := some .schedulePara },
  { refId := "sch/10/para/1::ref_3", sourceProvision := "sch/10/para/1", targetProvision := "sch/10/para/4", rawText := "paragraph 4", refKind := .internal, citedLevel := some .schedulePara },
  { refId := "sch/10/para/2::ref_1", sourceProvision := "sch/10/para/2", targetProvision := "hist/commencement_of_the_constitution_fifty_second_am", rawText := "commencement of the Constitution (Fifty- second Amendment) Act, 1985", refKind := .historical, citedLevel := none },
  { refId := "sch/10/para/2::ref_2", sourceProvision := "sch/10/para/2", targetProvision := "rel/this_paragraph", rawText := "this paragraph", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/2::ref_3", sourceProvision := "sch/10/para/2", targetProvision := "art/99", rawText := "article 99", refKind := .internal, citedLevel := some .article },
  { refId := "sch/10/para/2::ref_4", sourceProvision := "sch/10/para/2", targetProvision := "art/188", rawText := "article 188", refKind := .internal, citedLevel := some .article },
  { refId := "sch/10/para/4::ref_1", sourceProvision := "sch/10/para/4", targetProvision := "rel/this_paragraph", rawText := "this paragraph", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/4::ref_2", sourceProvision := "sch/10/para/4", targetProvision := "sch/10/para/2", rawText := "paragraph 2", refKind := .internal, citedLevel := some .schedulePara },
  { refId := "sch/10/para/5::ref_1", sourceProvision := "sch/10/para/5", targetProvision := "rel/this_schedule", rawText := "this Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/6::ref_1", sourceProvision := "sch/10/para/6", targetProvision := "rel/this_schedule", rawText := "this Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/6::ref_2", sourceProvision := "sch/10/para/6", targetProvision := "rel/this_paragraph", rawText := "this paragraph", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/6::ref_3", sourceProvision := "sch/10/para/6", targetProvision := "art/122", rawText := "article 122", refKind := .internal, citedLevel := some .article },
  { refId := "sch/10/para/6::ref_4", sourceProvision := "sch/10/para/6", targetProvision := "art/212", rawText := "article 212", refKind := .internal, citedLevel := some .article },
  { refId := "sch/10/para/7::ref_1", sourceProvision := "sch/10/para/7", targetProvision := "rel/this_schedule", rawText := "this Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/8::ref_1", sourceProvision := "sch/10/para/8", targetProvision := "rel/this_paragraph", rawText := "this paragraph", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/8::ref_2", sourceProvision := "sch/10/para/8", targetProvision := "rel/this_schedule", rawText := "this Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "sch/10/para/8::ref_3", sourceProvision := "sch/10/para/8", targetProvision := "art/105", rawText := "article 105", refKind := .internal, citedLevel := some .article },
  { refId := "sch/10/para/8::ref_4", sourceProvision := "sch/10/para/8", targetProvision := "art/194", rawText := "article 194, ", refKind := .internal, citedLevel := some .article },
  { refId := "sch/10/para/8::ref_5", sourceProvision := "sch/10/para/8", targetProvision := "sch/10/para/2", rawText := "paragraph 2", refKind := .internal, citedLevel := some .schedulePara },
  { refId := "sch/10/para/8::ref_6", sourceProvision := "sch/10/para/8", targetProvision := "sch/10/para/6", rawText := "paragraph 6", refKind := .internal, citedLevel := some .schedulePara }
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
    (allRefs.filter (fun r => r.refKind == .internal)).length = 13 := by
  decide

end IndConst.Schedules.Sch10
