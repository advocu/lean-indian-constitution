/-
  IndConst/Rules/RulesBatch36.lean
  TypedRule definitions batch 36/36 (3 rules).
  NOTE: `actor`, `modality`, and `overrideEdges` are heuristic labels from
  pipeline/extract_typed_rules.py, not checked against the text, and must not
  be relied on by any theorem without a hand check.
-/
import IndConst.Core.IndexData
import IndConst.Core.Rules

namespace IndConst.Rules.RulesBatch36
set_option maxRecDepth 2048

def rules : List TypedRule := [
  { ruleId := "R-1764", sourceProvision := "app/II", actor := .councilOfMinistersUnion, modality := .discretionaryPower, actionSummary := "APPENDIX II THE CONSTITUTION (APPLICATION TO JAMMU AND KASHMIR) ORDER, 2019 C.O. 272 In exercise of the powers conferred by clause (1) of ar", condition := none, temporalBound := none, numericParams := [], overrideEdges := [{ kind := .subjectTo, target := "which they shall so apply shall be as follows" }], definitionTerm := none, definitionScope := none, verbatimQuote := "APPENDIX II THE CONSTITUTION (APPLICATION TO JAMMU AND KASHMIR) ORDER, 2019 C.O. 272 In exercise of the powers conferred by clause (1) of article 370 of the Constitution, the President, with the concurrence of the Government of State of Jammu and Kashmir, is pleased to make the following Order:— 1. (1) This Order may b" },
  { ruleId := "R-1765", sourceProvision := "app/III", actor := .president, modality := .mandatoryDuty, actionSummary := "APPENDIX III DECLARATION UNDER ARTICLE 370(3) OF THE CONSTITUTION C.O. 273 In exercise of the powers conferred by clause (3) of article 370 ", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "APPENDIX III DECLARATION UNDER ARTICLE 370(3) OF THE CONSTITUTION C.O. 273 In exercise of the powers conferred by clause (3) of article 370 read with clause (1) of article 370 of the Constitution of India, the President, on the recommendation of Parliament, is pleased to declare that, as from the 6th August, 2019, all " },
  { ruleId := "R-1766", sourceProvision := "art/370", actor := .state, modality := .transitional, actionSummary := "370. All provisions of this Constitution, as amended from time to time, without any modifications or exceptions, shall apply to the State of", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "370. All provisions of this Constitution, as amended from time to time, without any modifications or exceptions, shall apply to the State of Jammu and Kashmir notwithstanding anything contrary contained in article 152 or article 308 or any other article of this Constitution or any other provision of the Constitution of" }
]

def rulesValid (idx : IndexTree) (rs : List TypedRule) : Bool :=
  rs.all (fun r => idx.contains r.sourceProvision && r.verbatimQuote != "")

/-- each rule's sourceProvision exists in the index and its verbatimQuote is non-empty; nothing about quote fidelity, actor or modality -/
theorem rules_valid_hold : rulesValid constitutionIndex rules = true := by decide

end IndConst.Rules.RulesBatch36
