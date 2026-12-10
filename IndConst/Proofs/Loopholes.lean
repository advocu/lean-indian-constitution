/-
  IndConst/Proofs/Loopholes.lean
  Formal kernel-checked proofs of edge cases, loopholes, and threshold contradictions
  in the bare constitutional text.
-/
import IndConst.Core.StateMachines
import IndConst.Core.IndexData
import IndConst.Core.Rules
import IndConst.Rules.RulesBatch08
import IndConst.Rules.RulesBatch22
import IndConst.Schedules.Sch01

namespace IndConst.Proofs

open IndConst.StateMachines

/-- 1. Article 368 self-amendment reachability (Indian analogue of Gödel's loophole):
    Bare Art. 368 permits amending Art. 368 itself with 1/2 State ratification. -/
theorem art368_self_amendment_reachable :
    ∃ s : Art368State, s.billTarget = "art/368" ∧ art368ValidTransition s = true := by
  exact ⟨{ billTarget := "art/368"
           changesStateRepresentation := false
           majorityOfTotalMembership := true
           twoThirdsPresentAndVoting := true
           statesRatified := 14
           totalStates := 28
           presidentialAssent := true }, rfl, by decide⟩

/-- Amending a sub-provision of Art. 368 (e.g. Art. 368(2)) requires ratification
    under limb (e) of the proviso to Art. 368(2) (printed p. 228 / PDF p. 259). -/
theorem art368_clause2_requires_ratification :
    art368RequiresRatification "art/368/cl/2" = true := by
  decide

/-- Amending Art. 279A requires ratification under limb (a) of the proviso to
    Art. 368(2) (printed p. 228 / PDF p. 259). -/
theorem art368_art279A_requires_ratification :
    art368RequiresRatification "art/279A" = true := by
  decide

/-- Non-triviality: amending a non-listed provision such as Art. 21 does not
    require ratification when State representation is unchanged. -/
theorem art368_art21_no_ratification :
    art368RequiresRatification "art/21" = false := by
  decide

/-- Prefix-boundary guard: `idWithin "art/54"` does not match `"art/54A"`. -/
theorem art368_idWithin_art54_boundary :
    idWithin "art/54" "art/54A" = false := by
  decide

/-- Limb (d) of the proviso to Art. 368(2) (printed p. 228 / PDF p. 259):
    an amendment changing the representation of States in Parliament requires
    ratification regardless of `billTarget`. -/
theorem art368_state_representation_requires_ratification :
    ∀ target : ProvisionId, art368RequiresRatification target true = true := by
  intro target
  simp [art368RequiresRatification]

/-- Prefix-boundary guard for limb (b): Part XI, Chapter II itself does not
    trigger ratification under limb (b). -/
theorem art368_partXI_chII_no_ratification :
    art368RequiresRatification "part/XI/ch/II" = false := by
  decide

/-- Limb (b) chapter membership: Art. 124 (Part V, Chapter IV) requires ratification. -/
theorem art368_partV_chIV_article_requires_ratification :
    art368RequiresRatification "art/124" = true := by
  decide

/-- Limb (b) chapter membership: Art. 214 (Part VI, Chapter V) requires ratification. -/
theorem art368_partVI_chV_article_requires_ratification :
    art368RequiresRatification "art/214" = true := by
  decide

/-- Limb (b) chapter membership: Art. 245 (Part XI, Chapter I) requires ratification. -/
theorem art368_partXI_chI_article_requires_ratification :
    art368RequiresRatification "art/245" = true := by
  decide

/-- 2. Article 109(5) Money Bill 14-day deeming rule (paired with Speaker certification
    under Art. 110(3)): once a Money Bill passed by the House of the People is transmitted
    to the Council of States and not returned within 14 days (`daysInRajyaSabha > 14`),
    it is deemed passed by both Houses in the form passed by the House of the People,
    without any act of the Council of States.
    Verified against Constitution of India (2026 English ed.), Art. 109(1)-(5),
    printed pp. 49-50 (PDF pp. 80-81) and Art. 110(3)-(4), printed p. 51 (PDF p. 82). -/
theorem art110_money_bill_bypasses_rajya_sabha :
    ∀ (days : Nat) (acc : RecommendationAcceptance), days > 14 →
      let s : MoneyBillState :=
        { route := .moneyBillCertifiedBySpeaker
          daysInRajyaSabha := days
          councilAction := .notReturned
          lokSabhaAcceptance := acc
          passedLokSabha := true }
      moneyBillOutcome s = .passedInLokSabhaForm ∧ deemedPassedBothHouses s = true := by
  intro days acc hDays
  simp [moneyBillOutcome, deemedPassedBothHouses, hDays]

/-- Non-triviality of the Art. 109 Money Bill model: when the Council of States returns
    the Bill within 14 days with recommendations and the House of the People accepts them,
    the Bill is deemed passed with those accepted amendments (Art. 109(3)). -/
theorem art109_money_bill_recommendations_accepted :
    ∃ s : MoneyBillState,
      s.route = .moneyBillCertifiedBySpeaker ∧
      s.daysInRajyaSabha ≤ 14 ∧
      s.councilAction = .returnedWithRecommendations ∧
      s.lokSabhaAcceptance = .all ∧
      moneyBillOutcome s = .passedWithAcceptedAmendments ∧
      deemedPassedBothHouses s = true := by
  exact ⟨{ route := .moneyBillCertifiedBySpeaker
           daysInRajyaSabha := 7
           councilAction := .returnedWithRecommendations
           lokSabhaAcceptance := .all
           passedLokSabha := true },
         rfl, by decide, rfl, rfl, rfl, rfl⟩

/-- 3. Article 123 unbounded Ordinance re-promulgation loop in bare text.
    This is a model of the bare text; it does not model judicial limits (e.g. the Supreme
    Court's re-promulgation rulings), and it is a model-based reading (audit tier T4 for
    this topic).
    Verified against Constitution of India (2026 English ed.), Art. 123(1)-(2) & Explanation,
    printed pp. 56-57 (PDF pp. 87-88). -/
theorem art123_ordinance_repromulgation_unbounded :
    ∀ n : Nat, ∃ s : OrdinanceState,
      OrdinanceSteps n initialOrdinance s ∧
      s.repromulgationCount = n ∧
      ordinanceActiveInBareText s = true := by
  intro n
  induction n with
  | zero =>
    refine ⟨initialOrdinance, OrdinanceSteps.zero initialOrdinance, rfl, ?_⟩
    decide
  | succ k ih =>
    rcases ih with ⟨s, hSteps, hCount, _hActive⟩
    let sMid : OrdinanceState :=
      { s with currentWeek := sixWeekStart s + 6, housesInSession := false }
    let sNext : OrdinanceState :=
      { repromulgationCount  := sMid.repromulgationCount + 1
        promulgated          := true
        housesInSession      := false
        currentWeek          := 0
        house1ReassemWeek    := 0
        house2ReassemWeek    := 0
        passedAsAct          := false
        house1Disapproved    := false
        house2Disapproved    := false
        withdrawnByPresident := false }
    have hLapse :
        sMid = { s with currentWeek := sixWeekStart s + 6, housesInSession := false } := rfl
    have hWithin : withinSixWeeks sMid = false := by
      unfold withinSixWeeks
      rw [show sMid.currentWeek - sixWeekStart sMid = 6 from
        Nat.add_sub_cancel_left (sixWeekStart s) 6]
      decide
    have hNotActive : ordinanceActiveInBareText sMid = false := by
      simp [ordinanceActiveInBareText, hWithin]
    have hReprom : repromulgate sMid = some sNext := by
      simp [repromulgate, sMid, sNext]
    have hStep : OrdinanceStep s sNext :=
      OrdinanceStep.lapseAndRepromulgate s sMid sNext hLapse hNotActive hReprom
    refine ⟨sNext, OrdinanceSteps.succ hSteps hStep, ?_, ?_⟩
    · simp [sNext, sMid, hCount]
    · simp [sNext, ordinanceActiveInBareText, withinSixWeeks, sixWeekStart]

/-- Non-triviality of the Art. 123 bare-text model: an active ordinance can end early
    before six weeks expire, either by disapproving resolutions passed by both Houses
    (Art. 123(2)(a)) or by withdrawal by the President (Art. 123(2)(b)). -/
theorem art123_ordinance_ends_early_by_disapproval_or_withdrawal :
    (∃ sDis : OrdinanceState,
      OrdinanceStep initialOrdinance sDis ∧
      sDis.house1Disapproved = true ∧ sDis.house2Disapproved = true ∧
      ordinanceActiveInBareText sDis = false) ∧
    (∃ sWd : OrdinanceState,
      OrdinanceStep initialOrdinance sWd ∧
      sWd.withdrawnByPresident = true ∧
      ordinanceActiveInBareText sWd = false) := by
  refine ⟨⟨_, OrdinanceStep.disapproveBothHouses initialOrdinance, rfl, rfl, by decide⟩,
          ⟨_, OrdinanceStep.withdraw initialOrdinance, rfl, by decide⟩⟩

/-- 4. Article 359(1) (44th Amendment) protects Arts. 20 & 21 from Emergency suspension. -/
theorem art359_protects_art20_art21 :
    art359CanSuspend "art/20" = false ∧ art359CanSuspend "art/21" = false := by
  decide

/-- 5. Tenth Schedule Para 6(1) Speaker adjudication has no constitutional time ceiling. -/
theorem sch10_speaker_delay_unbounded :
    ∀ days : Nat, ∃ s : TenthSchState,
      s.defected = true ∧ s.daysPendingSpeaker = days ∧ stillMemberInBareText s = true := by
  intro days
  refine ⟨{ defected := true, mergerMembers := 0, legislaturePartySize := 100, houseSize := 543, daysPendingSpeaker := days, speakerDecided := false }, rfl, rfl, ?_⟩
  simp [stillMemberInBareText]

/-- 6. Tenth Schedule Para 4(2) (printed p. 347 / physical p. 378) exact 2/3 merger arithmetic
    boundary on legislature party size (e.g., 7/10 ≥ 2/3, 6/10 < 2/3), independent of House size. -/
theorem sch10_merger_two_thirds_boundary :
    qualifiesAsMerger 7 10 100 = true ∧ qualifiesAsMerger 6 10 100 = false := by
  decide

/-- Tenth Schedule Para 4(2) (printed p. 347 / physical p. 378): exact 2/3 holds and
    a zero-size legislature party never qualifies as a merger. -/
theorem sch10_merger_two_thirds_exact_and_nonempty :
    qualifiesAsMerger 2 3 100 = true ∧ qualifiesAsMerger 0 0 0 = false := by
  decide

/-- Tenth Schedule Para 4(2) (printed p. 347 / physical p. 378): iff characterisation
    of `qualifiesAsMerger` for all agreeing counts, legislature-party sizes, and House sizes. -/
theorem sch10_merger_iff (agreeing party house : Nat) :
    qualifiesAsMerger agreeing party house = true ↔
      (agreeing ≤ party ∧ party > 0 ∧ 2 * party ≤ 3 * agreeing) := by
  simp only [qualifiesAsMerger, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Tenth Schedule Para 4(2) (printed p. 347 / physical p. 378): merger qualification
    depends only on the legislature party concerned, not on the total House size
    (for any two House sizes both at least `party`). -/
theorem sch10_merger_house_size_irrelevant (agreeing party house1 house2 : Nat)
    (_h1 : party ≤ house1) (_h2 : party ≤ house2) :
    qualifiesAsMerger agreeing party house1 = qualifiesAsMerger agreeing party house2 := by
  rfl

/-- Tenth Schedule Para 4(2) (printed p. 347 / physical p. 378): `qualifiesAsMerger`
    is monotone in `agreeing` (within `agreeing ≤ party`). -/
theorem sch10_merger_monotone_in_agreeing (a1 a2 party house : Nat)
    (hle : a1 ≤ a2) (hbound : a2 ≤ party)
    (hq : qualifiesAsMerger a1 party house = true) :
    qualifiesAsMerger a2 party house = true := by
  rw [sch10_merger_iff] at hq ⊢
  omega

/-- Tenth Schedule Para 4(2) (printed p. 347 / physical p. 378): for every non-empty
    legislature party divisible by 3, exact two-thirds (`2 * party / 3`) qualifies
    and one less (`2 * party / 3 - 1`) does not. -/
theorem sch10_merger_div3_boundary (party house : Nat)
    (hpos : 0 < party) (hdiv : party % 3 = 0) :
    qualifiesAsMerger (2 * party / 3) party house = true ∧
    qualifiesAsMerger (2 * party / 3 - 1) party house = false := by
  constructor
  · rw [sch10_merger_iff]
    omega
  · simp only [qualifiesAsMerger, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    omega

/-- 7. Article 200 Governor pocket-veto: no numeric calendar bound exists in bare text. -/
theorem art200_pocket_veto_unbounded :
    ∀ days : Nat, governorExceededBareTextDeadline (.pending days) = false := by
  intro days
  rfl

/-- 8. Article 171(1) numeric contradiction:
    No Legislative Council size `c` can satisfy both `c ≤ a / 3` and `c ≥ 40` when Assembly `a < 120`. -/
theorem art171_threshold_unsatisfiable_lt_120 :
    ∀ a c : Nat, a < 120 → ¬ (3 * c ≤ a ∧ 40 ≤ c) := by
  intro a c ha ⟨h1, h2⟩
  omega

/-- Structural prefix check on `List Char` (kernel-reducible under `decide`). -/
private def art171PrefixChars : List Char → List Char → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, y :: ys => (x == y) && art171PrefixChars xs ys

/-- Structural substring check on `List Char` (kernel-reducible under `decide`). -/
private def art171HasSubChars (needle : List Char) : List Char → Bool
  | [] => needle.isEmpty
  | ys@(_ :: rest) => art171PrefixChars needle ys || art171HasSubChars needle rest

private def art171ContainsSubstr (haystack needle : String) : Bool :=
  art171HasSubChars needle.toList haystack.toList

private def art171Rule? : Option TypedRule :=
  IndConst.Rules.RulesBatch08.rules.find? (fun r => r.ruleId == "R-0384" && r.sourceProvision == "art/171/cl/1")

/-- Extract the Art. 171(1) Legislative Council cap denominator (`3`) from the verbatim text of `R-0384`.
    The word-to-number mapping (`"one-third"` → denominator `3`, paired with `"forty"` → `40` in
    `art171CouncilFloorFromText`) is the only hand-written step.
    Verified against official English PDF `sources/official/constitution_of_india_2026_en.pdf`,
    physical p. 109 / printed p. 78, Art. 171(1) and its proviso. -/
def art171CapDenomFromText : Option Nat :=
  match art171Rule? with
  | some r =>
    if art171ContainsSubstr r.verbatimQuote
      "shall not exceed one-third of the total number of members in the Legislative Assembly"
    then some 3 else none
  | none => none

/-- Extract the Art. 171(1) proviso Legislative Council minimum size (`40`) from the verbatim text of `R-0384`.
    The word-to-number mapping (`"forty"` → `40`, paired with `"one-third"` → denominator `3` in
    `art171CapDenomFromText`) is the only hand-written step.
    Verified against official English PDF `sources/official/constitution_of_india_2026_en.pdf`,
    physical p. 109 / printed p. 78, Art. 171(1) and its proviso. -/
def art171CouncilFloorFromText : Option Nat :=
  match art171Rule? with
  | some r =>
    if art171ContainsSubstr r.verbatimQuote
      "shall in no case be less than forty"
    then some 40 else none
  | none => none

set_option maxRecDepth 4096 in
/-- Text-tied parameter verification for COI-025: both `art/171/cl/1` and `art/171/cl/1/proviso/1`
    are `inForce` in `constitutionIndex`, and `R-0384`'s verbatim quote yields denominator `3`
    and floor `40`. -/
theorem art171_text_params :
    constitutionIndex.lookupStatus "art/171/cl/1" = some .inForce ∧
    constitutionIndex.lookupStatus "art/171/cl/1/proviso/1" = some .inForce ∧
    art171CapDenomFromText = some 3 ∧
    art171CouncilFloorFromText = some 40 := by
  decide

/-- COI-025 text-tied restatement: whatever denominator and floor the verbatim text of Art. 171(1)
    and its proviso yield, no Legislative Council size `c` can satisfy both `c * denom ≤ a` and
    `floor ≤ c` when the Legislative Assembly size `a < 120`. -/
theorem art171_threshold_unsatisfiable_from_text :
    ∀ denom floor : Nat,
      art171CapDenomFromText = some denom →
      art171CouncilFloorFromText = some floor →
      ∀ a c : Nat, a < 120 → ¬ (c * denom ≤ a ∧ floor ≤ c) := by
  intro denom floor hDenom hFloor a c ha ⟨h1, h2⟩
  have hParams := art171_text_params
  rw [hParams.2.2.1] at hDenom
  rw [hParams.2.2.2] at hFloor
  have hDenomEq : denom = 3 := (Option.some.inj hDenom).symm
  have hFloorEq : floor = 40 := (Option.some.inj hFloor).symm
  subst hDenomEq
  subst hFloorEq
  omega

private def art171StartsWith (haystack pfx : String) : Bool :=
  art171PrefixChars pfx.toList haystack.toList

private def sch1Ut8Node? : Option ProvisionNode :=
  IndConst.Schedules.Sch01.nodes.find? (fun n => n.id == "sch/1/uts/entry/8")

private def sch1Ut8Rule? : Option TypedRule :=
  IndConst.Rules.RulesBatch22.rules.find?
    (fun r => r.ruleId == "R-1109" && r.sourceProvision == "sch/1/uts/entry/8")

theorem sch1_ut_entry8_status :
    constitutionIndex.lookupStatus "sch/1/uts/entry/8" = some .inForce := by
  decide

theorem sch1_ut_entry8_node_ok :
    (match sch1Ut8Node? with
     | some n =>
       n.designation == "8" &&
       n.status == .inForce &&
       art171ContainsSubstr n.provenance.rawFootnote "Jammu and Kashmir Reorganisation Act, 2019"
     | none => false) = true := by
  decide

theorem sch1_ut_entry8_rule_ok :
    (match sch1Ut8Rule? with
     | some r =>
       art171StartsWith r.verbatimQuote "[8. Jammu and Kashmir" &&
       art171ContainsSubstr r.verbatimQuote "section 4 of the Jammu and Kashmir Reorganisation Act, 2019"
     | none => false) = true := by
  decide

/-- First Schedule, Union territories, entry 8 is Jammu and Kashmir
    (verified against official English PDF `sources/official/constitution_of_india_2026_en.pdf`,
    physical p. 293 / printed p. 262: `"[8. Jammu and Kashmir | The territories specified in section 4 of the Jammu and Kashmir Reorganisation Act, 2019."`,
    fn. 2: `"Ins. by the Jammu and Kashmir Reorganisation Act, 2019 (34 of 2019) s. 6 (w.e.f. 31-10-2019)."`).
    Note: the `Sch01` node's `title` field is its `id` (`"sch/1/uts/entry/8"`, not the name), so the
    Union territory name is taken from the verbatim text of `R-1109`. -/
theorem sch1_ut_entry8_is_jammu_and_kashmir :
    constitutionIndex.lookupStatus "sch/1/uts/entry/8" = some .inForce ∧
    (match sch1Ut8Node? with
     | some n =>
       n.designation == "8" &&
       n.status == .inForce &&
       art171ContainsSubstr n.provenance.rawFootnote "Jammu and Kashmir Reorganisation Act, 2019"
     | none => false) = true ∧
    (match sch1Ut8Rule? with
     | some r =>
       art171StartsWith r.verbatimQuote "[8. Jammu and Kashmir" &&
       art171ContainsSubstr r.verbatimQuote "section 4 of the Jammu and Kashmir Reorganisation Act, 2019"
     | none => false) = true :=
  ⟨sch1_ut_entry8_status, sch1_ut_entry8_node_ok, sch1_ut_entry8_rule_ok⟩

end IndConst.Proofs
