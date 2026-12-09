/-
  IndConst/BillLint/HistoricalActLint.lean
  Replay of a real historical Amendment Act (Constitution (Seventh Amendment) Act, 1956)
  showing how omitting Part VII / Art. 238 & Arts. 379, 380, 382, 388, 391 without
  updating Articles 370, 372, 392, 394 immediately triggers 7 Lean BillLint errors,
  and how a minimally fixed Bill passes cleanly with `[]`.
-/
import IndConst.BillLint.Engine

namespace IndConst.BillLint.Historical

open IndConst IndConst.BillLint

/-- Pre-1956 snapshot slice where Arts. 238, 379, 380, 382, 388, 391 were still inForce,
    and Arts. 370(1), 372(3), 392(3), 394 referenced them cleanly. -/
def pre1956State : BillState := {
  index := upsertNode (upsertNode (upsertNode (upsertNode (upsertNode (upsertNode (upsertNode (upsertNode (upsertNode (upsertNode .leaf
    "art/370/cl/1" .inForce .clause)
    "art/372/cl/3" .inForce .clause)
    "art/392/cl/3" .inForce .clause)
    "art/394" .inForce .article)
    "art/238" .inForce .article)
    "art/379" .inForce .article)
    "art/380" .inForce .article)
    "art/382" .inForce .article)
    "art/388" .inForce .article)
    "art/391" .inForce .article,
  refs := [
    { refId := "R1", sourceProvision := "art/370/cl/1", targetProvision := "art/238", rawText := "article 238", refKind := .internal, citedLevel := some .article },
    { refId := "R2", sourceProvision := "art/372/cl/3", targetProvision := "art/382", rawText := "article 382", refKind := .internal, citedLevel := some .article },
    { refId := "R3", sourceProvision := "art/392/cl/3", targetProvision := "art/391", rawText := "article 391", refKind := .internal, citedLevel := some .article },
    { refId := "R4", sourceProvision := "art/394", targetProvision := "art/379", rawText := "article 379", refKind := .internal, citedLevel := some .article },
    { refId := "R5", sourceProvision := "art/394", targetProvision := "art/380", rawText := "article 380", refKind := .internal, citedLevel := some .article },
    { refId := "R6", sourceProvision := "art/394", targetProvision := "art/388", rawText := "article 388", refKind := .internal, citedLevel := some .article },
    { refId := "R7", sourceProvision := "art/394", targetProvision := "art/391", rawText := "article 391", refKind := .internal, citedLevel := some .article }
  ],
  textIssues := []
}

theorem pre1956_is_clean : lintBill pre1956State = [] := by decide

/-- Actual Seventh Amendment Act, 1956 (s. 29 & Sch.) patch: omitted those 6 Articles
    without cleaning up the 7 incoming cross-references. -/
def seventhAmendment1956ActualOps : List PatchOp := [
  .setNodeStatus "art/238" .repealed,
  .omitNode "art/379",
  .omitNode "art/380",
  .omitNode "art/382",
  .omitNode "art/388",
  .omitNode "art/391"
]

/-- Lean kernel proves the actual 1956 Amendment Act immediately produced 7 INACTIVE_REF faults! -/
theorem seventhAmendment_introduces_7_faults :
    (lintBill (applyBill pre1956State seventhAmendment1956ActualOps)).length = 7 := by
  decide

/-- Minimally fixed 1956 Bill: also cleans up the consequential dead cross-references. -/
def seventhAmendment1956FixedOps : List PatchOp :=
  seventhAmendment1956ActualOps ++ [
    .removeRefsFrom "art/238",
    .removeRefsFrom "art/379",
    .removeRefsFrom "art/380",
    .removeRefsFrom "art/382",
    .removeRefsFrom "art/388",
    .removeRefsFrom "art/391"
  ]

/-- Kernel proof that the minimally fixed 1956 Bill passes BillLint with `[]`! -/
theorem seventhAmendment_fixed_clean :
    lintBill (applyBill pre1956State seventhAmendment1956FixedOps) = [] := by
  decide

end IndConst.BillLint.Historical
