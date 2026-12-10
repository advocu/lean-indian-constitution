/-
  IndConst/Proofs/Overrides.lean
  Formal Non-Obstante / Subject-To Precedence Graph proofs and Zombie Text proofs.
-/
import IndConst.Core.IndexData
import IndConst.Core.Faults
import IndConst.Core.Rules
import IndConst.Rules.RulesBatch02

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

set_option maxRecDepth 20000 in
/-- Art. 31C and its proviso are both `inForce` (the proviso was NOT struck down),
    while the struck 42nd Amendment span remains printed in `R-0077.verbatimQuote` (`rules[26]!`):
    - Span (i) `"all or any of the principles laid down in Part IV"` — struck down in
      *Minerva Mills Ltd. v. Union of India*, AIR 1980 SC 1789 (PDF p49 / printed p18, fn 4).
    - Span (ii) `"and no law containing a declaration that it is for giving effect to such
      policy shall be called in question in any court on the ground that it does not give
      effect to such policy"`, *Kesavananda Bharati v. State of Kerala*, AIR 1973 SC 1461
      (PDF p49 / printed p18, fn 6), is NOT in the encoded quote because `verbatimQuote` is
      truncated at 320 characters, so this theorem does not claim it. -/
theorem art31C_struck_words_still_printed :
    constitutionIndex.lookupStatus "art/31C" = some .inForce ∧
    constitutionIndex.lookupStatus "art/31C/proviso/1" = some .inForce ∧
    (IndConst.Rules.RulesBatch02.rules[26]!).ruleId = "R-0077" ∧
    (IndConst.Rules.RulesBatch02.rules[26]!).sourceProvision = "art/31C" ∧
    (IndConst.Rules.RulesBatch02.rules[26]!).verbatimQuote =
      "31C. Saving of laws giving effect to certain directive principles.— Notwithstanding anything contained in article 13, no law giving effect to the policy of the State towards securing " ++
      "all or any of the principles laid down in Part IV" ++
      " shall be deemed to be void on the ground that it is inconsistent with, or takes away or" :=
  ⟨by decide, by decide, by rfl, by rfl, by rfl⟩

/-- Encoded status lookup for Arts. 124A–124C in `constitutionIndex`.
    Status `.judiciallyStruckDown` is derived in `pipeline/parse_constitution_ast.py`
    from footnote 2 on printed p. 58–59 / physical p. 89–90:
    "Ins. by the Constitution (Ninety-ninth Amendment) Act, 2014, s. 3 (w.e.f. 13-4-2015).
    This amendment has been struck down by the Supreme Court in the case of Supreme Court
    Advocates-on-Record Association and another vs. Union of India in its judgment dated
    16-10-2015, AIR 2016 SC 117." -/
theorem njac_status_is_struckDown :
    constitutionIndex.lookupStatus "art/124A" = some .judiciallyStruckDown ∧
    constitutionIndex.lookupStatus "art/124B" = some .judiciallyStruckDown ∧
    constitutionIndex.lookupStatus "art/124C" = some .judiciallyStruckDown := by
  decide

/-- Encoded status lookup for Arts. 323A(2)(d) and 323B(3)(d) in `constitutionIndex`.
    OPEN: Status `.judiciallyStruckDown` is hand-listed in `JUDICIALLY_STRUCK_DOWN_SUBDIVS`
    (`pipeline/parse_constitution_ast.py`). The official PDF has no judicial invalidation note
    on printed p. 183–185 / physical p. 214–216: printed p. 183 / physical p. 214 has only
    fn 1 ("Ins. by the Constitution (Forty-second Amendment) Act, 1976, s. 46 (w.e.f. 3-1-1977).")
    and printed p. 184–185 / physical p. 215–216 have only 75th Amendment footnotes. -/
theorem tribunals_status_is_struckDown :
    constitutionIndex.lookupStatus "art/323A/cl/2/scl/d" = some .judiciallyStruckDown ∧
    constitutionIndex.lookupStatus "art/323B/cl/3/scl/d" = some .judiciallyStruckDown := by
  decide

/-- Encoded status lookup for Tenth Schedule para 7 in `constitutionIndex`.
    Status `.judiciallyStruckDown` is derived in `pipeline/parse_constitution_ast.py`
    from the `*` footnote on printed p. 348 / physical p. 379:
    "* Paragraph 7 declared invalid for want of ratification in accordance with the proviso
    to clause (2) of article 368 as per majority opinion in Kihoto Hollohon Vs. Zachilhu
    and Others A.I.R. 1993 SC 412." -/
theorem sch10_para7_status_is_struckDown :
    constitutionIndex.lookupStatus "sch/10/para/7" = some .judiciallyStruckDown := by
  decide

end IndConst.Proofs
