/-
  IndConst/Core/MutationHelpers.lean
  Pure O(log N) IndexTree mutation operators for the Lean kernel proof mutation harness.
-/
import IndConst.Core.IndexData
import IndConst.Core.Faults
import IndConst.Core.Rules

namespace IndConst.Mutation

/-- Flip the ProvisionStatus of key `target` inside `IndexTree` in O(log N) steps. -/
def setStatus (t : IndexTree) (target : ProvisionId) (newSt : ProvisionStatus) : IndexTree :=
  match t with
  | .leaf => .leaf
  | .node key st lvl l r =>
    if target == key then .node key newSt lvl l r
    else if target < key then .node key st lvl (setStatus l target newSt) r
    else .node key st lvl l (setStatus r target newSt)

/-- Mark a node deleted (by overriding lookup via wrapper or rebuilding local path) for drop-subdivision mutants. -/
def treeWithout (t : IndexTree) (dropped : ProvisionId) : IndexTree :=
  match t with
  | .leaf => .leaf
  | .node key st lvl l r =>
    if dropped == key then
      -- Replace status/presence: shift right/left or tag; simplest exact BST removal:
      match l, r with
      | .leaf, r => r
      | l, .leaf => l
      | l, r =>
        -- Replace with leftmost of right (or check via wrapper)
        let rec popMin : IndexTree → Option (ProvisionId × ProvisionStatus × Level × IndexTree)
          | .leaf => none
          | .node k s lv .leaf rr => some (k, s, lv, rr)
          | .node k s lv ll rr =>
            match popMin ll with
            | none => none
            | some (mk, ms, mlv, ll') => some (mk, ms, mlv, .node k s lv ll' rr)
        match popMin r with
        | some (mk, ms, mlv, r') => .node mk ms mlv l r'
        | none => l
    else if dropped < key then .node key st lvl (treeWithout l dropped) r
    else .node key st lvl l (treeWithout r dropped)

end IndConst.Mutation
