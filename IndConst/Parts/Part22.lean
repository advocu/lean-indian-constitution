/-
  IndConst/Parts/Part22.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Parts.Part22

def nodes : List ProvisionNode := [
  { id := "part/XXII", level := .part, parentId := none, designation := "XXII", title := "Short Title, Commencement, Authoritative Text in Hindi and Repeals", status := .inForce, partId := some "part/XXII", provenance := { originKind := .amendmentAct, amendmentNumber := some 58, year := 1987, amendingSection := "s. 2", actionType := .inserted, effectiveDate := "9-12-1987", rawFootnote := "Ins. by the Constitution (Fifty-eighth Amendment) Act, 1987, s. 2 (w.e.f. 9-12-1987)." } },
  { id := "art/393", level := .article, parentId := some "part/XXII", designation := "393", title := "Short title.", status := .inForce, partId := some "part/XXII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/394", level := .article, parentId := some "part/XXII", designation := "394", title := "Commencement.", status := .inForce, partId := some "part/XXII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/394A", level := .article, parentId := some "part/XXII", designation := "394A", title := "Authoritative text in the Hindi language.", status := .inForce, partId := some "part/XXII", provenance := { originKind := .amendmentAct, amendmentNumber := some 58, year := 1987, amendingSection := "s. 3", actionType := .inserted, effectiveDate := "9-12-1987", rawFootnote := "Art. 394A ins. by s. 3, ibid. (w.e.f. 9-12-1987)." } },
  { id := "art/394A/cl/1", level := .clause, parentId := some "art/394A", designation := "1", title := "(1)", status := .inForce, partId := some "part/XXII", provenance := { originKind := .amendmentAct, amendmentNumber := some 58, year := 1987, amendingSection := "s. 3", actionType := .inserted, effectiveDate := "9-12-1987", rawFootnote := "Art. 394A ins. by s. 3, ibid. (w.e.f. 9-12-1987)." } },
  { id := "art/394A/cl/1/scl/a", level := .subClause, parentId := some "art/394A/cl/1", designation := "a", title := "(a)", status := .inForce, partId := some "part/XXII", provenance := { originKind := .amendmentAct, amendmentNumber := some 58, year := 1987, amendingSection := "s. 3", actionType := .inserted, effectiveDate := "9-12-1987", rawFootnote := "Art. 394A ins. by s. 3, ibid. (w.e.f. 9-12-1987)." } },
  { id := "art/394A/cl/1/scl/b", level := .subClause, parentId := some "art/394A/cl/1", designation := "b", title := "(b)", status := .inForce, partId := some "part/XXII", provenance := { originKind := .amendmentAct, amendmentNumber := some 58, year := 1987, amendingSection := "s. 3", actionType := .inserted, effectiveDate := "9-12-1987", rawFootnote := "Art. 394A ins. by s. 3, ibid. (w.e.f. 9-12-1987)." } },
  { id := "art/394A/cl/2", level := .clause, parentId := some "art/394A", designation := "2", title := "(2)", status := .inForce, partId := some "part/XXII", provenance := { originKind := .amendmentAct, amendmentNumber := some 58, year := 1987, amendingSection := "s. 3", actionType := .inserted, effectiveDate := "9-12-1987", rawFootnote := "Art. 394A ins. by s. 3, ibid. (w.e.f. 9-12-1987)." } },
  { id := "art/394A/cl/3", level := .clause, parentId := some "art/394A", designation := "3", title := "(3)", status := .inForce, partId := some "part/XXII", provenance := { originKind := .amendmentAct, amendmentNumber := some 58, year := 1987, amendingSection := "s. 3", actionType := .inserted, effectiveDate := "9-12-1987", rawFootnote := "Art. 394A ins. by s. 3, ibid. (w.e.f. 9-12-1987)." } },
  { id := "art/395", level := .article, parentId := some "part/XXII", designation := "395", title := "Repeals.", status := .inForce, partId := some "part/XXII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } }
]

def validRefs : List CrossRef := [
  { refId := "art/394::ref_1", sourceProvision := "art/394", targetProvision := "art/5", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_2", sourceProvision := "art/394", targetProvision := "art/6", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_3", sourceProvision := "art/394", targetProvision := "art/7", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_4", sourceProvision := "art/394", targetProvision := "art/8", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_5", sourceProvision := "art/394", targetProvision := "art/9", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_6", sourceProvision := "art/394", targetProvision := "art/60", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_7", sourceProvision := "art/394", targetProvision := "art/324", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_8", sourceProvision := "art/394", targetProvision := "art/366", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_9", sourceProvision := "art/394", targetProvision := "art/367", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_14", sourceProvision := "art/394", targetProvision := "art/392", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_15", sourceProvision := "art/394", targetProvision := "art/393", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394A/cl/2::ref_1", sourceProvision := "art/394A/cl/2", targetProvision := "art/394A/cl/1", rawText := "clause (1)", refKind := .internal, citedLevel := some .clause },
  { refId := "art/394A/cl/3::ref_1", sourceProvision := "art/394A/cl/3", targetProvision := "rel/this_article", rawText := "this article", refKind := .selfOrRelative, citedLevel := none },
  { refId := "art/395::ref_1", sourceProvision := "art/395", targetProvision := "ext/government_of_india_act_1935", rawText := "Government of India Act, 1935", refKind := .externalStatute, citedLevel := none },
  { refId := "art/395::ref_2", sourceProvision := "art/395", targetProvision := "ext/indian_independence_act_1947", rawText := "Indian Independence Act, 1947", refKind := .externalStatute, citedLevel := none },
  { refId := "art/395::ref_3", sourceProvision := "art/395", targetProvision := "ext/abolition_of_privy_council_jurisdiction_act_1949", rawText := "Abolition of Privy Council Jurisdiction Act, 1949", refKind := .externalStatute, citedLevel := none }
]

def nonInternalOrFlaggedRefs : List CrossRef := [
  { refId := "art/394::ref_10", sourceProvision := "art/394", targetProvision := "art/379", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_11", sourceProvision := "art/394", targetProvision := "art/380", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_12", sourceProvision := "art/394", targetProvision := "art/388", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article },
  { refId := "art/394::ref_13", sourceProvision := "art/394", targetProvision := "art/391", rawText := "articles 5, 6, 7, 8, 9, 60, 324, 366, 367, 379, 380, 388, 391, 392 and 393", refKind := .internal, citedLevel := some .article }
]

/-- the index agrees with the refs the pipeline classified valid -/
theorem validRefs_hold : allValidRefs constitutionIndex validRefs = true := by decide

def allRefs : List CrossRef := validRefs ++ nonInternalOrFlaggedRefs

def failingRefIds : List String := ["art/394::ref_10", "art/394::ref_11", "art/394::ref_12", "art/394::ref_13"]

/-- Exact list of refIds in `allRefs` that fail `isValidActiveRef constitutionIndex`. -/
theorem refs_exceptions_exact :
    (allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) = failingRefIds := by
  decide

/-- Exact count of internal refs in `allRefs`. -/
theorem internalRefs_count :
    (allRefs.filter (fun r => r.refKind == .internal)).length = 16 := by
  decide

end IndConst.Parts.Part22
