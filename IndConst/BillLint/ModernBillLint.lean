/-
  IndConst/BillLint/ModernBillLint.lean
  Demonstration of the BillLint engine on a hand-built 6-node slice for the
  Constitution (One Hundred and Sixth Amendment) Act, 2023 (128th Bill).
  The reference ops M1–M3 lint clean (M1/M2 encode clause-level citations
  at `.clause` level against `art/330/cl/2` and `art/332/cl/3`); the single
  `TEXT_OR_TEMPORAL_ISSUE` finding is a hand-recorded editorial note on Art. 334A
  (recorded by hand, not detected by the engine).
-/
import IndConst.BillLint.Engine

namespace IndConst.BillLint.Modern

open IndConst IndConst.BillLint

/-- Pre-2023 hand-built 6-node baseline slice for Parts VIII & XVI. -/
def pre2023State : BillState := {
  index := upsertNode (upsertNode (upsertNode (upsertNode (upsertNode (upsertNode .leaf
    "art/239AA" .inForce .article)
    "art/330" .inForce .article)
    "art/330/cl/2" .inForce .clause)
    "art/332" .inForce .article)
    "art/332/cl/3" .inForce .clause)
    "art/334" .inForce .article,
  refs := [],
  textIssues := []
}

/-- 106th Amendment Act, 2023 patch on the 6-node slice: inserts Arts. 330A, 332A, 334A,
    adds reference ops M1–M3 (M1/M2 encode clause-level citations at `.clause` level),
    and attaches one hand-recorded editorial note on Art. 334A (recorded by hand, not detected). -/
def amendment106ActualOps : List PatchOp := [
  .insertNode "art/330A" .inForce .article,
  .insertNode "art/332A" .inForce .article,
  .insertNode "art/334A" .inForce .article,
  -- Target pages: art/330/cl/2 is at printed p189 / phys p220 (cited by art/330A(2) at printed p190 / phys p221);
  -- art/332/cl/3 is at printed p190 / phys p221 (cited by art/332A(2) at printed p192 / phys p223).
  .addRef { refId := "M1", sourceProvision := "art/330A", targetProvision := "art/330/cl/2", rawText := "clause (2) of article 330", refKind := .internal, citedLevel := some .clause },
  .addRef { refId := "M2", sourceProvision := "art/332A", targetProvision := "art/332/cl/3", rawText := "clause (3) of article 332", refKind := .internal, citedLevel := some .clause },
  .addRef { refId := "M3", sourceProvision := "art/239AA", targetProvision := "art/334A", rawText := "article 334A", refKind := .internal, citedLevel := some .article },
  .addTextIssue "art/334A" "Hand-recorded editorial note (recorded by hand, not detected): marginal heading wording ('Reservation of seats for women take effect') & singular 'foregoing provision'"
]

/-- Kernel proof that the engine reports the 1 hand-recorded note (`amendment106ActualOps`
    contains 1 `addTextIssue` entry and M1–M3 lint clean); the engine detects no text slip. -/
theorem amendment106_actual_flags_1_issue :
    (lintBill (applyBill pre2023State amendment106ActualOps)).length = 1 := by
  decide

/-- Patched 106th Amendment Bill clearing the hand-recorded editorial note on Art. 334A. -/
def amendment106FixedOps : List PatchOp :=
  amendment106ActualOps ++ [
    .resolveTextIssue "art/334A"
  ]

/-- Kernel proof that clearing the hand-recorded note leaves `lintBill` returning `[]`. -/
theorem amendment106_fixed_clean :
    lintBill (applyBill pre2023State amendment106FixedOps) = [] := by
  decide

/-- Negative control: citing `art/330/cl/2` with `citedLevel := some .article` triggers `LEVEL_SLIP`. -/
example :
    (lintBill (applyBill pre2023State [
      .insertNode "art/330A" .inForce .article,
      .addRef { refId := "M1_slip", sourceProvision := "art/330A", targetProvision := "art/330/cl/2", rawText := "clause (2) of article 330", refKind := .internal, citedLevel := some .article }
    ])).any (fun f => f.code == "LEVEL_SLIP") = true := by
  decide

end IndConst.BillLint.Modern
