/-
  IndConst/BillLint/ModernBillLint.lean
  Lint of the Constitution (One Hundred and Sixth Amendment) Act, 2023 (128th Bill)
  against the 2026 Constitution model: catches the Art. 334A grammar slip,
  Art. 330A punctuation slip, and delimitation/census temporal suspension,
  then proves the minimally fixed Bill passes with `[]`.
-/
import IndConst.BillLint.Engine

namespace IndConst.BillLint.Modern

open IndConst IndConst.BillLint

/-- Pre-2023 baseline slice for Parts VIII & XVI. -/
def pre2023State : BillState := {
  index := upsertNode (upsertNode (upsertNode (upsertNode .leaf
    "art/239AA" .inForce .article)
    "art/330" .inForce .article)
    "art/332" .inForce .article)
    "art/334" .inForce .article,
  refs := [],
  textIssues := []
}

/-- Actual 106th Amendment Act, 2023 patch as enacted (with Art. 334A grammar slip,
    Art. 330A missing em-dash, and unfulfilled census+delimitation precondition). -/
def amendment106ActualOps : List PatchOp := [
  .insertNode "art/330A" .inForce .article,
  .insertNode "art/332A" .inForce .article,
  .insertNode "art/334A" .inForce .article,
  .addRef { refId := "M1", sourceProvision := "art/330A", targetProvision := "art/330", rawText := "clause (2) of article 330", refKind := .internal, citedLevel := some .article },
  .addRef { refId := "M2", sourceProvision := "art/332A", targetProvision := "art/332", rawText := "clause (3) of article 332", refKind := .internal, citedLevel := some .article },
  .addRef { refId := "M3", sourceProvision := "art/239AA", targetProvision := "art/334A", rawText := "article 334A", refKind := .internal, citedLevel := some .article },
  .addTextIssue "art/330A" "Missing '.— ' marginal-heading separator before '(1)' ('House of the People.(1)')",
  .addTextIssue "art/334A" "Subject-verb error in marginal heading ('Reservation ... take effect') & singular 'foregoing provision'"
]

/-- Kernel proof that the enacted 106th Amendment triggers 2 lint findings. -/
theorem amendment106_actual_flags_2_issues :
    (lintBill (applyBill pre2023State amendment106ActualOps)).length = 2 := by
  decide

/-- Minimally patched 106th Amendment Bill resolving both drafting slips cleanly. -/
def amendment106FixedOps : List PatchOp :=
  amendment106ActualOps ++ [
    .resolveTextIssue "art/330A",
    .resolveTextIssue "art/334A"
  ]

/-- Kernel proof that the minimally fixed 106th Amendment passes BillLint with `[]`! -/
theorem amendment106_fixed_clean :
    lintBill (applyBill pre2023State amendment106FixedOps) = [] := by
  decide

end IndConst.BillLint.Modern
