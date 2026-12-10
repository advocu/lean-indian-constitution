/-
  IndConst/Core/StateMachines.lean
  Formal state-machine models for high-stakes Indian constitutional mechanisms
  in the bare constitutional text.
-/
import IndConst.Core.Types

namespace IndConst.StateMachines

/-- Boundary-aware provision path containment: `true` iff `id` is `p` itself
    or a descendant path under `p ++ "/"`. Avoids prefix collisions such as
    `"art/54"` matching `"art/54A"` or `"part/XI/ch/I"` matching `"part/XI/ch/II"`. -/
def idWithin (p id : String) : Bool :=
  id == p || (p ++ "/").toList.isPrefixOf id.toList

/-- 1. Article 368 Constitutional Amendment State Machine.
    Verified against Constitution of India (2026 English ed.),
    Art. 368(2), printed pp. 228-229 (PDF pp. 259-260):
    - Parliamentary passage requires both a majority of the total membership
      of each House (`majorityOfTotalMembership`) and a majority of not less
      than two-thirds of the members present and voting (`twoThirdsPresentAndVoting`).
    - Proviso limbs (a)-(e) trigger ratification by at least one-half of the
      State Legislatures.
    - Limb (d) ("the representation of States in Parliament") is a substantive
      category rather than a single provision id, modelled via
      `changesStateRepresentation`. -/
structure Art368State where
  billTarget                 : ProvisionId
  changesStateRepresentation : Bool := false
  majorityOfTotalMembership  : Bool
  twoThirdsPresentAndVoting  : Bool
  statesRatified             : Nat
  totalStates                : Nat
  presidentialAssent         : Bool
  deriving Repr, DecidableEq

/-- Provision ids in limb (a) of the Art. 368(2) proviso
    (printed p. 228 / PDF p. 259; `art/279A` inserted by 101st Amendment Act, 2016, s. 15). -/
def art368ProvisoLimbAIds : List ProvisionId :=
  ["art/54", "art/55", "art/73", "art/162", "art/241", "art/279A"]

/-- Chapter ids and member article ids in limb (b) of the Art. 368(2) proviso
    (printed p. 228 / PDF p. 259).
    Article lists verified against the official PDF Table of Contents:
    - Part V, Chapter IV (The Union Judiciary): Contents pp. (viii)-(ix), PDF pp. 11-12
    - Part VI, Chapter V (The High Courts in the States): Contents pp. (xiii)-(xiv), PDF pp. 16-17
    - Part XI, Chapter I (Legislative Relations): Contents p. (xvii), PDF p. 20 -/
def art368ProvisoLimbBIds : List ProvisionId :=
  [ "part/V/ch/IV", "part/VI/ch/V", "part/XI/ch/I"
  -- Part V, Chapter IV (PDF pp. 11-12)
  , "art/124", "art/124A", "art/124B", "art/124C", "art/125", "art/126", "art/127"
  , "art/128", "art/129", "art/130", "art/131", "art/131A", "art/132", "art/133"
  , "art/134", "art/134A", "art/135", "art/136", "art/137", "art/138", "art/139"
  , "art/139A", "art/140", "art/141", "art/142", "art/143", "art/144", "art/144A"
  , "art/145", "art/146", "art/147"
  -- Part VI, Chapter V (PDF pp. 16-17)
  , "art/214", "art/215", "art/216", "art/217", "art/218", "art/219", "art/220"
  , "art/221", "art/222", "art/223", "art/224", "art/224A", "art/225", "art/226"
  , "art/226A", "art/227", "art/228", "art/228A", "art/229", "art/230", "art/231"
  , "art/232"
  -- Part XI, Chapter I (PDF p. 20)
  , "art/245", "art/246", "art/246A", "art/247", "art/248", "art/249", "art/250"
  , "art/251", "art/252", "art/253", "art/254", "art/255"
  ]

/-- Returns `true` iff amending `target` (or changing State representation in
    Parliament under limb (d)) requires ratification by not less than one-half
    of the States under the proviso to Art. 368(2) (printed p. 228 / PDF p. 259). -/
def art368RequiresRatification (target : ProvisionId)
    (changesStateRepresentation : Bool := false) : Bool :=
  art368ProvisoLimbAIds.any (fun p => idWithin p target) ||
  art368ProvisoLimbBIds.any (fun p => idWithin p target) ||
  idWithin "sch/7" target ||
  idWithin "art/368" target ||
  changesStateRepresentation

/-- Validity of an Art. 368(2) constitutional amendment transition
    (printed pp. 228-229 / PDF pp. 259-260). -/
def art368ValidTransition (s : Art368State) : Bool :=
  s.majorityOfTotalMembership &&
  s.twoThirdsPresentAndVoting &&
  s.presidentialAssent &&
  (!art368RequiresRatification s.billTarget s.changesStateRepresentation ||
    (2 * s.statesRatified ≥ s.totalStates))

/-- 2. Article 109 / 110 Money Bill Certification & Council of States Recommendations.
    Verified against Constitution of India (2026 English ed.):
    - Art. 109(1)-(5), printed pp. 49-50 (PDF pp. 80-81)
    - Art. 110(3)-(4), printed p. 51 (PDF p. 82) -/
inductive BillRoute where
  | ordinaryBill
  | moneyBillCertifiedBySpeaker
  deriving Repr, DecidableEq

/-- Action of the Council of States (Rajya Sabha) on a transmitted Bill under Art. 109(2)-(5). -/
inductive CouncilAction where
  | notReturned
  | returnedWithoutRecommendations
  | returnedWithRecommendations
  deriving Repr, DecidableEq

/-- Whether the House of the People (Lok Sabha) accepts all, some, or none of the
    Council of States' recommendations under Art. 109(2)-(4). -/
inductive RecommendationAcceptance where
  | none
  | some
  | all
  deriving Repr, DecidableEq

/-- Outcome of Money Bill transmission under Art. 109(3)-(5). -/
inductive MoneyBillOutcome where
  | notDeemedPassed
  | passedWithAcceptedAmendments
  | passedInLokSabhaForm
  deriving Repr, DecidableEq

structure MoneyBillState where
  route              : BillRoute
  daysInRajyaSabha   : Nat
  councilAction      : CouncilAction
  lokSabhaAcceptance : RecommendationAcceptance
  passedLokSabha     : Bool
  deriving Repr, DecidableEq

def moneyBillOutcome (s : MoneyBillState) : MoneyBillOutcome :=
  if !s.passedLokSabha then
    .notDeemedPassed
  else
    match s.route with
    | .ordinaryBill =>
      match s.councilAction with
      | .returnedWithoutRecommendations => .passedInLokSabhaForm
      | _ => .notDeemedPassed
    | .moneyBillCertifiedBySpeaker =>
      if s.daysInRajyaSabha > 14 then
        .passedInLokSabhaForm
      else
        match s.councilAction with
        | .notReturned => .notDeemedPassed
        | .returnedWithoutRecommendations => .passedInLokSabhaForm
        | .returnedWithRecommendations =>
          match s.lokSabhaAcceptance with
          | .all | .some => .passedWithAcceptedAmendments
          | .none => .passedInLokSabhaForm

def deemedPassedBothHouses (s : MoneyBillState) : Bool :=
  moneyBillOutcome s != .notDeemedPassed

/-- 3. Article 123 Ordinance Re-Promulgation State Machine (bare-text model, audit tier T4).
    Does not model judicial limits (e.g. Supreme Court re-promulgation rulings).
    Verified against Constitution of India (2026 English ed.), Art. 123(1)-(2) & Explanation,
    printed pp. 56-57 (PDF pp. 87-88). -/
structure OrdinanceState where
  repromulgationCount  : Nat
  promulgated          : Bool
  housesInSession      : Bool
  currentWeek          : Nat
  house1ReassemWeek    : Nat
  house2ReassemWeek    : Nat
  passedAsAct          : Bool
  house1Disapproved    : Bool
  house2Disapproved    : Bool
  withdrawnByPresident : Bool
  deriving Repr, DecidableEq

/-- Initial promulgated ordinance state before Parliament reassembles. -/
def initialOrdinance : OrdinanceState :=
  { repromulgationCount  := 0
    promulgated          := true
    housesInSession      := false
    currentWeek          := 0
    house1ReassemWeek    := 0
    house2ReassemWeek    := 0
    passedAsAct          := false
    house1Disapproved    := false
    house2Disapproved    := false
    withdrawnByPresident := false }

/-- Art. 123(2) Explanation: when the Houses reassemble on different dates, the six-week
    period is reckoned from the later of those dates. -/
def sixWeekStart (s : OrdinanceState) : Nat :=
  max s.house1ReassemWeek s.house2ReassemWeek

/-- Whether fewer than six weeks have elapsed since the later reassembly date. -/
def withinSixWeeks (s : OrdinanceState) : Bool :=
  s.currentWeek - sixWeekStart s < 6

/-- Whether an ordinance remains in force under bare Art. 123(2):
    ceases upon enactment as an Act, passing of disapproving resolutions by both Houses
    (Art. 123(2)(a)), withdrawal by the President (Art. 123(2)(b)), or expiration of six
    weeks from the later reassembly date (Art. 123(2)(a) & Explanation). -/
def ordinanceActiveInBareText (s : OrdinanceState) : Bool :=
  s.promulgated &&
  !s.passedAsAct &&
  !(s.house1Disapproved && s.house2Disapproved) &&
  !s.withdrawnByPresident &&
  withinSixWeeks s

/-- Re-promulgation under Art. 123(1) when both Houses are not in session. -/
def repromulgate (s : OrdinanceState) : Option OrdinanceState :=
  if !s.housesInSession then
    some { repromulgationCount  := s.repromulgationCount + 1
           promulgated          := true
           housesInSession      := false
           currentWeek          := 0
           house1ReassemWeek    := 0
           house2ReassemWeek    := 0
           passedAsAct          := false
           house1Disapproved    := false
           house2Disapproved    := false
           withdrawnByPresident := false }
  else none

/-- Single step in the bare-text Art. 123 ordinance lifecycle:
    - `lapseAndRepromulgate`: six weeks expire from the later reassembly date (causing the
      ordinance to cease operating), Parliament is in recess, and the President re-promulgates.
    - `disapproveBothHouses`: both Houses pass disapproving resolutions (Art. 123(2)(a)).
    - `withdraw`: the President withdraws the ordinance (Art. 123(2)(b)). -/
inductive OrdinanceStep : OrdinanceState → OrdinanceState → Prop where
  | lapseAndRepromulgate (s sMid sNext : OrdinanceState)
      (hLapse : sMid = { s with currentWeek := sixWeekStart s + 6, housesInSession := false })
      (hNotActive : ordinanceActiveInBareText sMid = false)
      (hReprom : repromulgate sMid = some sNext) :
      OrdinanceStep s sNext
  | disapproveBothHouses (s : OrdinanceState) :
      OrdinanceStep s { s with house1Disapproved := true, house2Disapproved := true }
  | withdraw (s : OrdinanceState) :
      OrdinanceStep s { s with withdrawnByPresident := true }

/-- Multi-step reachability in `n` transitions of `OrdinanceStep`. -/
inductive OrdinanceSteps : Nat → OrdinanceState → OrdinanceState → Prop where
  | zero (s : OrdinanceState) : OrdinanceSteps 0 s s
  | succ {n : Nat} {s1 s2 s3 : OrdinanceState} :
      OrdinanceSteps n s1 s2 → OrdinanceStep s2 s3 → OrdinanceSteps (n + 1) s1 s3

/-- 4. Articles 352 / 356 / 358 / 359 / 360 Emergency Matrix. -/
inductive EmergencyKind where
  | nationalWarOrAggression
  | nationalArmedRebellion
  | statePresidentsRule
  | financialEmergency
  deriving Repr, DecidableEq

def art359CanSuspend (art : String) : Bool :=
  !(art == "art/20" || art == "art/21")

def art358AutoSuspendsArt19 (k : EmergencyKind) : Bool :=
  match k with
  | .nationalWarOrAggression => true
  | _ => false

/-- 5. Tenth Schedule Anti-Defection & Speaker Adjudication
    (Tenth Schedule, paras 2, 4, 6; printed pp. 345–347 / physical pp. 376–378).
    `houseSize` is the total membership of the House; `legislaturePartySize` is
    the number of members of that legislature party in the House
    (`legislaturePartySize ≤ houseSize`). -/
structure TenthSchState where
  defected             : Bool
  mergerMembers        : Nat
  legislaturePartySize : Nat
  houseSize            : Nat
  daysPendingSpeaker   : Nat
  speakerDecided       : Bool
  deriving Repr, DecidableEq

/-- Well-formedness constraint on `TenthSchState`: agreeing members cannot exceed
    the legislature party, and the legislature party cannot exceed the House. -/
def TenthSchState.wellFormed (s : TenthSchState) : Prop :=
  s.mergerMembers ≤ s.legislaturePartySize ∧ s.legislaturePartySize ≤ s.houseSize

/-- Tenth Schedule para 4(2) (printed p. 347 / physical p. 378):
    "the merger of the original political party of a member of a House shall be
    deemed to have taken place if, and only if, not less than two-thirds of the
    members of the legislature party concerned have agreed to such merger."
    Takes `(agreeingMembers, legislaturePartySize, houseSize)`: requires
    `agreeingMembers ≤ legislaturePartySize`, `legislaturePartySize > 0`, and
    `3 * agreeingMembers ≥ 2 * legislaturePartySize`. `houseSize` is irrelevant
    to the statutory threshold. -/
def qualifiesAsMerger (agreeingMembers legislaturePartySize _houseSize : Nat) : Bool :=
  legislaturePartySize > 0 &&
  agreeingMembers ≤ legislaturePartySize &&
  3 * agreeingMembers ≥ 2 * legislaturePartySize

def stillMemberInBareText (s : TenthSchState) : Bool :=
  !s.speakerDecided || qualifiesAsMerger s.mergerMembers s.legislaturePartySize s.houseSize

/-- 6. Article 200 Governor Assent Pocket-Veto State Machine. -/
inductive GovernorDecision where
  | pending (daysWaiting : Nat)
  | assented
  | withheld
  | reservedForPresident
  | returnedForReconsideration
  deriving Repr, DecidableEq

def governorExceededBareTextDeadline : GovernorDecision → Bool
  | .pending _ => false  -- bare Art. 200 has no fixed numeric day ceiling
  | _ => false

end IndConst.StateMachines
