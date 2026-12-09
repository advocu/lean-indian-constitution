/-
  IndConst/Rules/RulesBatch36.lean
  TypedRule definitions batch 36/36 (2 rules).
  NOTE: `actor`, `modality`, and `overrideEdges` are heuristic labels from
  pipeline/extract_typed_rules.py, not checked against the text, and must not
  be relied on by any theorem without a hand check.
-/
import IndConst.Core.IndexData
import IndConst.Core.Rules

namespace IndConst.Rules.RulesBatch36
set_option maxRecDepth 2048

def rules : List TypedRule := [
  { ruleId := "R-1768", sourceProvision := "sch/6/para/15", actor := .governor, modality := .discretionaryPower, actionSummary := "15. Annulment or suspension of acts and resolutions of District and Regional Councils.—(1) If at any time the Governor is satisfied that an ", condition := some "If at any time the Governor is satisfied that an act or resolution of a District or a Regional Council is likely to endange", temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "15. Annulment or suspension of acts and resolutions of District and Regional Councils.—(1) If at any time the Governor is satisfied that an act or resolution of a District or a Regional Council is likely to endanger the safety of India [or is likely to be prejudicial to public order], he may annul or suspend such act" },
  { ruleId := "R-1769", sourceProvision := "sch/6/para/21", actor := .parliament, modality := .discretionaryPower, actionSummary := "21. Amendment of the Schedule.—(1) Parliament may from time to time by law amend by way of addition, variation or repeal any of the provisio", condition := none, temporalBound := none, numericParams := [], overrideEdges := [], definitionTerm := none, definitionScope := none, verbatimQuote := "21. Amendment of the Schedule.—(1) Parliament may from time to time by law amend by way of addition, variation or repeal any of the provisions of this Schedule and, when the Schedule is so amended, any reference to this Schedule in this Constitution shall be construed as a reference to such Schedule as so amended. (2)" }
]

def rulesValid (idx : IndexTree) (rs : List TypedRule) : Bool :=
  rs.all (fun r => idx.contains r.sourceProvision && r.verbatimQuote != "")

/-- each rule's sourceProvision exists in the index and its verbatimQuote is non-empty; nothing about quote fidelity, actor or modality -/
theorem rules_valid_hold : rulesValid constitutionIndex rules = true := by decide

end IndConst.Rules.RulesBatch36
