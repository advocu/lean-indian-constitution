/-
  IndConst/Parts/Part01.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Parts.Part01

def nodes : List ProvisionNode := [
  { id := "part/I", level := .part, parentId := none, designation := "I", title := "The Union and its Territory", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/1", level := .article, parentId := some "part/I", designation := "1", title := "Name and territory of the Union.", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/1/cl/1", level := .clause, parentId := some "art/1", designation := "1", title := "(1)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/1/cl/2", level := .clause, parentId := some "art/1", designation := "2", title := "(2)", status := .inForce, partId := some "part/I", provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 2", actionType := .substituted, effectiveDate := "1-11-1956", rawFootnote := "Subs. by the Constitution (Seventh Amendment) Act, 1956, s. 2, for cl. (2) (w.e.f. 1-11-1956)." } },
  { id := "art/1/cl/3", level := .clause, parentId := some "art/1", designation := "3", title := "(3)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/1/cl/3/scl/a", level := .subClause, parentId := some "art/1/cl/3", designation := "a", title := "(a)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/1/cl/3/scl/b", level := .subClause, parentId := some "art/1/cl/3", designation := "b", title := "(b)", status := .inForce, partId := some "part/I", provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 2", actionType := .substituted, effectiveDate := "1-11-1956", rawFootnote := "Subs. by s. 2, ibid., for sub-clause (b) (w.e.f. 1-11-1956)." } },
  { id := "art/1/cl/3/scl/c", level := .subClause, parentId := some "art/1/cl/3", designation := "c", title := "(c)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/2", level := .article, parentId := some "part/I", designation := "2", title := "Admission or establishment of new States.", status := .inForce, partId := some "part/I", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/2A", level := .article, parentId := some "part/I", designation := "2A", title := "Sikkim to be associated with the Union.", status := .omitted, partId := some "part/I", provenance := { originKind := .amendmentAct, amendmentNumber := some 36, year := 1975, amendingSection := "s. 5", actionType := .omitted, effectiveDate := "26-4-1975", rawFootnote := "Omitted by the Constitution (Thirty-sixth Amendment) Act, 1975, s. 5 (w.e.f. 26-4-1975)." } },
  { id := "art/3", level := .article, parentId := some "part/I", designation := "3", title := "Formation of new States and alteration of areas, boundaries or names of existing States.", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/3/scl/a", level := .subClause, parentId := some "art/3", designation := "a", title := "(a)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/3/scl/b", level := .subClause, parentId := some "art/3", designation := "b", title := "(b)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/3/scl/c", level := .subClause, parentId := some "art/3", designation := "c", title := "(c)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/3/scl/d", level := .subClause, parentId := some "art/3", designation := "d", title := "(d)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/3/scl/e", level := .subClause, parentId := some "art/3", designation := "e", title := "(e)", status := .inForce, partId := some "part/I", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/3/proviso/1", level := .proviso, parentId := some "art/3", designation := "Proviso 1", title := "Proviso 1: Provided that no Bill for the purpose shall be introduced in", status := .inForce, partId := some "part/I", provenance := { originKind := .amendmentAct, amendmentNumber := some 5, year := 1955, amendingSection := "s. 2", actionType := .substituted, effectiveDate := "24-12-1955", rawFootnote := "Subs. by the Constitution (Fifth Amendment) Act, 1955, s. 2, for the proviso (w.e.f. 24-12-1955)." } },
  { id := "art/3/expl/1", level := .explanation, parentId := some "art/3", designation := "Explanation I", title := "Explanation I", status := .inForce, partId := some "part/I", provenance := { originKind := .amendmentAct, amendmentNumber := some 18, year := 1966, amendingSection := "s. 2", actionType := .inserted, effectiveDate := "27-8-1966", rawFootnote := "Ins. by the Constitution (Eighteenth Amendment) Act, 1966, s. 2 (w.e.f. 27-8-1966)." } },
  { id := "art/3/expl/2", level := .explanation, parentId := some "art/3", designation := "Explanation II", title := "Explanation II", status := .inForce, partId := some "part/I", provenance := { originKind := .amendmentAct, amendmentNumber := some 18, year := 1966, amendingSection := "s. 2", actionType := .inserted, effectiveDate := "27-8-1966", rawFootnote := "Ins. by the Constitution (Eighteenth Amendment) Act, 1966, s. 2 (w.e.f. 27-8-1966)." } },
  { id := "art/4", level := .article, parentId := some "part/I", designation := "4", title := "Laws made under articles 2 and 3 to provide for the amendment of the First and the Fourth Schedules and supplemental, in", status := .inForce, partId := some "part/I", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/4/cl/1", level := .clause, parentId := some "art/4", designation := "1", title := "(1)", status := .inForce, partId := some "part/I", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/4/cl/2", level := .clause, parentId := some "art/4", designation := "2", title := "(2)", status := .inForce, partId := some "part/I", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } }
]

def validRefs : List CrossRef := [
  { refId := "art/1/cl/2::ref_1", sourceProvision := "art/1/cl/2", targetProvision := "sch/1", rawText := "First Schedule", refKind := .internal, citedLevel := some .schedule },
  { refId := "art/1/cl/3::ref_1", sourceProvision := "art/1/cl/3", targetProvision := "sch/1", rawText := "First Schedule", refKind := .internal, citedLevel := some .schedule },
  { refId := "art/3::ref_1", sourceProvision := "art/3", targetProvision := "rel/this_article", rawText := "this article", refKind := .selfOrRelative, citedLevel := none },
  { refId := "art/4::ref_1", sourceProvision := "art/4", targetProvision := "art/2", rawText := "articles 2 and 3", refKind := .internal, citedLevel := some .article },
  { refId := "art/4::ref_2", sourceProvision := "art/4", targetProvision := "art/3", rawText := "articles 2 and 3", refKind := .internal, citedLevel := some .article },
  { refId := "art/4/cl/1::ref_1", sourceProvision := "art/4/cl/1", targetProvision := "art/2", rawText := "article 2 or ", refKind := .internal, citedLevel := some .article },
  { refId := "art/4/cl/1::ref_2", sourceProvision := "art/4/cl/1", targetProvision := "art/3", rawText := "article 3", refKind := .internal, citedLevel := some .article },
  { refId := "art/4/cl/1::ref_3", sourceProvision := "art/4/cl/1", targetProvision := "sch/1", rawText := "First Schedule", refKind := .internal, citedLevel := some .schedule },
  { refId := "art/4/cl/1::ref_4", sourceProvision := "art/4/cl/1", targetProvision := "sch/4", rawText := "Fourth Schedule", refKind := .internal, citedLevel := some .schedule },
  { refId := "art/4/cl/2::ref_1", sourceProvision := "art/4/cl/2", targetProvision := "art/368", rawText := "article 368", refKind := .internal, citedLevel := some .article }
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
    (allRefs.filter (fun r => r.refKind == .internal)).length = 9 := by
  decide

end IndConst.Parts.Part01
