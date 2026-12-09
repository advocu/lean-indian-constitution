/-
  IndConst/Proofs/RulesCoverage.lean
  Master kernel-checked theorem verifying all 1758 TypedRules
  resolve to canonical nodes in constitutionIndex and carry non-empty verbatim quotes.
-/
import IndConst.Rules.RulesBatch01
import IndConst.Rules.RulesBatch02
import IndConst.Rules.RulesBatch03
import IndConst.Rules.RulesBatch04
import IndConst.Rules.RulesBatch05
import IndConst.Rules.RulesBatch06
import IndConst.Rules.RulesBatch07
import IndConst.Rules.RulesBatch08
import IndConst.Rules.RulesBatch09
import IndConst.Rules.RulesBatch10
import IndConst.Rules.RulesBatch11
import IndConst.Rules.RulesBatch12
import IndConst.Rules.RulesBatch13
import IndConst.Rules.RulesBatch14
import IndConst.Rules.RulesBatch15
import IndConst.Rules.RulesBatch16
import IndConst.Rules.RulesBatch17
import IndConst.Rules.RulesBatch18
import IndConst.Rules.RulesBatch19
import IndConst.Rules.RulesBatch20
import IndConst.Rules.RulesBatch21
import IndConst.Rules.RulesBatch22
import IndConst.Rules.RulesBatch23
import IndConst.Rules.RulesBatch24
import IndConst.Rules.RulesBatch25
import IndConst.Rules.RulesBatch26
import IndConst.Rules.RulesBatch27
import IndConst.Rules.RulesBatch28
import IndConst.Rules.RulesBatch29
import IndConst.Rules.RulesBatch30
import IndConst.Rules.RulesBatch31
import IndConst.Rules.RulesBatch32
import IndConst.Rules.RulesBatch33
import IndConst.Rules.RulesBatch34
import IndConst.Rules.RulesBatch35
import IndConst.Rules.RulesBatch36

namespace IndConst.Proofs

def totalTypedRuleCount : Nat :=
  IndConst.Rules.RulesBatch01.rules.length + IndConst.Rules.RulesBatch02.rules.length + IndConst.Rules.RulesBatch03.rules.length + IndConst.Rules.RulesBatch04.rules.length + IndConst.Rules.RulesBatch05.rules.length + IndConst.Rules.RulesBatch06.rules.length + IndConst.Rules.RulesBatch07.rules.length + IndConst.Rules.RulesBatch08.rules.length + IndConst.Rules.RulesBatch09.rules.length + IndConst.Rules.RulesBatch10.rules.length + IndConst.Rules.RulesBatch11.rules.length + IndConst.Rules.RulesBatch12.rules.length + IndConst.Rules.RulesBatch13.rules.length + IndConst.Rules.RulesBatch14.rules.length + IndConst.Rules.RulesBatch15.rules.length + IndConst.Rules.RulesBatch16.rules.length + IndConst.Rules.RulesBatch17.rules.length + IndConst.Rules.RulesBatch18.rules.length + IndConst.Rules.RulesBatch19.rules.length + IndConst.Rules.RulesBatch20.rules.length + IndConst.Rules.RulesBatch21.rules.length + IndConst.Rules.RulesBatch22.rules.length + IndConst.Rules.RulesBatch23.rules.length + IndConst.Rules.RulesBatch24.rules.length + IndConst.Rules.RulesBatch25.rules.length + IndConst.Rules.RulesBatch26.rules.length + IndConst.Rules.RulesBatch27.rules.length + IndConst.Rules.RulesBatch28.rules.length + IndConst.Rules.RulesBatch29.rules.length + IndConst.Rules.RulesBatch30.rules.length + IndConst.Rules.RulesBatch31.rules.length + IndConst.Rules.RulesBatch32.rules.length + IndConst.Rules.RulesBatch33.rules.length + IndConst.Rules.RulesBatch34.rules.length + IndConst.Rules.RulesBatch35.rules.length + IndConst.Rules.RulesBatch36.rules.length

theorem totalTypedRuleCount_eq : totalTypedRuleCount = 1758 := by rfl

def allRulesValidHold : Bool :=
  IndConst.Rules.RulesBatch01.rulesValid constitutionIndex IndConst.Rules.RulesBatch01.rules &&
  IndConst.Rules.RulesBatch02.rulesValid constitutionIndex IndConst.Rules.RulesBatch02.rules &&
  IndConst.Rules.RulesBatch03.rulesValid constitutionIndex IndConst.Rules.RulesBatch03.rules &&
  IndConst.Rules.RulesBatch04.rulesValid constitutionIndex IndConst.Rules.RulesBatch04.rules &&
  IndConst.Rules.RulesBatch05.rulesValid constitutionIndex IndConst.Rules.RulesBatch05.rules &&
  IndConst.Rules.RulesBatch06.rulesValid constitutionIndex IndConst.Rules.RulesBatch06.rules &&
  IndConst.Rules.RulesBatch07.rulesValid constitutionIndex IndConst.Rules.RulesBatch07.rules &&
  IndConst.Rules.RulesBatch08.rulesValid constitutionIndex IndConst.Rules.RulesBatch08.rules &&
  IndConst.Rules.RulesBatch09.rulesValid constitutionIndex IndConst.Rules.RulesBatch09.rules &&
  IndConst.Rules.RulesBatch10.rulesValid constitutionIndex IndConst.Rules.RulesBatch10.rules &&
  IndConst.Rules.RulesBatch11.rulesValid constitutionIndex IndConst.Rules.RulesBatch11.rules &&
  IndConst.Rules.RulesBatch12.rulesValid constitutionIndex IndConst.Rules.RulesBatch12.rules &&
  IndConst.Rules.RulesBatch13.rulesValid constitutionIndex IndConst.Rules.RulesBatch13.rules &&
  IndConst.Rules.RulesBatch14.rulesValid constitutionIndex IndConst.Rules.RulesBatch14.rules &&
  IndConst.Rules.RulesBatch15.rulesValid constitutionIndex IndConst.Rules.RulesBatch15.rules &&
  IndConst.Rules.RulesBatch16.rulesValid constitutionIndex IndConst.Rules.RulesBatch16.rules &&
  IndConst.Rules.RulesBatch17.rulesValid constitutionIndex IndConst.Rules.RulesBatch17.rules &&
  IndConst.Rules.RulesBatch18.rulesValid constitutionIndex IndConst.Rules.RulesBatch18.rules &&
  IndConst.Rules.RulesBatch19.rulesValid constitutionIndex IndConst.Rules.RulesBatch19.rules &&
  IndConst.Rules.RulesBatch20.rulesValid constitutionIndex IndConst.Rules.RulesBatch20.rules &&
  IndConst.Rules.RulesBatch21.rulesValid constitutionIndex IndConst.Rules.RulesBatch21.rules &&
  IndConst.Rules.RulesBatch22.rulesValid constitutionIndex IndConst.Rules.RulesBatch22.rules &&
  IndConst.Rules.RulesBatch23.rulesValid constitutionIndex IndConst.Rules.RulesBatch23.rules &&
  IndConst.Rules.RulesBatch24.rulesValid constitutionIndex IndConst.Rules.RulesBatch24.rules &&
  IndConst.Rules.RulesBatch25.rulesValid constitutionIndex IndConst.Rules.RulesBatch25.rules &&
  IndConst.Rules.RulesBatch26.rulesValid constitutionIndex IndConst.Rules.RulesBatch26.rules &&
  IndConst.Rules.RulesBatch27.rulesValid constitutionIndex IndConst.Rules.RulesBatch27.rules &&
  IndConst.Rules.RulesBatch28.rulesValid constitutionIndex IndConst.Rules.RulesBatch28.rules &&
  IndConst.Rules.RulesBatch29.rulesValid constitutionIndex IndConst.Rules.RulesBatch29.rules &&
  IndConst.Rules.RulesBatch30.rulesValid constitutionIndex IndConst.Rules.RulesBatch30.rules &&
  IndConst.Rules.RulesBatch31.rulesValid constitutionIndex IndConst.Rules.RulesBatch31.rules &&
  IndConst.Rules.RulesBatch32.rulesValid constitutionIndex IndConst.Rules.RulesBatch32.rules &&
  IndConst.Rules.RulesBatch33.rulesValid constitutionIndex IndConst.Rules.RulesBatch33.rules &&
  IndConst.Rules.RulesBatch34.rulesValid constitutionIndex IndConst.Rules.RulesBatch34.rules &&
  IndConst.Rules.RulesBatch35.rulesValid constitutionIndex IndConst.Rules.RulesBatch35.rules &&
  IndConst.Rules.RulesBatch36.rulesValid constitutionIndex IndConst.Rules.RulesBatch36.rules

/-- each rule's sourceProvision exists in the index and its verbatimQuote is non-empty; nothing about quote fidelity, actor or modality -/
theorem allRulesValid_hold : allRulesValidHold = true := by
  simp only [allRulesValidHold, Bool.and_eq_true]
  exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨IndConst.Rules.RulesBatch01.rules_valid_hold, IndConst.Rules.RulesBatch02.rules_valid_hold⟩, IndConst.Rules.RulesBatch03.rules_valid_hold⟩, IndConst.Rules.RulesBatch04.rules_valid_hold⟩, IndConst.Rules.RulesBatch05.rules_valid_hold⟩, IndConst.Rules.RulesBatch06.rules_valid_hold⟩, IndConst.Rules.RulesBatch07.rules_valid_hold⟩, IndConst.Rules.RulesBatch08.rules_valid_hold⟩, IndConst.Rules.RulesBatch09.rules_valid_hold⟩, IndConst.Rules.RulesBatch10.rules_valid_hold⟩, IndConst.Rules.RulesBatch11.rules_valid_hold⟩, IndConst.Rules.RulesBatch12.rules_valid_hold⟩, IndConst.Rules.RulesBatch13.rules_valid_hold⟩, IndConst.Rules.RulesBatch14.rules_valid_hold⟩, IndConst.Rules.RulesBatch15.rules_valid_hold⟩, IndConst.Rules.RulesBatch16.rules_valid_hold⟩, IndConst.Rules.RulesBatch17.rules_valid_hold⟩, IndConst.Rules.RulesBatch18.rules_valid_hold⟩, IndConst.Rules.RulesBatch19.rules_valid_hold⟩, IndConst.Rules.RulesBatch20.rules_valid_hold⟩, IndConst.Rules.RulesBatch21.rules_valid_hold⟩, IndConst.Rules.RulesBatch22.rules_valid_hold⟩, IndConst.Rules.RulesBatch23.rules_valid_hold⟩, IndConst.Rules.RulesBatch24.rules_valid_hold⟩, IndConst.Rules.RulesBatch25.rules_valid_hold⟩, IndConst.Rules.RulesBatch26.rules_valid_hold⟩, IndConst.Rules.RulesBatch27.rules_valid_hold⟩, IndConst.Rules.RulesBatch28.rules_valid_hold⟩, IndConst.Rules.RulesBatch29.rules_valid_hold⟩, IndConst.Rules.RulesBatch30.rules_valid_hold⟩, IndConst.Rules.RulesBatch31.rules_valid_hold⟩, IndConst.Rules.RulesBatch32.rules_valid_hold⟩, IndConst.Rules.RulesBatch33.rules_valid_hold⟩, IndConst.Rules.RulesBatch34.rules_valid_hold⟩, IndConst.Rules.RulesBatch35.rules_valid_hold⟩, IndConst.Rules.RulesBatch36.rules_valid_hold⟩

end IndConst.Proofs
