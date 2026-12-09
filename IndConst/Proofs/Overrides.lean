/-
  IndConst/Proofs/Overrides.lean
  Formal Non-Obstante / Subject-To Precedence Graph proofs and Zombie Text proofs.
-/
import IndConst.Core.IndexData
import IndConst.Core.Faults
import IndConst.Core.Rules

namespace IndConst.Proofs

/-- Bare-text override edges: (source, kind, targetScope). -/
structure BareOverride where
  src   : ProvisionId
  kind  : OverrideKind
  scope : String
  deriving Repr, DecidableEq

/-- Provisions asserting "Notwithstanding anything in this Constitution". -/
def constitutionWideNonObstanteProvisions : List ProvisionId := [
  "art/35", "art/243M", "art/243-O", "art/243ZC", "art/243ZG",
  "art/244A", "art/258", "art/258A", "art/262", "art/329",
  "art/353", "art/360", "art/363", "art/363A", "art/364",
  "art/368/cl/1", "art/369", "art/370", "art/371", "art/371A",
  "art/371B", "art/371C", "art/371F", "art/371G", "art/371H", "art/371-I"
]

/-- Every member of `constitutionWideNonObstanteProvisions` exists in `constitutionIndex`. -/
theorem nonObstante_provisions_exist :
    constitutionWideNonObstanteProvisions.all (fun p => constitutionIndex.contains p) = true := by
  decide

/-- A mutual override pair exists whenever `a` and `b` are distinct nodes both in
    `constitutionWideNonObstanteProvisions` (each claiming supremacy over the whole Constitution). -/
def hasMutualNonObstanteCycle (a b : ProvisionId) : Bool :=
  a != b &&
  constitutionWideNonObstanteProvisions.contains a &&
  constitutionWideNonObstanteProvisions.contains b

/-- Kernel proof that mutual constitution-wide non-obstante cycles exist in bare text
    (e.g., art/368/cl/1 vs art/329, preventing a strict partial order without judicial doctrine). -/
theorem mutual_nonObstante_cycle_exists :
    hasMutualNonObstanteCycle "art/368/cl/1" "art/329" = true := by
  decide

/-- Kernel proofs verifying printed Zombie Text nodes (judicially invalidated yet printed). -/
theorem zombie_art31C_invalidated :
    constitutionIndex.lookupStatus "art/31C/proviso/1" = some .judiciallyStruckDown := by
  decide

theorem zombie_njac_invalidated :
    constitutionIndex.lookupStatus "art/124A" = some .judiciallyStruckDown ∧
    constitutionIndex.lookupStatus "art/124B" = some .judiciallyStruckDown ∧
    constitutionIndex.lookupStatus "art/124C" = some .judiciallyStruckDown := by
  decide

theorem zombie_tribunals_invalidated :
    constitutionIndex.lookupStatus "art/323A/cl/2/scl/d" = some .judiciallyStruckDown ∧
    constitutionIndex.lookupStatus "art/323B/cl/3/scl/d" = some .judiciallyStruckDown := by
  decide

theorem zombie_sch10_para7_invalidated :
    constitutionIndex.lookupStatus "sch/10/para/7" = some .judiciallyStruckDown := by
  decide

end IndConst.Proofs
