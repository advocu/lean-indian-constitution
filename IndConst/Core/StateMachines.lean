/-
  IndConst/Core/StateMachines.lean
  Formal state-machine models for high-stakes Indian constitutional mechanisms
  in the bare constitutional text.
-/
import IndConst.Core.Types

namespace IndConst.StateMachines

/-- 1. Article 368 Constitutional Amendment State Machine. -/
structure Art368State where
  billTarget         : ProvisionId
  specialMajority    : Bool
  statesRatified     : Nat
  totalStates        : Nat
  presidentialAssent : Bool
  deriving Repr, DecidableEq

def art368RequiresRatification (target : ProvisionId) : Bool :=
  target == "art/368" || target == "art/54" || target == "art/55" ||
  target == "art/73" || target == "art/162" || target == "art/241" ||
  target.startsWith "part/V/ch/IV" || target.startsWith "part/VI/ch/V" ||
  target.startsWith "part/XI/ch/I" || target.startsWith "sch/7"

def art368ValidTransition (s : Art368State) : Bool :=
  s.specialMajority &&
  s.presidentialAssent &&
  (!art368RequiresRatification s.billTarget || (2 * s.statesRatified ≥ s.totalStates))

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

/-- 5. Tenth Schedule Anti-Defection & Speaker Adjudication. -/
structure TenthSchState where
  defected           : Bool
  mergerMembers      : Nat
  legislatureSize    : Nat
  daysPendingSpeaker : Nat
  speakerDecided     : Bool
  deriving Repr, DecidableEq

def qualifiesAsMerger (m n : Nat) : Bool :=
  n > 0 && 3 * m ≥ 2 * n

def stillMemberInBareText (s : TenthSchState) : Bool :=
  !s.speakerDecided || qualifiesAsMerger s.mergerMembers s.legislatureSize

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
