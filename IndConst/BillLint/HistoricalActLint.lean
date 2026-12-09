/-
  IndConst/BillLint/HistoricalActLint.lean
  Demonstration on a hand-built toy slice of 10 nodes and 7 hand-entered references
  modeled on the Constitution (Seventh Amendment) Act, 1956 (which omitted Part VII /
  Art. 238 and Arts. 379, 380, 382, 388, 391). The engine computes 7 `INACTIVE_REF`
  findings over that slice; it is not a replay of the whole 1956 Constitution.
  The 4 refs from `art/394` are commencement references (Art. 394 lists articles that
  came into force at once), not operative dangling references. The fixed Bill deletes
  reference edges via `removeRefsFrom`, not Bill text.
-/
import IndConst.BillLint.Engine

namespace IndConst.BillLint.Historical

open IndConst IndConst.BillLint

/-- Hand-built 10-node, 7-reference toy slice where Arts. 238, 379, 380, 382, 388, 391
    are marked `.inForce` and Arts. 370(1), 372(3), 392(3), and 394 hold hand-entered
    references to them (the 4 `art/394` refs are commencement references). -/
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

/-- Seventh Amendment Act, 1956 (s. 29 & Sch.) patch over the 10-node slice: omits those
    6 Articles without removing the 7 hand-entered references. -/
def seventhAmendment1956ActualOps : List PatchOp := [
  .omitNode "art/238",
  .omitNode "art/379",
  .omitNode "art/380",
  .omitNode "art/382",
  .omitNode "art/388",
  .omitNode "art/391"
]

/-- Lean kernel proves the engine computes 7 `INACTIVE_REF` findings over the 10-node slice. -/
theorem seventhAmendment_introduces_7_faults :
    (lintBill (applyBill pre1956State seventhAmendment1956ActualOps)).length = 7 := by
  decide

/-- Fixed 1956 toy Bill: deletes the reference edges (not Bill text) via `removeRefsFrom`,
    matching source or target `ProvisionId`. -/
def seventhAmendment1956FixedOps : List PatchOp :=
  seventhAmendment1956ActualOps ++ [
    .removeRefsFrom "art/238",
    .removeRefsFrom "art/379",
    .removeRefsFrom "art/380",
    .removeRefsFrom "art/382",
    .removeRefsFrom "art/388",
    .removeRefsFrom "art/391"
  ]

/-- Kernel proof that the fixed toy Bill passes `lintBill` with `[]`. -/
theorem seventhAmendment_fixed_clean :
    lintBill (applyBill pre1956State seventhAmendment1956FixedOps) = [] := by
  decide

end IndConst.BillLint.Historical
