/-
  IndConst/Rules/RulesBatch36.lean
  TypedRule definitions batch 36/36 (9 rules).
  NOTE: `actor`, `modality`, and `overrideEdges` are heuristic labels from
  pipeline/extract_typed_rules.py, not checked against the text, and must not
  be relied on by any theorem without a hand check.
-/
import IndConst.Core.IndexData
import IndConst.Core.Rules

namespace IndConst.Rules.RulesBatch36
set_option maxRecDepth 2048

def rules : List TypedRule := [
  { ruleId := "R-1770", sourceProvision := "sch/6/para/12", actor := .governor, modality := .prohibition, actionSummary := "12. [Application of Acts of Parliament and of the Legislature of the State of Assam to autonomous districts and autonomous regions in the St", condition := none, temporalBound := none, numericParams := [], overrideEdges := [{ kind := .nonObstante, target := "this Constitution" }, { kind := .subjectTo, target := "such exceptions or modifications as it thinks fit" }, { kind := .subjectTo, target := "such exceptions or modifications as he may specify in the notification" }], definitionTerm := none, definitionScope := none, verbatimQuote := "12. [Application of Acts of Parliament and of the Legislature of the State of Assam to autonomous districts and autonomous regions in the State of Assam].— (1) Notwithstanding anything in this Constitution,— (a) no Act of the [Legislature of the State of Assam] in respect of any of the matters specified in paragraph 3" },
  { ruleId := "R-1772", sourceProvision := "art/366/cl/26A", actor := .otherActor, modality := .definition, actionSummary := "(26A) “Services” means anything other than goods;", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := some "Services", definitionScope := some .clause, verbatimQuote := "(26A) “Services” means anything other than goods;" },
  { ruleId := "R-1773", sourceProvision := "art/366/cl/26B", actor := .otherActor, modality := .definition, actionSummary := "(26B) “State” with reference to articles 246A, 268, 269, 269A and article 279A includes a Union territory with Legislature;", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "(26B) “State” with reference to articles 246A, 268, 269, 269A and article 279A includes a Union territory with Legislature;" },
  { ruleId := "R-1774", sourceProvision := "art/366/cl/26C", actor := .state, modality := .discretionaryPower, actionSummary := "(26C) \"socially and educationally backward classes\" means such backward classes as are so deemed under article 342A for the purposes of the ", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "(26C) \"socially and educationally backward classes\" means such backward classes as are so deemed under article 342A for the purposes of the Central Government or the State or Union territory, as the case may be;" },
  { ruleId := "R-1775", sourceProvision := "art/366/cl/27", actor := .otherActor, modality := .definition, actionSummary := "(27) “sub-clause” means a sub-clause of the clause in which the expression occurs;", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := some "sub-clause", definitionScope := some .clause, verbatimQuote := "(27) “sub-clause” means a sub-clause of the clause in which the expression occurs;" },
  { ruleId := "R-1776", sourceProvision := "art/366/cl/28", actor := .otherActor, modality := .mandatoryDuty, actionSummary := "(28) “taxation” includes the imposition of any tax or impost, whether general or local or special, and “tax” shall be construed accordingly;", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := some "taxation", definitionScope := some .clause, verbatimQuote := "(28) “taxation” includes the imposition of any tax or impost, whether general or local or special, and “tax” shall be construed accordingly;" },
  { ruleId := "R-1777", sourceProvision := "art/366/cl/29", actor := .otherActor, modality := .definition, actionSummary := "(29) “tax on income” includes a tax in the nature of an excess profits tax;", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := some "tax on income", definitionScope := some .clause, verbatimQuote := "(29) “tax on income” includes a tax in the nature of an excess profits tax;" },
  { ruleId := "R-1778", sourceProvision := "art/366/cl/29A", actor := .person, modality := .procedure, actionSummary := "(29A) “tax on the sale or purchase of goods” includes— (a) a tax on the transfer, otherwise than in pursuance of a contract, of property in ", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := some "tax on the sale or purchase of goods", definitionScope := some .clause, verbatimQuote := "(29A) “tax on the sale or purchase of goods” includes— (a) a tax on the transfer, otherwise than in pursuance of a contract, of property in any goods for cash, deferred payment or other valuable consideration; (b) a tax on the transfer of property in goods (whether as goods or in some other form) involved in the" },
  { ruleId := "R-1779", sourceProvision := "art/366/cl/30", actor := .otherActor, modality := .definition, actionSummary := "(30) “Union territory” means any Union territory specified in the First Schedule and includes any other territory comprised within the terri", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := some "Union territory", definitionScope := some .clause, verbatimQuote := "(30) “Union territory” means any Union territory specified in the First Schedule and includes any other territory comprised within the territory of India but not specified in that Schedule." }
]

def rulesValid (idx : IndexTree) (rs : List TypedRule) : Bool :=
  rs.all (fun r => idx.contains r.sourceProvision && r.verbatimQuote != "")

/-- each rule's sourceProvision exists in the index and its verbatimQuote is non-empty; nothing about quote fidelity, actor or modality -/
theorem rules_valid_hold : rulesValid constitutionIndex rules = true := by decide +kernel

end IndConst.Rules.RulesBatch36
