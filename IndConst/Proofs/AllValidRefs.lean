/-
  IndConst/Proofs/AllValidRefs.lean
  Master kernel-checked theorem aggregating all valid cross-reference proofs
  across Preamble, all 26 Parts, all 12 Schedules, and all 3 Appendices.
-/
import IndConst.Parts.Preamble
import IndConst.Parts.Part01
import IndConst.Parts.Part02
import IndConst.Parts.Part03
import IndConst.Parts.Part04
import IndConst.Parts.Part04A
import IndConst.Parts.Part05
import IndConst.Parts.Part06
import IndConst.Parts.Part07
import IndConst.Parts.Part08
import IndConst.Parts.Part09
import IndConst.Parts.Part09A
import IndConst.Parts.Part09B
import IndConst.Parts.Part10
import IndConst.Parts.Part11
import IndConst.Parts.Part12
import IndConst.Parts.Part13
import IndConst.Parts.Part14
import IndConst.Parts.Part14A
import IndConst.Parts.Part15
import IndConst.Parts.Part16
import IndConst.Parts.Part17
import IndConst.Parts.Part18
import IndConst.Parts.Part19
import IndConst.Parts.Part20
import IndConst.Parts.Part21
import IndConst.Parts.Part22
import IndConst.Schedules.Sch01
import IndConst.Schedules.Sch02
import IndConst.Schedules.Sch03
import IndConst.Schedules.Sch04
import IndConst.Schedules.Sch05
import IndConst.Schedules.Sch06
import IndConst.Schedules.Sch07
import IndConst.Schedules.Sch08
import IndConst.Schedules.Sch09
import IndConst.Schedules.Sch10
import IndConst.Schedules.Sch11
import IndConst.Schedules.Sch12
import IndConst.Appendices.Appendices

namespace IndConst.Proofs

def allValidModulesHold : Bool :=
  allValidRefs constitutionIndex IndConst.Parts.Preamble.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part01.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part02.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part03.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part04.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part04A.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part05.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part06.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part07.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part08.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part09.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part09A.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part09B.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part10.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part11.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part12.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part13.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part14.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part14A.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part15.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part16.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part17.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part18.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part19.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part20.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part21.validRefs &&
  allValidRefs constitutionIndex IndConst.Parts.Part22.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch01.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch02.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch03.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch04.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch05.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch06.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch07.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch08.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch09.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch10.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch11.validRefs &&
  allValidRefs constitutionIndex IndConst.Schedules.Sch12.validRefs &&
  allValidRefs constitutionIndex IndConst.Appendices.validRefs

theorem allValidConstitutionRefs_hold : allValidModulesHold = true := by
  simp only [allValidModulesHold, Bool.and_eq_true]
  exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨IndConst.Parts.Preamble.validRefs_hold, IndConst.Parts.Part01.validRefs_hold⟩, IndConst.Parts.Part02.validRefs_hold⟩, IndConst.Parts.Part03.validRefs_hold⟩, IndConst.Parts.Part04.validRefs_hold⟩, IndConst.Parts.Part04A.validRefs_hold⟩, IndConst.Parts.Part05.validRefs_hold⟩, IndConst.Parts.Part06.validRefs_hold⟩, IndConst.Parts.Part07.validRefs_hold⟩, IndConst.Parts.Part08.validRefs_hold⟩, IndConst.Parts.Part09.validRefs_hold⟩, IndConst.Parts.Part09A.validRefs_hold⟩, IndConst.Parts.Part09B.validRefs_hold⟩, IndConst.Parts.Part10.validRefs_hold⟩, IndConst.Parts.Part11.validRefs_hold⟩, IndConst.Parts.Part12.validRefs_hold⟩, IndConst.Parts.Part13.validRefs_hold⟩, IndConst.Parts.Part14.validRefs_hold⟩, IndConst.Parts.Part14A.validRefs_hold⟩, IndConst.Parts.Part15.validRefs_hold⟩, IndConst.Parts.Part16.validRefs_hold⟩, IndConst.Parts.Part17.validRefs_hold⟩, IndConst.Parts.Part18.validRefs_hold⟩, IndConst.Parts.Part19.validRefs_hold⟩, IndConst.Parts.Part20.validRefs_hold⟩, IndConst.Parts.Part21.validRefs_hold⟩, IndConst.Parts.Part22.validRefs_hold⟩, IndConst.Schedules.Sch01.validRefs_hold⟩, IndConst.Schedules.Sch02.validRefs_hold⟩, IndConst.Schedules.Sch03.validRefs_hold⟩, IndConst.Schedules.Sch04.validRefs_hold⟩, IndConst.Schedules.Sch05.validRefs_hold⟩, IndConst.Schedules.Sch06.validRefs_hold⟩, IndConst.Schedules.Sch07.validRefs_hold⟩, IndConst.Schedules.Sch08.validRefs_hold⟩, IndConst.Schedules.Sch09.validRefs_hold⟩, IndConst.Schedules.Sch10.validRefs_hold⟩, IndConst.Schedules.Sch11.validRefs_hold⟩, IndConst.Schedules.Sch12.validRefs_hold⟩, IndConst.Appendices.validRefs_hold⟩

end IndConst.Proofs
