/-
  IndConst/Proofs/AllValidRefs.lean
  Master kernel-checked theorem aggregating all valid cross-reference proofs
  and exact failing-reference exceptions across Preamble, all 26 Parts,
  all 12 Schedules, and all 3 Appendices.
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

def allFailingRefIds : List String := [
  "art/7::ref_2",
  "art/124/cl/2::ref_1",
  "art/217/cl/1::ref_2",
  "art/222/cl/1::ref_1",
  "art/305::ref_2",
  "art/312A/cl/3::ref_1",
  "art/312A/cl/4::ref_2",
  "art/323B/cl/2::ref_4",
  "art/370/cl/1::ref_2",
  "art/370/cl/2::ref_1",
  "art/370/cl/2::ref_2",
  "art/370/cl/3::ref_2",
  "art/371D/cl/6::ref_1",
  "art/372/cl/3::ref_6",
  "art/372/cl/3::ref_7",
  "art/392/cl/3::ref_6",
  "art/394::ref_10",
  "art/394::ref_11",
  "art/394::ref_12",
  "art/394::ref_13"
]

/-- Exact list of refIds across all shards that fail `isValidActiveRef constitutionIndex`. -/
theorem allFailingRefIds_exact :
    (IndConst.Parts.Preamble.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part01.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part02.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part03.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part04.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part04A.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part05.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part06.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part07.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part08.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part09.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part09A.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part09B.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part10.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part11.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part12.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part13.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part14.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part14A.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part15.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part16.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part17.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part18.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part19.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part20.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part21.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Parts.Part22.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch01.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch02.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch03.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch04.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch05.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch06.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch07.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch08.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch09.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch10.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch11.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Schedules.Sch12.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
    (IndConst.Appendices.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) = allFailingRefIds := by
  rw [
    IndConst.Parts.Preamble.refs_exceptions_exact,
    IndConst.Parts.Part01.refs_exceptions_exact,
    IndConst.Parts.Part02.refs_exceptions_exact,
    IndConst.Parts.Part03.refs_exceptions_exact,
    IndConst.Parts.Part04.refs_exceptions_exact,
    IndConst.Parts.Part04A.refs_exceptions_exact,
    IndConst.Parts.Part05.refs_exceptions_exact,
    IndConst.Parts.Part06.refs_exceptions_exact,
    IndConst.Parts.Part07.refs_exceptions_exact,
    IndConst.Parts.Part08.refs_exceptions_exact,
    IndConst.Parts.Part09.refs_exceptions_exact,
    IndConst.Parts.Part09A.refs_exceptions_exact,
    IndConst.Parts.Part09B.refs_exceptions_exact,
    IndConst.Parts.Part10.refs_exceptions_exact,
    IndConst.Parts.Part11.refs_exceptions_exact,
    IndConst.Parts.Part12.refs_exceptions_exact,
    IndConst.Parts.Part13.refs_exceptions_exact,
    IndConst.Parts.Part14.refs_exceptions_exact,
    IndConst.Parts.Part14A.refs_exceptions_exact,
    IndConst.Parts.Part15.refs_exceptions_exact,
    IndConst.Parts.Part16.refs_exceptions_exact,
    IndConst.Parts.Part17.refs_exceptions_exact,
    IndConst.Parts.Part18.refs_exceptions_exact,
    IndConst.Parts.Part19.refs_exceptions_exact,
    IndConst.Parts.Part20.refs_exceptions_exact,
    IndConst.Parts.Part21.refs_exceptions_exact,
    IndConst.Parts.Part22.refs_exceptions_exact,
    IndConst.Schedules.Sch01.refs_exceptions_exact,
    IndConst.Schedules.Sch02.refs_exceptions_exact,
    IndConst.Schedules.Sch03.refs_exceptions_exact,
    IndConst.Schedules.Sch04.refs_exceptions_exact,
    IndConst.Schedules.Sch05.refs_exceptions_exact,
    IndConst.Schedules.Sch06.refs_exceptions_exact,
    IndConst.Schedules.Sch07.refs_exceptions_exact,
    IndConst.Schedules.Sch08.refs_exceptions_exact,
    IndConst.Schedules.Sch09.refs_exceptions_exact,
    IndConst.Schedules.Sch10.refs_exceptions_exact,
    IndConst.Schedules.Sch11.refs_exceptions_exact,
    IndConst.Schedules.Sch12.refs_exceptions_exact,
    IndConst.Appendices.refs_exceptions_exact
  ]
  rfl

/-- Total number of refs across all shards that fail `isValidActiveRef constitutionIndex`. -/
theorem allFailingRefIds_count :
    ((IndConst.Parts.Preamble.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part01.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part02.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part03.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part04.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part04A.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part05.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part06.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part07.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part08.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part09.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part09A.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part09B.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part10.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part11.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part12.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part13.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part14.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part14A.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part15.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part16.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part17.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part18.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part19.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part20.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part21.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Parts.Part22.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch01.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch02.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch03.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch04.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch05.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch06.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch07.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch08.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch09.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch10.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch11.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Schedules.Sch12.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) ++
     (IndConst.Appendices.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId)).length = 20 := by
  rw [allFailingRefIds_exact]
  rfl

end IndConst.Proofs
