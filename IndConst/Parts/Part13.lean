/-
  IndConst/Parts/Part13.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Parts.Part13

def nodes : List ProvisionNode := [
  { id := "part/XIII", level := .part, parentId := none, designation := "XIII", title := "Trade, Commerce and Intercourse within the Territory of India", status := .inForce, partId := some "part/XIII", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/301", level := .article, parentId := some "part/XIII", designation := "301", title := "Freedom of trade, commerce and intercourse.", status := .inForce, partId := some "part/XIII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/302", level := .article, parentId := some "part/XIII", designation := "302", title := "Power of Parliament to impose restrictions on trade, commerce and intercourse.", status := .inForce, partId := some "part/XIII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/303", level := .article, parentId := some "part/XIII", designation := "303", title := "Restrictions on the legislative powers of the Union and of the States with regard to trade and commerce.", status := .inForce, partId := some "part/XIII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/303/cl/1", level := .clause, parentId := some "art/303", designation := "1", title := "(1)", status := .inForce, partId := some "part/XIII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/303/cl/2", level := .clause, parentId := some "art/303", designation := "2", title := "(2)", status := .inForce, partId := some "part/XIII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/304", level := .article, parentId := some "part/XIII", designation := "304", title := "Restrictions on trade, commerce and intercourse among States.", status := .inForce, partId := some "part/XIII", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/304/scl/a", level := .subClause, parentId := some "art/304", designation := "a", title := "(a)", status := .inForce, partId := some "part/XIII", provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 29 and Sch.", actionType := .inserted, effectiveDate := "1-11-1956", rawFootnote := "Ins. by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956)." } },
  { id := "art/304/scl/b", level := .subClause, parentId := some "art/304", designation := "b", title := "(b)", status := .inForce, partId := some "part/XIII", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/304/proviso/1", level := .proviso, parentId := some "art/304", designation := "Proviso 1", title := "Proviso 1: Provided that no Bill or amendment for the purposes of claus", status := .inForce, partId := some "part/XIII", provenance := { originKind := .noOwnFootnote, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } },
  { id := "art/305", level := .article, parentId := some "part/XIII", designation := "305", title := "Saving of existing laws and laws providing for State monopolies.", status := .inForce, partId := some "part/XIII", provenance := { originKind := .amendmentAct, amendmentNumber := some 4, year := 1955, amendingSection := "s. 4", actionType := .substituted, effectiveDate := "27-4-1955", rawFootnote := "Subs. by the Constitution (Fourth Amendment) Act, 1955, s. 4, for art. 305 (w.e.f. 27-4-1955)." } },
  { id := "art/306", level := .article, parentId := some "part/XIII", designation := "306", title := "Power of certain States in Part B of the First Schedule to impose restrictions on trade and commerce.", status := .omitted, partId := some "part/XIII", provenance := { originKind := .amendmentAct, amendmentNumber := some 7, year := 1956, amendingSection := "s. 29 and Sch.", actionType := .omitted, effectiveDate := "1-11-1956", rawFootnote := "Omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch.(w.e.f. 1-11-1956)" } },
  { id := "art/307", level := .article, parentId := some "part/XIII", designation := "307", title := "Appointment of authority for carrying out the purposes of articles 301 to 304.", status := .inForce, partId := some "part/XIII", provenance := { originKind := .original1950, amendmentNumber := none, year := 1950, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" } }
]

def validRefs : List CrossRef := [
  { refId := "art/301::ref_1", sourceProvision := "art/301", targetProvision := "rel/this_part", rawText := "this Part", refKind := .selfOrRelative, citedLevel := none },
  { refId := "art/303/cl/1::ref_1", sourceProvision := "art/303/cl/1", targetProvision := "art/302", rawText := "article 302, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/303/cl/1::ref_2", sourceProvision := "art/303/cl/1", targetProvision := "sch/7", rawText := "Seventh Schedule", refKind := .internal, citedLevel := some .schedule },
  { refId := "art/303/cl/2::ref_1", sourceProvision := "art/303/cl/2", targetProvision := "art/303/cl/1", rawText := "clause (1)", refKind := .internal, citedLevel := some .clause },
  { refId := "art/304::ref_1", sourceProvision := "art/304", targetProvision := "art/301", rawText := "article 301 or ", refKind := .internal, citedLevel := some .article },
  { refId := "art/304::ref_2", sourceProvision := "art/304", targetProvision := "art/303", rawText := "article 303, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/305::ref_1", sourceProvision := "art/305", targetProvision := "hist/commencement_of_the_constitution_fourth_amendmen", rawText := "commencement of the Constitution (Fourth Amendment) Act, 1955", refKind := .historical, citedLevel := none },
  { refId := "art/305::ref_3", sourceProvision := "art/305", targetProvision := "art/19/cl/6", rawText := "clause (6) of article 19", refKind := .internal, citedLevel := some .clause },
  { refId := "art/305::ref_4", sourceProvision := "art/305", targetProvision := "art/301", rawText := "articles 301 and 303", refKind := .internal, citedLevel := some .article },
  { refId := "art/305::ref_5", sourceProvision := "art/305", targetProvision := "art/303", rawText := "articles 301 and 303", refKind := .internal, citedLevel := some .article },
  { refId := "art/305::ref_6", sourceProvision := "art/305", targetProvision := "art/19", rawText := "article 19", refKind := .internal, citedLevel := some .article },
  { refId := "art/307::ref_1", sourceProvision := "art/307", targetProvision := "art/301", rawText := "articles 301", refKind := .internal, citedLevel := some .article },
  { refId := "art/307::ref_2", sourceProvision := "art/307", targetProvision := "art/302", rawText := "articles 301, 302, 303 and 304, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/307::ref_3", sourceProvision := "art/307", targetProvision := "art/303", rawText := "articles 301, 302, 303 and 304, ", refKind := .internal, citedLevel := some .article },
  { refId := "art/307::ref_4", sourceProvision := "art/307", targetProvision := "art/304", rawText := "articles 301, 302, 303 and 304, ", refKind := .internal, citedLevel := some .article }
]

def nonInternalOrFlaggedRefs : List CrossRef := [
  { refId := "art/305::ref_2", sourceProvision := "art/305", targetProvision := "art/19/cl/6/item/ii", rawText := "sub-clause (ii) of clause (6) of article 19", refKind := .internal, citedLevel := some .subClause }
]

/-- the index agrees with the refs the pipeline classified valid -/
theorem validRefs_hold : allValidRefs constitutionIndex validRefs = true := by decide

def allRefs : List CrossRef := validRefs ++ nonInternalOrFlaggedRefs

def failingRefIds : List String := ["art/305::ref_2"]

/-- Exact list of refIds in `allRefs` that fail `isValidActiveRef constitutionIndex`. -/
theorem refs_exceptions_exact :
    (allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) = failingRefIds := by
  decide

/-- Exact count of internal refs in `allRefs`. -/
theorem internalRefs_count :
    (allRefs.filter (fun r => r.refKind == .internal)).length = 14 := by
  decide

end IndConst.Parts.Part13
