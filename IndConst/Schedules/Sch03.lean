/-
  IndConst/Schedules/Sch03.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Schedules.Sch03

def nodes : List ProvisionNode := [
  { id := "sch/3", level := .schedule, parentId := none, designation := "3", title := "THIRD SCHEDULE", status := .inForce, partId := none, provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "See also arts. 84 (a) and 173 (a)." } },
  { id := "sch/3/form/I", level := .scheduleForm, parentId := some "sch/3", designation := "I", title := "I Form of oath of office for a Minister for the Union:— “I, A. B., do swear in", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 16, year := 1963, amendingSection := "s. 5", actionType := .inserted, effectiveDate := "5-10-1963", rawFootnote := "Ins. by the Constitution (Sixteenth Amendment) Act, 1963, s. 5 (w.e.f. 5-10-1963)." } },
  { id := "sch/3/form/II", level := .scheduleForm, parentId := some "sch/3", designation := "II", title := "II Form of oath of secrecy for a Minister for the Union:— “I, A.B., do swear in", status := .inForce, partId := none, provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/3/form/III", level := .scheduleForm, parentId := some "sch/3", designation := "III", title := "III A Form of oath or affirmation to be made by a candidate for election to", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 16, year := 1963, amendingSection := "s. 5", actionType := .substituted, effectiveDate := "5-10-1963", rawFootnote := "Subs. by s. 5, ibid., for Form III. (w.e.f. 5-10-1963)." } },
  { id := "sch/3/form/IV", level := .scheduleForm, parentId := some "sch/3", designation := "IV", title := "IV Form of oath or affirmation to be made by the Judges of the Supreme Court and", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 16, year := 1963, amendingSection := "s. 5", actionType := .inserted, effectiveDate := "5-10-1963", rawFootnote := "Ins. by the Constitution (Sixteenth Amendment) Act, 1963, s. 5 (w.e.f. 5-10-1963)." } },
  { id := "sch/3/form/V", level := .scheduleForm, parentId := some "sch/3", designation := "V", title := "V Form of oath of office for a Minister for a State:— “I, A.B., do swear in the", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 16, year := 1963, amendingSection := "s. 5", actionType := .inserted, effectiveDate := "5-10-1963", rawFootnote := "Ins. by the Constitution (Sixteenth Amendment) Act, 1963, s. 5 (w.e.f. 5-10-1963)." } },
  { id := "sch/3/form/VI", level := .scheduleForm, parentId := some "sch/3", designation := "VI", title := "VI Form of oath of secrecy for a Minister for a State:— “I, A.B., do swear in", status := .inForce, partId := none, provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "sch/3/form/VII", level := .scheduleForm, parentId := some "sch/3", designation := "VII", title := "VII A Form of oath or affirmation to be made by a candidate for election to the", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 16, year := 1963, amendingSection := "s. 5", actionType := .substituted, effectiveDate := "5-10-1963", rawFootnote := "Subs. by s. 5, ibid., for Form VII (w.e.f. 5-10-1963)." } },
  { id := "sch/3/form/VIII", level := .scheduleForm, parentId := some "sch/3", designation := "VIII", title := "VIII Form of oath or affirmation to be made by the Judges of a High Court:— “I,", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 16, year := 1963, amendingSection := "s. 5", actionType := .inserted, effectiveDate := "5-10-1963", rawFootnote := "Ins. by the Constitution (Sixteenth Amendment) Act, 1963, s. 5 (w.e.f. 5-10-1963)." } }
]

def validRefs : List CrossRef := [
  { refId := "sch/3::ref_1", sourceProvision := "sch/3", targetProvision := "art/75", rawText := "Articles 75(4), 99, 124(6), 148(2), 164(3), 188 and 219", refKind := .internal, citedLevel := some .article },
  { refId := "sch/3::ref_2", sourceProvision := "sch/3", targetProvision := "art/99", rawText := "Articles 75(4), 99, 124(6), 148(2), 164(3), 188 and 219", refKind := .internal, citedLevel := some .article },
  { refId := "sch/3::ref_3", sourceProvision := "sch/3", targetProvision := "art/124", rawText := "Articles 75(4), 99, 124(6), 148(2), 164(3), 188 and 219", refKind := .internal, citedLevel := some .article },
  { refId := "sch/3::ref_4", sourceProvision := "sch/3", targetProvision := "art/148", rawText := "Articles 75(4), 99, 124(6), 148(2), 164(3), 188 and 219", refKind := .internal, citedLevel := some .article },
  { refId := "sch/3::ref_5", sourceProvision := "sch/3", targetProvision := "art/164", rawText := "Articles 75(4), 99, 124(6), 148(2), 164(3), 188 and 219", refKind := .internal, citedLevel := some .article },
  { refId := "sch/3::ref_6", sourceProvision := "sch/3", targetProvision := "art/188", rawText := "Articles 75(4), 99, 124(6), 148(2), 164(3), 188 and 219", refKind := .internal, citedLevel := some .article },
  { refId := "sch/3::ref_7", sourceProvision := "sch/3", targetProvision := "art/219", rawText := "Articles 75(4), 99, 124(6), 148(2), 164(3), 188 and 219", refKind := .internal, citedLevel := some .article }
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
    (allRefs.filter (fun r => r.refKind == .internal)).length = 7 := by
  decide

end IndConst.Schedules.Sch03
