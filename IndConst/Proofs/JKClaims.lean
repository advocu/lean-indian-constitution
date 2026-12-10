/-
  IndConst/Proofs/JKClaims.lean
  Low-memory kernel-checked Lean 4 proofs for COI-023 and COI-024:
  - Claim 1: Arts. 152 and 308 are in force and their verbatim quotes contain
    "does not include the State of Jammu and Kashmir".
  - Claim 2: All 28 in-force First Schedule States entries (Sch01 + RulesBatch22)
    do not name "Jammu and Kashmir", while First Schedule UT entry 8 does.
  - Claim 3: Appendix III (C.O. 273) and Art. 370 are in force and R-1766 states
    that all provisions apply notwithstanding Art. 152 or Art. 308 (stated effect only).
-/
import IndConst.Core.IndexData
import IndConst.Core.Rules
import IndConst.Parts.Part21
import IndConst.Schedules.Sch01
import IndConst.Appendices.Appendices
import IndConst.Rules.RulesBatch07
import IndConst.Rules.RulesBatch16
import IndConst.Rules.RulesBatch22
import IndConst.Rules.RulesBatch35

namespace IndConst.Proofs
set_option maxRecDepth 4096

open IndConst

private def jkPrefixBytes : List UInt8 → List UInt8 → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, y :: ys => (x == y) && jkPrefixBytes xs ys

private def jkHasSubBytes (needle : List UInt8) : List UInt8 → Bool
  | [] => needle.isEmpty
  | ys@(_ :: rest) => jkPrefixBytes needle ys || jkHasSubBytes needle rest

private def jkContainsSubstr (haystack needle : String) : Bool :=
  jkHasSubBytes needle.toUTF8.data.toList haystack.toUTF8.data.toList

private theorem r0341_quote_eq :
    (IndConst.Rules.RulesBatch07.rules.find? (fun r => r.ruleId == "R-0341")).map
      (fun r => (r.sourceProvision, r.verbatimQuote)) =
      some ("art/152", "152. Definition.—In this Part, unless the context otherwise requires, the expression “State” does not include the State of Jammu and Kashmir.") := by
  rfl

private theorem r0793_quote_eq :
    (IndConst.Rules.RulesBatch16.rules.find? (fun r => r.ruleId == "R-0793")).map
      (fun r => (r.sourceProvision, r.verbatimQuote)) =
      some ("art/308", "308. Interpretation.—In this Part, unless the context otherwise requires, the expression “State” does not include the State of Jammu and Kashmir.") := by
  rfl

/-- Claim 1 (COI-023 / COI-024):
    Articles 152 (English PDF physical p101 / printed p70) and 308 (physical p204 / printed p173)
    are `inForce` in `constitutionIndex`, and their encoded `TypedRule` verbatim quotes (`R-0341`, `R-0793`)
    contain `"does not include the State of Jammu and Kashmir"`. -/
theorem jk_art152_art308_in_force_and_exclude_jk :
    constitutionIndex.lookupStatus "art/152" = some .inForce ∧
    constitutionIndex.lookupStatus "art/308" = some .inForce ∧
    (match (IndConst.Rules.RulesBatch07.rules.find? (fun r => r.ruleId == "R-0341")).map
             (fun r => (r.sourceProvision, r.verbatimQuote)),
           (IndConst.Rules.RulesBatch16.rules.find? (fun r => r.ruleId == "R-0793")).map
             (fun r => (r.sourceProvision, r.verbatimQuote)) with
     | some (p152, q152), some (p308, q308) =>
         p152 == "art/152" &&
         p308 == "art/308" &&
         jkContainsSubstr q152 "does not include the State of Jammu and Kashmir" &&
         jkContainsSubstr q308 "does not include the State of Jammu and Kashmir"
     | _, _ => false) = true := by
  refine ⟨by rfl, by rfl, ?_⟩
  rw [r0341_quote_eq, r0793_quote_eq]
  decide

private def isSch1StatesEntry (n : ProvisionNode) : Bool :=
  jkPrefixBytes "sch/1/states/entry/".toUTF8.data.toList n.id.toUTF8.data.toList

private def sch1RuleFor? (pid : ProvisionId) : Option TypedRule :=
  IndConst.Rules.RulesBatch22.rules.find? (fun r => r.sourceProvision == pid)

private def sch1EntryTextNoJK (n : ProvisionNode) : Bool :=
  !(jkContainsSubstr n.title "Jammu and Kashmir") &&
  match sch1RuleFor? n.id with
  | some r => !(jkContainsSubstr r.verbatimQuote "Jammu and Kashmir")
  | none => false

private def sch1NodeOk (n : ProvisionNode) : Bool :=
  if isSch1StatesEntry n && (n.status == .inForce) then
    sch1EntryTextNoJK n
  else true

private theorem all_drop_of_head_tail {α : Type} {p : α → Bool} {xs : List α} {i : Nat}
    (hhead : (xs.drop i).head?.map p = some true)
    (htail : (xs.drop (i + 1)).all p = true) :
    (xs.drop i).all p = true := by
  cases h : xs.drop i with
  | nil => simp [h] at hhead
  | cons y ys =>
    have hy : p y = true := by simpa [h] using hhead
    have hys : ys = xs.drop (i + 1) := by
      rw [← List.tail_drop, h]; rfl
    rw [List.all_cons, hy, hys, htail]; rfl

private theorem sch1_head_ok_step (i : Nat) (n : ProvisionNode) (r : TypedRule)
    (hn : (IndConst.Schedules.Sch01.nodes.drop i).head? = some n)
    (h1 : isSch1StatesEntry n = true)
    (h2 : n.status = .inForce)
    (h3 : jkContainsSubstr n.title "Jammu and Kashmir" = false)
    (h4 : sch1RuleFor? n.id = some r)
    (h5 : jkContainsSubstr r.verbatimQuote "Jammu and Kashmir" = false) :
    (IndConst.Schedules.Sch01.nodes.drop i).head?.map sch1NodeOk = some true := by
  rw [hn]
  simp [sch1NodeOk, sch1EntryTextNoJK, h1, h2, h3, h4, h5]

private theorem sch1_head_ok_0 : (IndConst.Schedules.Sch01.nodes.drop 0).head?.map sch1NodeOk = some true := by rfl
private theorem sch1_head_ok_1 : (IndConst.Schedules.Sch01.nodes.drop 1).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 1 (IndConst.Schedules.Sch01.nodes[1]!) (IndConst.Rules.RulesBatch22.rules[11]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_2 : (IndConst.Schedules.Sch01.nodes.drop 2).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 2 (IndConst.Schedules.Sch01.nodes[2]!) (IndConst.Rules.RulesBatch22.rules[12]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_3 : (IndConst.Schedules.Sch01.nodes.drop 3).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 3 (IndConst.Schedules.Sch01.nodes[3]!) (IndConst.Rules.RulesBatch22.rules[13]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_4 : (IndConst.Schedules.Sch01.nodes.drop 4).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 4 (IndConst.Schedules.Sch01.nodes[4]!) (IndConst.Rules.RulesBatch22.rules[14]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_5 : (IndConst.Schedules.Sch01.nodes.drop 5).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 5 (IndConst.Schedules.Sch01.nodes[5]!) (IndConst.Rules.RulesBatch22.rules[15]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_6 : (IndConst.Schedules.Sch01.nodes.drop 6).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 6 (IndConst.Schedules.Sch01.nodes[6]!) (IndConst.Rules.RulesBatch22.rules[16]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_7 : (IndConst.Schedules.Sch01.nodes.drop 7).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 7 (IndConst.Schedules.Sch01.nodes[7]!) (IndConst.Rules.RulesBatch22.rules[17]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_8 : (IndConst.Schedules.Sch01.nodes.drop 8).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 8 (IndConst.Schedules.Sch01.nodes[8]!) (IndConst.Rules.RulesBatch22.rules[18]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_9 : (IndConst.Schedules.Sch01.nodes.drop 9).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 9 (IndConst.Schedules.Sch01.nodes[9]!) (IndConst.Rules.RulesBatch22.rules[19]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_10 : (IndConst.Schedules.Sch01.nodes.drop 10).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 10 (IndConst.Schedules.Sch01.nodes[10]!) (IndConst.Rules.RulesBatch22.rules[20]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_11 : (IndConst.Schedules.Sch01.nodes.drop 11).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 11 (IndConst.Schedules.Sch01.nodes[11]!) (IndConst.Rules.RulesBatch22.rules[21]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_12 : (IndConst.Schedules.Sch01.nodes.drop 12).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 12 (IndConst.Schedules.Sch01.nodes[12]!) (IndConst.Rules.RulesBatch22.rules[22]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_13 : (IndConst.Schedules.Sch01.nodes.drop 13).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 13 (IndConst.Schedules.Sch01.nodes[13]!) (IndConst.Rules.RulesBatch22.rules[23]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_14 : (IndConst.Schedules.Sch01.nodes.drop 14).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 14 (IndConst.Schedules.Sch01.nodes[14]!) (IndConst.Rules.RulesBatch22.rules[24]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_15 : (IndConst.Schedules.Sch01.nodes.drop 15).head?.map sch1NodeOk = some true := by rfl
private theorem sch1_head_ok_16 : (IndConst.Schedules.Sch01.nodes.drop 16).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 16 (IndConst.Schedules.Sch01.nodes[16]!) (IndConst.Rules.RulesBatch22.rules[25]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_17 : (IndConst.Schedules.Sch01.nodes.drop 17).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 17 (IndConst.Schedules.Sch01.nodes[17]!) (IndConst.Rules.RulesBatch22.rules[26]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_18 : (IndConst.Schedules.Sch01.nodes.drop 18).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 18 (IndConst.Schedules.Sch01.nodes[18]!) (IndConst.Rules.RulesBatch22.rules[27]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_19 : (IndConst.Schedules.Sch01.nodes.drop 19).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 19 (IndConst.Schedules.Sch01.nodes[19]!) (IndConst.Rules.RulesBatch22.rules[28]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_20 : (IndConst.Schedules.Sch01.nodes.drop 20).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 20 (IndConst.Schedules.Sch01.nodes[20]!) (IndConst.Rules.RulesBatch22.rules[29]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_21 : (IndConst.Schedules.Sch01.nodes.drop 21).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 21 (IndConst.Schedules.Sch01.nodes[21]!) (IndConst.Rules.RulesBatch22.rules[30]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_22 : (IndConst.Schedules.Sch01.nodes.drop 22).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 22 (IndConst.Schedules.Sch01.nodes[22]!) (IndConst.Rules.RulesBatch22.rules[31]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_23 : (IndConst.Schedules.Sch01.nodes.drop 23).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 23 (IndConst.Schedules.Sch01.nodes[23]!) (IndConst.Rules.RulesBatch22.rules[32]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_24 : (IndConst.Schedules.Sch01.nodes.drop 24).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 24 (IndConst.Schedules.Sch01.nodes[24]!) (IndConst.Rules.RulesBatch22.rules[33]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_25 : (IndConst.Schedules.Sch01.nodes.drop 25).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 25 (IndConst.Schedules.Sch01.nodes[25]!) (IndConst.Rules.RulesBatch22.rules[34]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_26 : (IndConst.Schedules.Sch01.nodes.drop 26).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 26 (IndConst.Schedules.Sch01.nodes[26]!) (IndConst.Rules.RulesBatch22.rules[35]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_27 : (IndConst.Schedules.Sch01.nodes.drop 27).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 27 (IndConst.Schedules.Sch01.nodes[27]!) (IndConst.Rules.RulesBatch22.rules[36]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_28 : (IndConst.Schedules.Sch01.nodes.drop 28).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 28 (IndConst.Schedules.Sch01.nodes[28]!) (IndConst.Rules.RulesBatch22.rules[37]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_head_ok_29 : (IndConst.Schedules.Sch01.nodes.drop 29).head?.map sch1NodeOk = some true :=
  sch1_head_ok_step 29 (IndConst.Schedules.Sch01.nodes[29]!) (IndConst.Rules.RulesBatch22.rules[38]!) rfl (by decide) rfl (by decide) rfl (by decide)
private theorem sch1_ok_30 : (IndConst.Schedules.Sch01.nodes.drop 30).all sch1NodeOk = true := by rfl

private theorem jk_sch1_in_force_states_no_jk :
    IndConst.Schedules.Sch01.nodes.all sch1NodeOk = true := by
  have h29 := all_drop_of_head_tail sch1_head_ok_29 sch1_ok_30
  have h28 := all_drop_of_head_tail sch1_head_ok_28 h29
  have h27 := all_drop_of_head_tail sch1_head_ok_27 h28
  have h26 := all_drop_of_head_tail sch1_head_ok_26 h27
  have h25 := all_drop_of_head_tail sch1_head_ok_25 h26
  have h24 := all_drop_of_head_tail sch1_head_ok_24 h25
  have h23 := all_drop_of_head_tail sch1_head_ok_23 h24
  have h22 := all_drop_of_head_tail sch1_head_ok_22 h23
  have h21 := all_drop_of_head_tail sch1_head_ok_21 h22
  have h20 := all_drop_of_head_tail sch1_head_ok_20 h21
  have h19 := all_drop_of_head_tail sch1_head_ok_19 h20
  have h18 := all_drop_of_head_tail sch1_head_ok_18 h19
  have h17 := all_drop_of_head_tail sch1_head_ok_17 h18
  have h16 := all_drop_of_head_tail sch1_head_ok_16 h17
  have h15 := all_drop_of_head_tail sch1_head_ok_15 h16
  have h14 := all_drop_of_head_tail sch1_head_ok_14 h15
  have h13 := all_drop_of_head_tail sch1_head_ok_13 h14
  have h12 := all_drop_of_head_tail sch1_head_ok_12 h13
  have h11 := all_drop_of_head_tail sch1_head_ok_11 h12
  have h10 := all_drop_of_head_tail sch1_head_ok_10 h11
  have h9 := all_drop_of_head_tail sch1_head_ok_9 h10
  have h8 := all_drop_of_head_tail sch1_head_ok_8 h9
  have h7 := all_drop_of_head_tail sch1_head_ok_7 h8
  have h6 := all_drop_of_head_tail sch1_head_ok_6 h7
  have h5 := all_drop_of_head_tail sch1_head_ok_5 h6
  have h4 := all_drop_of_head_tail sch1_head_ok_4 h5
  have h3 := all_drop_of_head_tail sch1_head_ok_3 h4
  have h2 := all_drop_of_head_tail sch1_head_ok_2 h3
  have h1 := all_drop_of_head_tail sch1_head_ok_1 h2
  have h0 := all_drop_of_head_tail sch1_head_ok_0 h1
  simpa using h0

private def jkSch1InForceStatesCount : Nat :=
  (IndConst.Schedules.Sch01.nodes.filter (fun n =>
    isSch1StatesEntry n && (n.status == .inForce))).length

private theorem filter_len_drop_true {α : Type} {p : α → Bool} {xs : List α} {i : Nat} {x : α}
    (hx : (xs.drop i).head? = some x) (hp : p x = true) :
    ((xs.drop i).filter p).length = ((xs.drop (i + 1)).filter p).length + 1 := by
  cases h : xs.drop i with
  | nil => simp [h] at hx
  | cons y ys =>
    have hxy : y = x := by simpa [h] using hx
    have hys : ys = xs.drop (i + 1) := by rw [← List.tail_drop, h]; rfl
    subst hxy; rw [List.filter_cons_of_pos hp, List.length_cons, hys]

private theorem filter_len_drop_false {α : Type} {p : α → Bool} {xs : List α} {i : Nat} {x : α}
    (hx : (xs.drop i).head? = some x) (hp : p x = false) :
    ((xs.drop i).filter p).length = ((xs.drop (i + 1)).filter p).length := by
  cases h : xs.drop i with
  | nil => simp [h] at hx
  | cons y ys =>
    have hxy : y = x := by simpa [h] using hx
    have hys : ys = xs.drop (i + 1) := by rw [← List.tail_drop, h]; rfl
    subst hxy; rw [List.filter_cons_of_neg (by simp [hp]), hys]

/-- Sanity check for Claim 2: `jkSch1InForceStatesNoJK` covers all 28 in-force States entries
    in the First Schedule (English PDF physical p284–291 / printed p253–260, entries 1–28 after
    renumbering under the Jammu and Kashmir Reorganisation Act, 2019). -/
theorem sch1_inforce_states_count_eq_28 :
    jkSch1InForceStatesCount = 28 := by
  dsimp [jkSch1InForceStatesCount]
  change ((IndConst.Schedules.Sch01.nodes.drop 0).filter _).length = 28
  rw [filter_len_drop_false (i := 0) rfl (by decide)]
  rw [filter_len_drop_true (i := 1) rfl (by decide)]
  rw [filter_len_drop_true (i := 2) rfl (by decide)]
  rw [filter_len_drop_true (i := 3) rfl (by decide)]
  rw [filter_len_drop_true (i := 4) rfl (by decide)]
  rw [filter_len_drop_true (i := 5) rfl (by decide)]
  rw [filter_len_drop_true (i := 6) rfl (by decide)]
  rw [filter_len_drop_true (i := 7) rfl (by decide)]
  rw [filter_len_drop_true (i := 8) rfl (by decide)]
  rw [filter_len_drop_true (i := 9) rfl (by decide)]
  rw [filter_len_drop_true (i := 10) rfl (by decide)]
  rw [filter_len_drop_true (i := 11) rfl (by decide)]
  rw [filter_len_drop_true (i := 12) rfl (by decide)]
  rw [filter_len_drop_true (i := 13) rfl (by decide)]
  rw [filter_len_drop_true (i := 14) rfl (by decide)]
  rw [filter_len_drop_false (i := 15) rfl rfl]
  rw [filter_len_drop_true (i := 16) rfl (by decide)]
  rw [filter_len_drop_true (i := 17) rfl (by decide)]
  rw [filter_len_drop_true (i := 18) rfl (by decide)]
  rw [filter_len_drop_true (i := 19) rfl (by decide)]
  rw [filter_len_drop_true (i := 20) rfl (by decide)]
  rw [filter_len_drop_true (i := 21) rfl (by decide)]
  rw [filter_len_drop_true (i := 22) rfl (by decide)]
  rw [filter_len_drop_true (i := 23) rfl (by decide)]
  rw [filter_len_drop_true (i := 24) rfl (by decide)]
  rw [filter_len_drop_true (i := 25) rfl (by decide)]
  rw [filter_len_drop_true (i := 26) rfl (by decide)]
  rw [filter_len_drop_true (i := 27) rfl (by decide)]
  rw [filter_len_drop_true (i := 28) rfl (by decide)]
  rw [filter_len_drop_true (i := 29) rfl (by decide)]
  have h30 : ((IndConst.Schedules.Sch01.nodes.drop 30).filter (fun n => isSch1StatesEntry n && (n.status == .inForce))).length = 0 := by decide
  rw [h30]

/-- Claim 2 (COI-023 / COI-024):
    Every `inForce` First Schedule States entry in `IndConst.Schedules.Sch01.nodes` (entries 1–28,
    PDF physical p284–291 / printed p253–260) has a matching rule in `RulesBatch22` and does not
    name `"Jammu and Kashmir"` in either its `title` or its printed `verbatimQuote` text. -/
theorem sch1_inforce_states_entries_do_not_name_jk :
    ∀ n ∈ IndConst.Schedules.Sch01.nodes,
      isSch1StatesEntry n = true →
      n.status = .inForce →
      jkContainsSubstr n.title "Jammu and Kashmir" = false ∧
      ∃ r, sch1RuleFor? n.id = some r ∧
        jkContainsSubstr r.verbatimQuote "Jammu and Kashmir" = false := by
  intro n hn hState hInForce
  have hAll := List.all_eq_true.mp jk_sch1_in_force_states_no_jk n hn
  have hCond : (isSch1StatesEntry n && (n.status == .inForce)) = true := by
    rw [hState, hInForce]
    rfl
  dsimp [sch1NodeOk] at hAll
  rw [if_pos hCond] at hAll
  dsimp [sch1EntryTextNoJK] at hAll
  cases hMatch : sch1RuleFor? n.id with
  | none =>
    rw [hMatch] at hAll
    simp at hAll
  | some r =>
    rw [hMatch] at hAll
    simp at hAll
    exact ⟨hAll.1, r, rfl, hAll.2⟩

private theorem r1109_quote_eq :
    (IndConst.Rules.RulesBatch22.rules.find? (fun r => r.ruleId == "R-1109")).map
      (fun r => (r.sourceProvision, r.verbatimQuote)) =
      some ("sch/1/uts/entry/8", "[8. Jammu and Kashmir The territories specified in section 4 of the Jammu and Kashmir Reorganisation Act, 2019.") := by
  rfl

/-- Companion check for Claim 2: First Schedule Union Territories entry 8 (`sch/1/uts/entry/8`,
    English PDF physical p293 / printed p262) is `inForce` in `constitutionIndex` and its
    encoded rule `R-1109` begins with `"[8. Jammu and Kashmir"`. -/
theorem sch1_ut8_in_force_and_names_jk :
    constitutionIndex.lookupStatus "sch/1/uts/entry/8" = some .inForce ∧
    (match (IndConst.Rules.RulesBatch22.rules.find? (fun r => r.ruleId == "R-1109")).map
             (fun r => (r.sourceProvision, r.verbatimQuote)) with
     | some (pid, q) =>
         pid == "sch/1/uts/entry/8" &&
         jkPrefixBytes "[8. Jammu and Kashmir".toUTF8.data.toList q.toUTF8.data.toList
     | none => false) = true := by
  refine ⟨by rfl, ?_⟩
  rw [r1109_quote_eq]
  rfl

private theorem r1765_source_eq :
    ∃ q, (IndConst.Rules.RulesBatch35.rules.find? (fun r => r.ruleId == "R-1765")).map
      (fun r => (r.sourceProvision, r.verbatimQuote)) = some ("app/III", q) :=
  ⟨_, rfl⟩

private theorem r1766_quote_eq :
    (IndConst.Rules.RulesBatch35.rules.find? (fun r => r.ruleId == "R-1766")).map
      (fun r => (r.sourceProvision, r.verbatimQuote)) =
      some ("art/370", "370. All provisions of this Constitution, as amended from time to time, without any modifications or exceptions, shall apply to the State of Jammu and Kashmir notwithstanding anything contrary contained in article 152 or article 308 or any other article of this Constitution or any other provision of the Constitution of") := by
  rfl

private theorem app3_and_art370_nodes_co273 :
    (match IndConst.Appendices.nodes.find? (fun n => n.id == "app/III"),
           IndConst.Parts.Part21.nodes.find? (fun n => n.id == "art/370") with
     | some nApp3, some n370 =>
         nApp3.status == .inForce &&
         nApp3.provenance.amendingSection == "C.O. 273" &&
         n370.status == .inForce &&
         n370.provenance.amendingSection == "C.O. 273"
     | _, _ => false) = true := by
  rfl

/-- Claim 3 (COI-023 / COI-024):
    Appendix III / C.O. 273 (English PDF physical p402 / printed p371) and Art. 370
    (physical p262 / printed p231) are `inForce` in `constitutionIndex`. C.O. 273's operative
    words state that the President, on the recommendation of Parliament, "is pleased to declare
    that, as from the 6th August, 2019, all clauses of the said article 370 shall cease to be
    operative except the following which shall read as under", namely that all provisions of
    the Constitution, as amended from time to time, without any modifications or exceptions,
    "shall apply to the State of Jammu and Kashmir notwithstanding anything contrary contained
    in article 152 or article 308 ...". `R-1766` (`art/370`) encodes this quoted text.
    Claims only what the text states. -/
theorem app3_co273_in_force_and_art370_text_applies_all_provisions_notwithstanding_152_308 :
    constitutionIndex.lookupStatus "app/III" = some .inForce ∧
    constitutionIndex.lookupStatus "art/370" = some .inForce ∧
    (match IndConst.Appendices.nodes.find? (fun n => n.id == "app/III"),
           IndConst.Parts.Part21.nodes.find? (fun n => n.id == "art/370") with
     | some nApp3, some n370 =>
         nApp3.status == .inForce &&
         nApp3.provenance.amendingSection == "C.O. 273" &&
         n370.status == .inForce &&
         n370.provenance.amendingSection == "C.O. 273"
     | _, _ => false) = true ∧
    (match (IndConst.Rules.RulesBatch35.rules.find? (fun r => r.ruleId == "R-1765")).map
             (fun r => (r.sourceProvision, r.verbatimQuote)),
           (IndConst.Rules.RulesBatch35.rules.find? (fun r => r.ruleId == "R-1766")).map
             (fun r => (r.sourceProvision, r.verbatimQuote)) with
     | some (p1765, _), some (p1766, q1766) =>
         p1765 == "app/III" &&
         p1766 == "art/370" &&
         jkContainsSubstr q1766 "notwithstanding anything contrary contained in article 152 or article 308"
     | _, _ => false) = true := by
  refine ⟨by rfl, by rfl, app3_and_art370_nodes_co273, ?_⟩
  rcases r1765_source_eq with ⟨_, h1765⟩
  rw [h1765, r1766_quote_eq]
  dsimp only
  decide

/-
  Theorems for reviewer `#print axioms` verification:
  1. IndConst.Proofs.jk_art152_art308_in_force_and_exclude_jk
  2. IndConst.Proofs.sch1_inforce_states_count_eq_28
  3. IndConst.Proofs.sch1_inforce_states_entries_do_not_name_jk
  4. IndConst.Proofs.sch1_ut8_in_force_and_names_jk
  5. IndConst.Proofs.app3_co273_in_force_and_art370_text_applies_all_provisions_notwithstanding_152_308
-/

end IndConst.Proofs
