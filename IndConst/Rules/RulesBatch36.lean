/-
  IndConst/Rules/RulesBatch36.lean
  TypedRule definitions batch 36/36 (8 rules).
  NOTE: `actor`, `modality`, and `overrideEdges` are heuristic labels from
  pipeline/extract_typed_rules.py, not checked against the text, and must not
  be relied on by any theorem without a hand check.
-/
import IndConst.Core.IndexData
import IndConst.Core.Rules

namespace IndConst.Rules.RulesBatch36
set_option maxRecDepth 2048

def rules : List TypedRule := [
  { ruleId := "R-1758", sourceProvision := "sch/12/entry/14", actor := .otherActor, modality := .definition, actionSummary := "14. Burials and burial grounds; cremations, cremation grounds; and electric crematoriums.", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "14. Burials and burial grounds; cremations, cremation grounds; and electric crematoriums." },
  { ruleId := "R-1759", sourceProvision := "sch/12/entry/15", actor := .otherActor, modality := .definition, actionSummary := "15. Cattle pounds; prevention of cruelty to animals.", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "15. Cattle pounds; prevention of cruelty to animals." },
  { ruleId := "R-1760", sourceProvision := "sch/12/entry/16", actor := .otherActor, modality := .definition, actionSummary := "16. Vital statistics including registration of births and deaths.", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "16. Vital statistics including registration of births and deaths." },
  { ruleId := "R-1761", sourceProvision := "sch/12/entry/17", actor := .otherActor, modality := .definition, actionSummary := "17. Public amenities including street lighting, parking lots, bus stops and public conveniences.", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "17. Public amenities including street lighting, parking lots, bus stops and public conveniences." },
  { ruleId := "R-1762", sourceProvision := "sch/12/entry/18", actor := .otherActor, modality := .definition, actionSummary := "18. Regulation of slaughter houses and tanneries.]", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "18. Regulation of slaughter houses and tanneries.]" },
  { ruleId := "R-1763", sourceProvision := "app/I", actor := .parliament, modality := .discretionaryPower, actionSummary := "APPENDIX I THE CONSTITUTION (ONE HUNDREDTH AMENDMENT) ACT, 2015 [28th May, 2015.] An Act further to amend the Constitution of India to give ", condition := none, temporalBound := some "within six months", numericParams := [{ paramKind := "duration", value := 6, unit := "month" }], overrideEdges := [{ kind := .nonObstante, target := "clause (a) of section 3 of the Constitution (Ninth Amendment) Act" }, { kind := .nonObstante, target := "clause (c) of section 3 of the Constitution (Ninth Amendment) Act" }, { kind := .nonObstante, target := "clause (d) of section 3 of the Constitution (Ninth Amendment) Act" }], definitionTerm := some "acquired territory", definitionScope := some .clause, verbatimQuote := "APPENDIX I THE CONSTITUTION (ONE HUNDREDTH AMENDMENT) ACT, 2015 [28th May, 2015.] An Act further to amend the Constitution of India to give effect to the acquiring of territories by India and transfer of certain territories to Bangladesh in pursuance of the agreement and its protocol entered into between the Government" },
  { ruleId := "R-1764", sourceProvision := "app/II", actor := .councilOfMinistersUnion, modality := .discretionaryPower, actionSummary := "APPENDIX II THE CONSTITUTION (APPLICATION TO JAMMU AND KASHMIR) ORDER, 2019 C.O. 272 In exercise of the powers conferred by clause (1) of ar", condition := none, temporalBound := none, numericParams := [], overrideEdges := [{ kind := .subjectTo, target := "which they shall so apply shall be as follows" }], definitionTerm := none, definitionScope := none, verbatimQuote := "APPENDIX II THE CONSTITUTION (APPLICATION TO JAMMU AND KASHMIR) ORDER, 2019 C.O. 272 In exercise of the powers conferred by clause (1) of article 370 of the Constitution, the President, with the concurrence of the Government of State of Jammu and Kashmir, is pleased to make the following Order:— 1. (1) This Order may b" },
  { ruleId := "R-1765", sourceProvision := "app/III", actor := .president, modality := .mandatoryDuty, actionSummary := "APPENDIX III DECLARATION UNDER ARTICLE 370(3) OF THE CONSTITUTION C.O. 273 In exercise of the powers conferred by clause (3) of article 370 ", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "APPENDIX III DECLARATION UNDER ARTICLE 370(3) OF THE CONSTITUTION C.O. 273 In exercise of the powers conferred by clause (3) of article 370 read with clause (1) of article 370 of the Constitution of India, the President, on the recommendation of Parliament, is pleased to declare that, as from the 6th August, 2019, all " }
]

def rulesValid (idx : IndexTree) (rs : List TypedRule) : Bool :=
  rs.all (fun r => idx.contains r.sourceProvision && r.verbatimQuote != "")

/-- each rule's sourceProvision exists in the index and its verbatimQuote is non-empty; nothing about quote fidelity, actor or modality -/
theorem rules_valid_hold : rulesValid constitutionIndex rules = true := by decide

end IndConst.Rules.RulesBatch36
