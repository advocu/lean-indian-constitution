/-
  IndConst/BillLint/Engine.lean
  Constitutional Amendment Bill Linter & Patch Simulator in Lean 4.
-/
import IndConst.Core.MutationHelpers
import IndConst.Core.Reference

namespace IndConst.BillLint

open IndConst IndConst.Mutation

/-- Patch operations representing clauses of a Constitution (Amendment) Bill. -/
inductive PatchOp where
  | insertNode (id : ProvisionId) (status : ProvisionStatus) (level : Level)
  | setNodeStatus (id : ProvisionId) (status : ProvisionStatus)
  | omitNode (id : ProvisionId)
  | addRef (ref : CrossRef)
  /-- Remove edges from `st.refs` whose `sourceProvision` or `targetProvision` equals `targetId`
      (exact match on both source and target, not prefix matching; deletes graph edges, not Bill text). -/
  | removeRefsFrom (sourcePrefix : ProvisionId)
  /-- Record a hand-entered editorial/text note; `lintBill` emits it verbatim and does not detect text issues. -/
  | addTextIssue (prov : ProvisionId) (detail : String)
  /-- Clear any hand-entered editorial/text note matching `prov`. -/
  | resolveTextIssue (prov : ProvisionId)
  deriving Repr, DecidableEq

/-- A lint diagnostic emitted by the Lean 4 BillLint engine. -/
structure LintFinding where
  code    : String
  source  : ProvisionId
  target  : ProvisionId
  message : String
  deriving Repr, DecidableEq

/-- Insert a node into IndexTree if absent, or update its status/level if present. -/
def upsertNode (t : IndexTree) (k : ProvisionId) (st : ProvisionStatus) (lvl : Level) : IndexTree :=
  match t with
  | .leaf => .node k st lvl .leaf .leaf
  | .node key curSt curLvl l r =>
    if k == key then .node key st lvl l r
    else if k < key then .node key curSt curLvl (upsertNode l k st lvl) r
    else .node key curSt curLvl l (upsertNode r k st lvl)

structure BillState where
  index          : IndexTree
  refs           : List CrossRef
  textIssues     : List (ProvisionId × String)
  missingTargets : List (String × ProvisionId) := []

def applyOp (st : BillState) (op : PatchOp) : BillState :=
  match op with
  | .insertNode id pSt lvl =>
    { st with index := upsertNode st.index id pSt lvl }
  | .setNodeStatus id pSt =>
    match st.index.lookup id with
    | none => { st with missingTargets := ("setNodeStatus", id) :: st.missingTargets }
    | some _ => { st with index := setStatus st.index id pSt }
  | .omitNode id =>
    match st.index.lookup id with
    | none => { st with missingTargets := ("omitNode", id) :: st.missingTargets }
    | some _ => { st with index := setStatus st.index id .omitted }
  | .addRef r =>
    { st with refs := r :: st.refs }
  | .removeRefsFrom targetId =>
    { st with refs := st.refs.filter (fun r => r.sourceProvision != targetId && r.targetProvision != targetId) }
  | .addTextIssue p msg =>
    { st with textIssues := (p, msg) :: st.textIssues }
  | .resolveTextIssue p =>
    { st with textIssues := st.textIssues.filter (fun x => x.fst != p) }

def applyBill (init : BillState) (ops : List PatchOp) : BillState :=
  ops.foldl applyOp init

/-- Run mechanical reference lint checks (`DANGLING_REF`, `INACTIVE_REF`, `LEVEL_SLIP`) over
    the post-patch Constitution state, and emit any hand-entered `st.textIssues` verbatim as
    `TEXT_OR_TEMPORAL_ISSUE`. The engine itself detects no text, grammar, punctuation, or temporal
    issues. -/
def lintBill (st : BillState) : List LintFinding :=
  let refFindings := st.refs.filterMap fun r =>
    if r.refKind != .internal then none
    else
      match st.index.lookup r.targetProvision with
      | none => some { code := "DANGLING_REF", source := r.sourceProvision, target := r.targetProvision, message := "Target provision does not exist" }
      | some (pSt, lvl) =>
        if !pSt.isActive then
          some { code := "INACTIVE_REF", source := r.sourceProvision, target := r.targetProvision, message := "Target provision is omitted, repealed, struck down, or not yet commenced" }
        else
          match r.citedLevel with
          | some expected =>
            if expected != lvl then
              some { code := "LEVEL_SLIP", source := r.sourceProvision, target := r.targetProvision, message := "Cited structural level mismatches target level" }
            else none
          | none => none
  let textFindings := st.textIssues.map fun (p, msg) =>
    { code := "TEXT_OR_TEMPORAL_ISSUE", source := p, target := p, message := msg }
  let missingFindings := st.missingTargets.map fun (opName, id) =>
    { code := "UNKNOWN_TARGET", source := id, target := id, message := opName ++ " target provision does not exist" }
  refFindings ++ textFindings ++ missingFindings

/-- Negative control: `omitNode` / `setNodeStatus` on an absent id emits `UNKNOWN_TARGET`. -/
example :
    (lintBill (applyBill { index := .leaf, refs := [], textIssues := [] } [
      .omitNode "art/999",
      .setNodeStatus "art/998" .repealed
    ])).map (fun f => f.code) = ["UNKNOWN_TARGET", "UNKNOWN_TARGET"] := by
  decide

end IndConst.BillLint
