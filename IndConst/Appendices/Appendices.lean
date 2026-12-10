/-
  IndConst/Appendices/Appendices.lean
  Auto-generated from official Legislative Department 2026 Constitution AST.
-/
import IndConst.Core.IndexData
import IndConst.Core.Reference

namespace IndConst.Appendices

def nodes : List ProvisionNode := [
  { id := "app/I", level := .appendix, parentId := none, designation := "I", title := "The Constitution (One Hundredth Amendment) Act, 2015.", status := .inForce, partId := none, provenance := { originKind := .amendmentAct, amendmentNumber := some 100, year := 2015, amendingSection := "", actionType := .inserted, effectiveDate := "", rawFootnote := "31st day of July, 2015, vide Notifn. No. S.O. 2094(E), dated 31st July, 2015." } },
  { id := "app/II", level := .appendix, parentId := none, designation := "II", title := "The Constitution (Application to Jammu and Kashmir) Order, 2019.", status := .inForce, partId := none, provenance := { originKind := .presidentialOrder, amendmentNumber := none, year := 2019, amendingSection := "C.O. 272", actionType := .presidentialOrder, effectiveDate := "", rawFootnote := "Published with the Ministry of Law and Justice, (Legislative Department) notification No. G.S.R. 551 (E), dated the 5th August, 2019, Gazette of India, Extraordinary, Part II, Sect" } },
  { id := "app/III", level := .appendix, parentId := none, designation := "III", title := "Declaration under article 370(3) of the Constitution.", status := .inForce, partId := none, provenance := { originKind := .presidentialOrder, amendmentNumber := none, year := 2019, amendingSection := "C.O. 273", actionType := .presidentialOrder, effectiveDate := "", rawFootnote := "Published with the Ministry of Law and Justice, (Legislative Department) notification No. G.S.R. 562(E), dated the 6th August, 2019, Gazette of India, Extraordinary, Part II, Secti" } }
]

def validRefs : List CrossRef := [
  { refId := "app/I::ref_1", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_agreement_1974", rawText := "Article 2 of the agreement", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_2", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_protocol_2011", rawText := "Article 3 (I) (b) (ii) (iii) (iv) (v) of the protocol", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_3", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_protocol_2011", rawText := "Article 3 (I) (c) (i) of the protocol", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_4", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_agreement_1974", rawText := "Articles 1(12) and 2 of the agreement", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_5", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_protocol_2011", rawText := "Articles 2 (II), 3 (I) (a) (iii) (iv) (v) (vi) of the protocol", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_6", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_protocol_2011", rawText := "Article 3 (I) (d) (i) (ii) of the protocol", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_7", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_protocol_2011", rawText := "Article 3 (I) (b) (i) of the protocol", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_8", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_protocol_2011", rawText := "Articles 2 (II), 3 (I) (a) (i) (ii) (vi) of the protocol", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_9", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_agreement_1974", rawText := "Article 1 (12): ENCLAVES", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_10", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_agreement_1974", rawText := "Article 1 Clause 12 of the 1974 Agreement", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_11", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_agreement_1974", rawText := "Article 2 of the 1974 Agreement", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_12", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_agreement_1974", rawText := "ARTICLE 1 (12) OF THE AGREEMENT", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_13", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_agreement_1974", rawText := "Article 2: The", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_14", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_protocol_2011", rawText := "Article 2: (II)", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_15", sourceProvision := "app/I", targetProvision := "ext/india_bangladesh_protocol_2011", rawText := "Article 3: (I)", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_16", sourceProvision := "app/I", targetProvision := "ext/constitution_one_hundredth_amendment_act_2015", rawText := "Part I of the Second Schedule to the Constitution (One Hundredth Amendment) Act, 2015", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_17", sourceProvision := "app/I", targetProvision := "ext/constitution_one_hundredth_amendment_act_2015", rawText := "Part III of the First Schedule but excluding the territories referred to in Part III of the Second Schedule to the Constitution (One Hundred", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_18", sourceProvision := "app/I", targetProvision := "ext/constitution_one_hundredth_amendment_act_2015", rawText := "Part I of the First Schedule but excluding the territories referred to in Part II of the Second Schedule to the Constitution (One Hundredth ", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_19", sourceProvision := "app/I", targetProvision := "ext/constitution_one_hundredth_amendment_act_2015", rawText := "Part II of the First Schedule to the Constitution (One Hundredth Amendment) Act, 2015", refKind := .externalStatute, citedLevel := none },
  { refId := "app/I::ref_20", sourceProvision := "app/I", targetProvision := "rel/act_schedule_1", rawText := "First Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "app/I::ref_21", sourceProvision := "app/I", targetProvision := "rel/act_schedule_2", rawText := "Second Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "app/I::ref_22", sourceProvision := "app/I", targetProvision := "rel/act_schedule_3", rawText := "Third Schedule", refKind := .selfOrRelative, citedLevel := none },
  { refId := "app/I::ref_23", sourceProvision := "app/I", targetProvision := "sch/1", rawText := "First Schedule", refKind := .internal, citedLevel := some .schedule },
  { refId := "app/II::ref_1", sourceProvision := "app/II", targetProvision := "ext/constitution_application_to_jammu_and_kashmir_or", rawText := "Constitution (Application to Jammu and Kashmir) Order, 1954", refKind := .externalStatute, citedLevel := none },
  { refId := "app/II::ref_2", sourceProvision := "app/II", targetProvision := "art/370/cl/1", rawText := "clause (1) of article 370", refKind := .historical, citedLevel := some .clause },
  { refId := "app/II::ref_3", sourceProvision := "app/II", targetProvision := "art/370/cl/3", rawText := "clause (3) of article 370", refKind := .historical, citedLevel := some .clause },
  { refId := "app/II::ref_4", sourceProvision := "app/II", targetProvision := "art/370", rawText := "article 370", refKind := .historical, citedLevel := some .article },
  { refId := "app/II::ref_5", sourceProvision := "app/II", targetProvision := "art/367", rawText := "article 367, ", refKind := .internal, citedLevel := some .article },
  { refId := "app/III::ref_1", sourceProvision := "app/III", targetProvision := "rel/the_said_article", rawText := "the said article", refKind := .selfOrRelative, citedLevel := none },
  { refId := "app/III::ref_2", sourceProvision := "app/III", targetProvision := "art/370/cl/3", rawText := "clause (3) of article 370", refKind := .historical, citedLevel := some .clause },
  { refId := "app/III::ref_3", sourceProvision := "app/III", targetProvision := "art/370/cl/1", rawText := "clause (1) of article 370", refKind := .historical, citedLevel := some .clause },
  { refId := "app/III::ref_4", sourceProvision := "app/III", targetProvision := "art/370", rawText := "ARTICLE 370(3)", refKind := .historical, citedLevel := some .article },
  { refId := "app/III::ref_5", sourceProvision := "app/III", targetProvision := "art/152", rawText := "article 152 or ", refKind := .internal, citedLevel := some .article },
  { refId := "app/III::ref_6", sourceProvision := "app/III", targetProvision := "art/308", rawText := "article 308 or ", refKind := .internal, citedLevel := some .article },
  { refId := "app/III::ref_7", sourceProvision := "app/III", targetProvision := "art/363", rawText := "article 363 or ", refKind := .internal, citedLevel := some .article }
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
    (allRefs.filter (fun r => r.refKind == .internal)).length = 5 := by
  decide

end IndConst.Appendices
