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

/-- 2. Article 110 / 109 Money Bill Certification & Rajya Sabha Bypass. -/
inductive BillRoute where
  | ordinaryBill
  | moneyBillCertifiedBySpeaker
  deriving Repr, DecidableEq

structure MoneyBillState where
  route             : BillRoute
  daysInRajyaSabha  : Nat
  rajyaSabhaConsent : Bool
  passedLokSabha    : Bool
  deriving Repr, DecidableEq

def deemedPassedBothHouses (s : MoneyBillState) : Bool :=
  s.passedLokSabha &&
  match s.route with
  | .moneyBillCertifiedBySpeaker => s.rajyaSabhaConsent || s.daysInRajyaSabha > 14
  | .ordinaryBill => s.rajyaSabhaConsent

/-- 3. Articles 123 / 213 Ordinance Re-Promulgation State Machine. -/
structure OrdinanceState where
  promulgationCount  : Nat
  housesInSession    : Bool
  weeksSinceReassem  : Nat
  passedAsAct        : Bool
  deriving Repr, DecidableEq

def ordinanceActiveInBareText (s : OrdinanceState) : Bool :=
  !s.passedAsAct && (s.promulgationCount > 0) && (s.weeksSinceReassem < 6)

def repromulgate (s : OrdinanceState) : Option OrdinanceState :=
  if !s.housesInSession then
    some { promulgationCount := s.promulgationCount + 1, housesInSession := false, weeksSinceReassem := 0, passedAsAct := false }
  else none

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
