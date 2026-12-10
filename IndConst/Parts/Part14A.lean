/-
  IndConst/Parts/Part14A.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Parts.Part14A

def nodes : List ProvisionNode := [
  { id := "part/XIVA", level := .part, parentId := none, designation := "XIVA", title := "Tribunals", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .amendmentAct, amendmentNumber := some 42, year := 1976, amendingSection := "s. 46", actionType := .inserted, effectiveDate := "3-1-1977", rawFootnote := "Ins. by the Constitution (Forty-second Amendment) Act, 1976, s. 46 (w.e.f. 3-1-1977)." } },
  { id := "art/323A", level := .article, parentId := some "part/XIVA", designation := "323A", title := "Administrative tribunals.", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .amendmentAct, amendmentNumber := some 42, year := 1976, amendingSection := "s. 46", actionType := .inserted, effectiveDate := "3-1-1977", rawFootnote := "Ins. by the Constitution (Forty-second Amendment) Act, 1976, s. 46 (w.e.f. 3-1-1977)." } },
  { id := "art/323A/cl/1", level := .clause, parentId := some "art/323A", designation := "1", title := "(1)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/2", level := .clause, parentId := some "art/323A", designation := "2", title := "(2)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/2/scl/a", level := .subClause, parentId := some "art/323A/cl/2", designation := "a", title := "(a)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/2/scl/b", level := .subClause, parentId := some "art/323A/cl/2", designation := "b", title := "(b)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/2/scl/c", level := .subClause, parentId := some "art/323A/cl/2", designation := "c", title := "(c)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/2/scl/d", level := .subClause, parentId := some "art/323A/cl/2", designation := "d", title := "(d)", status := .judiciallyStruckDown, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/2/scl/e", level := .subClause, parentId := some "art/323A/cl/2", designation := "e", title := "(e)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/2/scl/f", level := .subClause, parentId := some "art/323A/cl/2", designation := "f", title := "(f)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/2/scl/g", level := .subClause, parentId := some "art/323A/cl/2", designation := "g", title := "(g)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323A/cl/3", level := .clause, parentId := some "art/323A", designation := "3", title := "(3)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B", level := .article, parentId := some "part/XIVA", designation := "323B", title := "Tribunals for other matters.", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .amendmentAct, amendmentNumber := some 42, year := 1976, amendingSection := "s. 46", actionType := .inserted, effectiveDate := "3-1-1977", rawFootnote := "Ins. by the Constitution (Forty-second Amendment) Act, 1976, s. 46 (w.e.f. 3-1-1977)." } },
  { id := "art/323B/cl/1", level := .clause, parentId := some "art/323B", designation := "1", title := "(1)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2", level := .clause, parentId := some "art/323B", designation := "2", title := "(2)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/a", level := .subClause, parentId := some "art/323B/cl/2", designation := "a", title := "(a)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/b", level := .subClause, parentId := some "art/323B/cl/2", designation := "b", title := "(b)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/c", level := .subClause, parentId := some "art/323B/cl/2", designation := "c", title := "(c)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/d", level := .subClause, parentId := some "art/323B/cl/2", designation := "d", title := "(d)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/e", level := .subClause, parentId := some "art/323B/cl/2", designation := "e", title := "(e)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/f", level := .subClause, parentId := some "art/323B/cl/2", designation := "f", title := "(f)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/g", level := .subClause, parentId := some "art/323B/cl/2", designation := "g", title := "(g)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/h", level := .subClause, parentId := some "art/323B/cl/2", designation := "h", title := "(h)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .amendmentAct, amendmentNumber := some 75, year := 1993, amendingSection := "s. 2", actionType := .inserted, effectiveDate := "15-5-1994", rawFootnote := "Ins. by the Constitution (Seventy-fifth Amendment) Act, 1993, s. 2 (w.e.f. 15-5-1994)." } },
  { id := "art/323B/cl/2/scl/i", level := .subClause, parentId := some "art/323B/cl/2", designation := "i", title := "(i)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/2/scl/i/item/i", level := .item, parentId := some "art/323B/cl/2/scl/i", designation := "i", title := "(i)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .original1950, amendmentNumber := none, year := 1994, amendingSection := "", actionType := .renumbered, effectiveDate := "15-5-1994", rawFootnote := "Sub-clause (h) re-lettered as sub-clause (i) by s. 2, ibid. (w.e.f. 15-5-1994)." } },
  { id := "art/323B/cl/2/scl/j", level := .subClause, parentId := some "art/323B/cl/2", designation := "j", title := "(j)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .amendmentAct, amendmentNumber := some 75, year := 1993, amendingSection := "s. 2", actionType := .renumbered, effectiveDate := "15-5-1994", rawFootnote := "Sub-clause (i) re-lettered as sub-clause (j) by the Constitution (Seventy-fifth Amendment) Act, 1993, s. 2 (w.e.f. 15-5-1994)." } },
  { id := "art/323B/cl/3", level := .clause, parentId := some "art/323B", designation := "3", title := "(3)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/3/scl/a", level := .subClause, parentId := some "art/323B/cl/3", designation := "a", title := "(a)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/3/scl/b", level := .subClause, parentId := some "art/323B/cl/3", designation := "b", title := "(b)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/3/scl/c", level := .subClause, parentId := some "art/323B/cl/3", designation := "c", title := "(c)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/3/scl/d", level := .subClause, parentId := some "art/323B/cl/3", designation := "d", title := "(d)", status := .judiciallyStruckDown, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/3/scl/e", level := .subClause, parentId := some "art/323B/cl/3", designation := "e", title := "(e)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/3/scl/f", level := .subClause, parentId := some "art/323B/cl/3", designation := "f", title := "(f)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/4", level := .clause, parentId := some "art/323B", designation := "4", title := "(4)", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/323B/cl/4/expl/1", level := .explanation, parentId := some "art/323B/cl/4", designation := "Explanation", title := "Explanation", status := .inForce, partId := some "part/XIVA", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } }
]

def validRefs : List CrossRef := [
  { refId := "art/323A/cl/2::ref_1", sourceProvision := "art/323A/cl/2", targetProvision := "art/371D/cl/3", rawText := "clause (3) of article 371D", refKind := .internal, citedLevel := some .clause },
  { refId := "art/323A/cl/2::ref_2", sourceProvision := "art/323A/cl/2", targetProvision := "art/136", rawText := "article 136, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/323A/cl/2::ref_3", sourceProvision := "art/323A/cl/2", targetProvision := "art/371D", rawText := "article 371D", refKind := .internal, citedLevel := some .article },
  { refId := "art/323A/cl/2::ref_4", sourceProvision := "art/323A/cl/2", targetProvision := "art/323A/cl/1", rawText := "clause (1)", refKind := .internal, citedLevel := some .clause },
  { refId := "art/323A/cl/3::ref_1", sourceProvision := "art/323A/cl/3", targetProvision := "rel/this_article", rawText := "this article", refKind := .selfOrRelative, citedLevel := none },
  { refId := "art/323B/cl/1::ref_1", sourceProvision := "art/323B/cl/1", targetProvision := "art/323B/cl/2", rawText := "clause (2)", refKind := .internal, citedLevel := some .clause },
  { refId := "art/323B/cl/2::ref_1", sourceProvision := "art/323B/cl/2", targetProvision := "rel/this_article", rawText := "this article", refKind := .selfOrRelative, citedLevel := none },
  { refId := "art/323B/cl/2::ref_2", sourceProvision := "art/323B/cl/2", targetProvision := "art/31A", rawText := "article 31A or ", refKind := .internal, citedLevel := some .article },
  { refId := "art/323B/cl/2::ref_3", sourceProvision := "art/323B/cl/2", targetProvision := "art/329", rawText := "article 329 and ", refKind := .internal, citedLevel := some .article },
  { refId := "art/323B/cl/2::ref_5", sourceProvision := "art/323B/cl/2", targetProvision := "art/323B/cl/1", rawText := "clause (1)", refKind := .internal, citedLevel := some .clause },
  { refId := "art/323B/cl/3::ref_1", sourceProvision := "art/323B/cl/3", targetProvision := "art/136", rawText := "article 136, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/323B/cl/3::ref_2", sourceProvision := "art/323B/cl/3", targetProvision := "art/323B/cl/1", rawText := "clause (1)", refKind := .internal, citedLevel := some .clause },
  { refId := "art/323B/cl/4::ref_1", sourceProvision := "art/323B/cl/4", targetProvision := "rel/this_article", rawText := "this article", refKind := .selfOrRelative, citedLevel := none },
  { refId := "art/323B/cl/4::ref_2", sourceProvision := "art/323B/cl/4", targetProvision := "part/XI", rawText := "Part XI", refKind := .internal, citedLevel := some .part }
]

def nonInternalOrFlaggedRefs : List CrossRef := [
  { refId := "art/323B/cl/2::ref_4", sourceProvision := "art/323B/cl/2", targetProvision := "art/329A", rawText := "article 329A", refKind := .internal, citedLevel := some .article }
]

/-- the index agrees with the refs the pipeline classified valid -/
theorem validRefs_hold : allValidRefs constitutionIndex validRefs = true := by decide

def allRefs : List CrossRef := validRefs ++ nonInternalOrFlaggedRefs

def failingRefIds : List String := ["art/323B/cl/2::ref_4"]

/-- Exact list of refIds in `allRefs` that fail `isValidActiveRef constitutionIndex`. -/
theorem refs_exceptions_exact :
    (allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) = failingRefIds := by
  decide

/-- Exact count of internal refs in `allRefs`. -/
theorem internalRefs_count :
    (allRefs.filter (fun r => r.refKind == .internal)).length = 12 := by
  decide

end IndConst.Parts.Part14A
