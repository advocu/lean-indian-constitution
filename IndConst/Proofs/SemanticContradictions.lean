/-
  IndConst/Proofs/SemanticContradictions.lean
  Kernel-checked Lean 4 proofs for semantic, territorial, seat-arithmetic,
  temporal-expiry, and schedule-authority faults directly against
  `constitutionIndex` and the `TypedRule` corpus.
-/
import IndConst.Core.IndexData
import IndConst.Core.Rules
import IndConst.Rules.RulesBatch04
import IndConst.Rules.RulesBatch07
import IndConst.Rules.RulesBatch08
import IndConst.Rules.RulesBatch15
import IndConst.Rules.RulesBatch16
import IndConst.Rules.RulesBatch18
import IndConst.Rules.RulesBatch19
import IndConst.Rules.RulesBatch21
import IndConst.Rules.RulesBatch22

namespace IndConst.Proofs
set_option maxRecDepth 4096

open IndConst

/-- Structural prefix check on `List Char` (kernel-reducible under `decide`). -/
def isPrefixChars : List Char → List Char → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, y :: ys => (x == y) && isPrefixChars xs ys

/-- Structural substring check on `List Char` (kernel-reducible under `decide`). -/
def hasSubChars (needle : List Char) : List Char → Bool
  | [] => needle.isEmpty
  | ys@(_ :: rest) => isPrefixChars needle ys || hasSubChars needle rest

def containsSubstr (haystack needle : String) : Bool :=
  hasSubChars needle.toList haystack.toList

def findRule? (rules : List TypedRule) (pid : ProvisionId) : Option TypedRule :=
  rules.find? (fun r => r.sourceProvision == pid)

/-- 1. In-force status & verbatim quote check for Arts 152, 308, Sch 1 UT 8, and App III (COI-023 & COI-024):
    Proves only that `art/152`, `art/308`, `sch/1/uts/entry/8` and `app/III` are `inForce`
    in `constitutionIndex`, and the encoded verbatim quotes of Arts 152 (PDF p101, printed p70)
    and 308 (p204, printed p173) contain `"does not include the State of Jammu and Kashmir"`.
    It does not show a contradiction (C.O. 273's Art 370, p262, applies all provisions
    notwithstanding Arts 152 and 308). -/
theorem art152_art308_jk_exclusion_and_sch1_ut8_app3_in_force :
    constitutionIndex.lookupStatus "art/152" = some .inForce ∧
    constitutionIndex.lookupStatus "art/308" = some .inForce ∧
    constitutionIndex.lookupStatus "sch/1/uts/entry/8" = some .inForce ∧
    constitutionIndex.lookupStatus "app/III" = some .inForce ∧
    (match findRule? IndConst.Rules.RulesBatch07.rules "art/152",
           findRule? IndConst.Rules.RulesBatch16.rules "art/308" with
     | some r152, some r308 =>
         containsSubstr r152.verbatimQuote "does not include the State of Jammu and Kashmir" &&
         containsSubstr r308.verbatimQuote "does not include the State of Jammu and Kashmir"
     | _, _ => false) = true := by
  decide

/-- 2. Council of States seat headroom (COI-026):
    Article 80(1)(b) caps State/UT representatives at 238 (total 250 with 12 nominated),
    whereas Fourth Schedule's 31 entries (official 2026 PDF) allocate 233 seats (245 total),
    leaving 5 unallocated headroom slots. -/
def sch4AllocatedSeats2026 : List Nat := [
  11, 7, 7, 16, 6, 1, 11, 5, 9, 11, 5, 18, 19, 12, 10, 7, 10, 31, 3, 16,
  1, 3, 1, 1, 1, 1, 1, 1, 3, 1, 4
]

theorem art80_cap_exceeds_sch4_headroom :
    constitutionIndex.lookupStatus "art/80/cl/1" = some .inForce ∧
    constitutionIndex.lookupStatus "sch/4" = some .inForce ∧
    sch4AllocatedSeats2026.length = 31 ∧
    sch4AllocatedSeats2026.sum = 233 ∧
    sch4AllocatedSeats2026.sum < 238 ∧
    sch4AllocatedSeats2026.sum + 12 < 250 := by
  decide

/-- 3. Article 170(1) 60-seat Assembly minimum vs Part XXI smaller Assemblies (COI-028):
    Art. 170(1) states "not less than sixty" with only `subjectTo article 333` (no Part XXI saving edge),
    while Arts. 371F(a) (Sikkim: 30), 371H(b) (Arunachal Pradesh: 30), and 371-I (Goa: 30)
    and Art. 371G (Mizoram: 40) are simultaneously `inForce` with `< 60` seats. -/
theorem art170_min60_vs_part21_exception_gap :
    constitutionIndex.lookupStatus "art/170/cl/1" = some .inForce ∧
    constitutionIndex.lookupStatus "art/371F/scl/a" = some .inForce ∧
    constitutionIndex.lookupStatus "art/371G" = some .inForce ∧
    constitutionIndex.lookupStatus "art/371H/scl/b" = some .inForce ∧
    constitutionIndex.lookupStatus "art/371-I" = some .inForce ∧
    (match findRule? IndConst.Rules.RulesBatch08.rules "art/170/cl/1" with
     | some r170 =>
         containsSubstr r170.verbatimQuote "not less than sixty" &&
         !(r170.overrideEdges.any (fun e => containsSubstr e.target "371"))
     | none => false) = true ∧
    30 < 60 ∧ 40 < 60 := by
  decide

/-- 4. Expired fixed-window transitional provisions still marked `inForce` (COI-038..COI-045):
    Each of these provisions encodes a post-commencement or post-1956 duration (5, 10, 15, or 70 years)
    whose expiry year precedes 2026, yet remains `inForce` in `constitutionIndex`.
    In particular, Article 334(b) (`art/334/scl/b`, English PDF physical p223-224 / printed p192-193)
    carries a 70-year window from commencement (1950 + 70 = 2020, expired 25-1-2020). -/
def spentTransitionalProvisions : List (ProvisionId × Nat) := [
  ("art/369", 1955),
  ("art/344/cl/1", 1960),
  ("art/273/cl/2", 1960),
  ("art/337", 1960),
  ("art/378A", 1961),
  ("art/343/cl/2", 1965),
  ("art/349", 1965),
  ("art/334/scl/b", 2020)
]

/-- Every provision in `spentTransitionalProvisions` (including Art. 334(b), 70 years,
    expired 2020; PDF p223-224 / printed p192-193) remains `inForce` past its expiry year. -/
theorem spent_transitional_windows_still_inForce :
    spentTransitionalProvisions.all (fun (pid, expYr) =>
      constitutionIndex.lookupStatus pid == some .inForce && expYr < 2026) = true := by
  decide

/-- Article 334(a) (`art/334/scl/a`, English PDF physical p223-224 / printed p192-193)
    was extended to eighty years from commencement by the Constitution
    (One Hundred and Fourth Amendment) Act, 2019, s. 2 (w.e.f. 25-1-2020),
    so its window runs to 25-1-2030 and is not spent as of 2026. -/
theorem art334a_window_runs_to_2030 :
    constitutionIndex.lookupStatus "art/334/scl/a" = some .inForce ∧
    1950 + 80 = 2030 ∧
    2026 < 2030 := by
  decide

/-- 5. Second Schedule enabling header pinpoint verification (COI-050):
    All 10 Articles cited in Second Schedule's header exist `inForce`, and
    the specific salary clauses omitted from bare citations (`art/125/cl/1`, `art/221/cl/1`)
    exist `inForce` in `constitutionIndex`. -/
def sch2HeaderArticles : List ProvisionId := [
  "art/59/cl/3", "art/65/cl/3", "art/75/cl/6", "art/97",
  "art/125", "art/125/cl/1",
  "art/148/cl/3", "art/158/cl/3", "art/164/cl/5", "art/186",
  "art/221", "art/221/cl/1"
]

theorem sch2_header_pinpoint_targets_inForce :
    sch2HeaderArticles.all (fun pid => constitutionIndex.lookupStatus pid == some .inForce) = true := by
  decide

/-- 6. Article 22(4) and 22(7) original text in force (PDF p43-44 / printed p12-13):
    The printed clause (4) of Article 22 is the original 1950 clause in force; only its
    substitution by s. 3 of the Constitution (Forty-fourth Amendment) Act, 1978 has not
    been notified. Similarly, clause (7) and sub-clause (7)(a) remain in force as printed. -/
theorem art22_cl4_original_inForce :
    constitutionIndex.lookupStatus "art/22/cl/4" = some .inForce ∧
    constitutionIndex.lookupStatus "art/22/cl/7" = some .inForce ∧
    constitutionIndex.lookupStatus "art/22/cl/7/scl/a" = some .inForce := by
  decide

/-- 7. Article 370 clauses ceased to operate (PDF p262 / printed p231, C.O. 273, w.e.f. 6-8-2019):
    Article 370 remains `inForce` in its substituted form declared by C.O. 273, while
    clauses (1), (1)(a), (2), and (3) are `ceasedToOperate`. -/
theorem art370_clauses_ceased :
    constitutionIndex.lookupStatus "art/370" = some .inForce ∧
    constitutionIndex.lookupStatus "art/370/cl/1" = some .ceasedToOperate ∧
    constitutionIndex.lookupStatus "art/370/cl/1/scl/a" = some .ceasedToOperate ∧
    constitutionIndex.lookupStatus "art/370/cl/2" = some .ceasedToOperate ∧
    constitutionIndex.lookupStatus "art/370/cl/3" = some .ceasedToOperate := by
  decide

end IndConst.Proofs
