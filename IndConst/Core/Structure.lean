/-
  IndConst/Core/Structure.lean
  Canonical ProvisionNode representation and balanced BST index for O(log N)
  kernel-checked lookups across all constitutional nodes.
-/
import IndConst.Core.Types

namespace IndConst

/-- A structural node in the Constitution of India AST. -/
structure ProvisionNode where
  id          : ProvisionId
  level       : Level
  parentId    : Option ProvisionId
  designation : String
  title       : String
  status      : ProvisionStatus
  partId      : Option String := none
  provenance  : Provenance := { originKind := .original1950 }
  deriving Repr, DecidableEq, BEq, Inhabited

/-- Pre-balanced Binary Search Tree over ProvisionId for fast kernel reduction. -/
inductive IndexTree where
  | leaf : IndexTree
  | node (key : ProvisionId) (status : ProvisionStatus) (level : Level)
         (left : IndexTree) (right : IndexTree) : IndexTree
  deriving Repr, DecidableEq, BEq, Inhabited

/-- Lookup (status, level) in the balanced IndexTree in O(log N) steps. -/
def IndexTree.lookup (t : IndexTree) (k : ProvisionId) : Option (ProvisionStatus × Level) :=
  match t with
  | .leaf => none
  | .node key st lvl l r =>
    if k == key then some (st, lvl)
    else if k < key then l.lookup k
    else r.lookup k

def IndexTree.contains (t : IndexTree) (k : ProvisionId) : Bool :=
  (t.lookup k).isSome

def IndexTree.lookupStatus (t : IndexTree) (k : ProvisionId) : Option ProvisionStatus :=
  (t.lookup k).map Prod.fst

def IndexTree.lookupLevel (t : IndexTree) (k : ProvisionId) : Option Level :=
  (t.lookup k).map Prod.snd

def IndexTree.isActive (t : IndexTree) (k : ProvisionId) : Bool :=
  match t.lookupStatus k with
  | some .inForce => true
  | _ => false

def IndexTree.size : IndexTree → Nat
  | .leaf => 0
  | .node _ _ _ l r => 1 + l.size + r.size

/-- Build a balanced IndexTree from a sorted array/list of (key, status, level). -/
def buildBalancedTreeFuel : Nat → List (ProvisionId × ProvisionStatus × Level) → IndexTree
  | 0, _ => .leaf
  | _, [] => .leaf
  | fuel + 1, xs =>
    let mid := xs.length / 2
    let left := xs.take mid
    let rest := xs.drop mid
    match rest with
    | [] => .leaf
    | (k, st, lvl) :: right =>
      .node k st lvl (buildBalancedTreeFuel fuel left) (buildBalancedTreeFuel fuel right)

def mkIndexTree (xs : List (ProvisionId × ProvisionStatus × Level)) : IndexTree :=
  buildBalancedTreeFuel (xs.length + 1) xs

end IndConst
