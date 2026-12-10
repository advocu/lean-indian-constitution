/-
  IndConst/Parts/Part02.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Parts.Part02

def nodes : List ProvisionNode := [
  { id := "part/II", level := .part, parentId := none, designation := "II", title := "Citizenship", status := .inForce, partId := some "part/II", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/5", level := .article, parentId := some "part/II", designation := "5", title := "Citizenship at the commencement of the Constitution.", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/5/scl/a", level := .subClause, parentId := some "art/5", designation := "a", title := "(a)", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/5/scl/b", level := .subClause, parentId := some "art/5", designation := "b", title := "(b)", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/5/scl/c", level := .subClause, parentId := some "art/5", designation := "c", title := "(c)", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/6", level := .article, parentId := some "part/II", designation := "6", title := "Rights of citizenship of certain persons who have migrated to India from Pakistan.", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/6/scl/a", level := .subClause, parentId := some "art/6", designation := "a", title := "(a)", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/6/scl/b", level := .subClause, parentId := some "art/6", designation := "b", title := "(b)", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/6/scl/b/item/ii", level := .item, parentId := some "art/6/scl/b", designation := "ii", title := "(ii)", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/6/proviso/1", level := .proviso, parentId := some "art/6", designation := "Proviso 1", title := "Proviso 1: Provided that no person shall be so registered unless he has", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/7", level := .article, parentId := some "part/II", designation := "7", title := "Rights of citizenship of certain migrants to Pakistan.", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/7/proviso/1", level := .proviso, parentId := some "art/7", designation := "Proviso 1", title := "Proviso 1: Provided that nothing in this article shall apply to a perso", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/8", level := .article, parentId := some "part/II", designation := "8", title := "Rights of citizenship of certain persons of Indian origin residing outside India.", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/9", level := .article, parentId := some "part/II", designation := "9", title := "Persons voluntarily acquiring citizenship of a foreign State not to be citizens.", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/10", level := .article, parentId := some "part/II", designation := "10", title := "Continuance of the rights of citizenship.", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/11", level := .article, parentId := some "part/II", designation := "11", title := "Parliament to regulate the right of citizenship by law.", status := .inForce, partId := some "part/II", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } }
]

def validRefs : List CrossRef := [
  { refId := "art/6::ref_1", sourceProvision := "art/6", targetProvision := "ext/government_of_india_act_1935", rawText := "Government of India Act, 1935", refKind := .externalStatute, citedLevel := none },
  { refId := "art/6::ref_2", sourceProvision := "art/6", targetProvision := "hist/before_the_commencement_of_this_constitution", rawText := "before the commencement of this Constitution", refKind := .historical, citedLevel := none },
  { refId := "art/6::ref_3", sourceProvision := "art/6", targetProvision := "art/5", rawText := "article 5, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/7::ref_1", sourceProvision := "art/7", targetProvision := "rel/this_article", rawText := "this article", refKind := .selfOrRelative, citedLevel := none },
  { refId := "art/7::ref_3", sourceProvision := "art/7", targetProvision := "art/5", rawText := "articles 5 and 6, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/7::ref_4", sourceProvision := "art/7", targetProvision := "art/6", rawText := "articles 5 and 6, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/8::ref_1", sourceProvision := "art/8", targetProvision := "ext/government_of_india_act_1935", rawText := "Government of India Act, 1935", refKind := .externalStatute, citedLevel := none },
  { refId := "art/8::ref_2", sourceProvision := "art/8", targetProvision := "art/5", rawText := "article 5, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/9::ref_1", sourceProvision := "art/9", targetProvision := "art/5", rawText := "article 5, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/9::ref_2", sourceProvision := "art/9", targetProvision := "art/6", rawText := "article 6 or ", refKind := .internal, citedLevel := some .article },
  { refId := "art/9::ref_3", sourceProvision := "art/9", targetProvision := "art/8", rawText := "article 8, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/10::ref_1", sourceProvision := "art/10", targetProvision := "rel/this_part", rawText := "this Part", refKind := .selfOrRelative, citedLevel := none },
  { refId := "art/11::ref_1", sourceProvision := "art/11", targetProvision := "rel/this_part", rawText := "this Part", refKind := .selfOrRelative, citedLevel := none }
]

def nonInternalOrFlaggedRefs : List CrossRef := [
  { refId := "art/7::ref_2", sourceProvision := "art/7", targetProvision := "art/6/scl/b", rawText := "clause (b) of article 6", refKind := .internal, citedLevel := some .clause }
]

/-- the index agrees with the refs the pipeline classified valid -/
theorem validRefs_hold : allValidRefs constitutionIndex validRefs = true := by decide

def allRefs : List CrossRef := validRefs ++ nonInternalOrFlaggedRefs

def failingRefIds : List String := ["art/7::ref_2"]

/-- Exact list of refIds in `allRefs` that fail `isValidActiveRef constitutionIndex`. -/
theorem refs_exceptions_exact :
    (allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) = failingRefIds := by
  decide

/-- Exact count of internal refs in `allRefs`. -/
theorem internalRefs_count :
    (allRefs.filter (fun r => r.refKind == .internal)).length = 8 := by
  decide

end IndConst.Parts.Part02
