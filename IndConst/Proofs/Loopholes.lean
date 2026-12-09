/-
  IndConst/Proofs/Loopholes.lean
  Formal kernel-checked proofs of edge cases, loopholes, and threshold contradictions
  in the bare constitutional text.
-/
import IndConst.Core.StateMachines
import IndConst.Core.IndexData

namespace IndConst.Proofs

open IndConst.StateMachines

/-- 1. Article 368 self-amendment reachability (Indian analogue of Gödel's loophole):
    Bare Art. 368 permits amending Art. 368 itself with 1/2 State ratification. -/
theorem art368_self_amendment_reachable :
    ∃ s : Art368State, s.billTarget = "art/368" ∧ art368ValidTransition s = true := by
  exact ⟨{ billTarget := "art/368", specialMajority := true, statesRatified := 14, totalStates := 28, presidentialAssent := true }, rfl, by decide⟩

/-- 2. Article 110(3) Money Bill bypass of Rajya Sabha consent after 14 days. -/
theorem art110_money_bill_bypasses_rajya_sabha :
    ∃ s : MoneyBillState,
      s.route = .moneyBillCertifiedBySpeaker ∧
      s.rajyaSabhaConsent = false ∧
      deemedPassedBothHouses s = true := by
  exact ⟨{ route := .moneyBillCertifiedBySpeaker, daysInRajyaSabha := 15, rajyaSabhaConsent := false, passedLokSabha := true }, rfl, rfl, by decide⟩

/-- 3. Articles 123 / 213 unbounded Ordinance re-promulgation loop in bare text. -/
theorem art123_ordinance_repromulgation_unbounded :
    ∀ n : Nat, ∃ s : OrdinanceState, s.promulgationCount = n + 1 ∧ ordinanceActiveInBareText s = true := by
  intro n
  refine ⟨{ promulgationCount := n + 1, housesInSession := false, weeksSinceReassem := 0, passedAsAct := false }, rfl, ?_⟩
  simp [ordinanceActiveInBareText]

/-- 4. Article 359(1) (44th Amendment) protects Arts. 20 & 21 from Emergency suspension. -/
theorem art359_protects_art20_art21 :
    art359CanSuspend "art/20" = false ∧ art359CanSuspend "art/21" = false := by
  decide

/-- 5. Tenth Schedule Para 6(1) Speaker adjudication has no constitutional time ceiling. -/
theorem sch10_speaker_delay_unbounded :
    ∀ days : Nat, ∃ s : TenthSchState,
      s.defected = true ∧ s.daysPendingSpeaker = days ∧ stillMemberInBareText s = true := by
  intro days
  refine ⟨{ defected := true, mergerMembers := 0, legislatureSize := 100, daysPendingSpeaker := days, speakerDecided := false }, rfl, rfl, ?_⟩
  simp [stillMemberInBareText]

/-- 6. Tenth Schedule Para 4(2) exact 2/3 merger arithmetic boundary. -/
theorem sch10_merger_two_thirds_boundary :
    qualifiesAsMerger 7 10 = true ∧ qualifiesAsMerger 6 10 = false := by
  decide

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

end IndConst.Proofs
