# Formal Verification of the Constitution of India in Lean 4

*A mechanically checked structural and logical audit of the Constitution of India—converting its September 2026 official English text into typed Lean 4 values, checking cross-references, grading 50 cataloged entries under independent audit tiers (1 T1, 22 T2, 10 T3, 4 T4, 13 Withdrawn), and rejecting 182 distinct, non-vacuous checker-input mutants (of 240 runs).*

---

## Executive Summary

Constitutional drafting is software engineering in natural language—except when an amendment leaves behind a dangling pointer, an uncommenced clause, or a silent contradiction, no compiler refuses to build. Over seventy-six years and **106 Constitutional Amendments**, the **Constitution of India** has grown from 395 Articles and 8 Schedules into **506 Article entries** (including alphanumeric insertions and omitted/repealed tombstones), **26 Parts**, **23 Chapters**, **12 Schedules** (**704 Schedule units**), and **3 Appendices**.

We converted the **official English text of the Constitution of India (as on 10th September, 2026, Legislative Department, Ministry of Law and Justice)** into **3,135 canonical typed nodes** and **1,761 `TypedRule`s** inside **Lean 4 (`v4.33.0`)**, with **268** `theorem` declarations under `IndConst/` and **zero `sorry` placeholders**—no custom axioms; only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`); Classical.choice is used by 171 of 268 theorem declarations under IndConst/ (computed by tools/compute_metrics.py --axioms, 10 Dec 2026).

### Headline Verification Metrics

| Metric | Verified Result |
| :--- | :--- |
| Corpus Structure (`references_and_nodes.json`) | Preamble, 26 Parts, 23 Chapters, 506 Articles, 877 Clauses, 670 Sub-clauses, 177 Provisos, 38 Explanations, 12 Schedules / 704 schedule units (`scheduleEntry` 641, `schedulePara` 54, `scheduleForm` 8, `scheduleSection` 4, minus 3 Seventh Schedule List containers), 3 Appendices |
| Canonical Lean 4 `ProvisionNode`s | **3,135** (indexed in `IndConst.constitutionIndex`, balanced BST) |
| Official Footnotes Parsed | **783** bottom-of-page provenance notes |
| Extracted Cross-References | **1,260** (**725** internal, **338** self/relative, **114** historical baselines, **83** typed `ExternalStatuteRef`) |
| Lean Valid Refs & Proved Ref-Graph Faults | **705** valid internal refs in `AllValidRefs` (**1,240** total valid refs); **16** proved reference-graph faults in `ProvedFaults.lean` (13 `inactiveRef`, 2 `levelSlip`, 1 `missingSubdivision`) |
| Typed Semantic Rules (`TypedRule`) | **1,761** across 36 sharded Lean modules (**310** override edges) |
| PDF Quote Check (`quote_audit_report.json`) | **1,435 of 1,761** strict verbatim (`L0`); **318** words-in-order (`L2`: 60, `L3`: 184, `L4`: 74); **7** short whole-unit entries; **1** quote flagged unverifiable (`R-1013`, art 367(4), stars only); **1,760** total matched; **0** `not_found` (scoped to the source node's own text window in the PDF, with a counted page-span fallback; seeded controls—100 one-word deletions, 55 adjacent splices—all fail to match) |
| Cataloged Entries (Independent Audit) | **50** total (**37** active T1–T4: **1** T1, **22** T2, **10** T3, **4** T4; **13** Withdrawn) |
| Audit Tier Breakdown | **1** `T1 — statement proved in Lean matches the claim` (`COI-025`), **22** `T2 — proved over the encoded data; claim rests on a reading`, **10** `T3 — official note or judicial record`, **4** `T4 — model-based reading`, **13** `Withdrawn` |
| Severity Breakdown | **16** Substantive / Loophole, **22** Structural, **12** Slip |
| Adversarial Pass 2 Refuted Candidates | **14** false alarms disproved and archived in `rejected_candidates_audit.json` |
| Checker-Input Mutation Check | **182** distinct, non-vacuous checker-input mutants (of **240** runs) all rejected; these test that the checker functions reject altered inputs, not the corpus data or the generated Lean (run of 10 Dec 2026 05:08 IST, 2 workers, 78 s); **32 / 32** controls passed; **32 / 32** neutral edits passed |
| Clean-Room Fault Re-Check Agreement | **16 / 16** exact match with `IndConst/Proofs/ProvedFaults.lean` |
| Lean `theorem` Declarations | **268** under `IndConst/` (`zero_sorry_no_custom_axioms`: true) |

---

## 1. Methodology: Strict Single-Instrument Scope & Four-Tier Evidence

Inspired by formal-verification-of-law work such as Lexifina's *lean-us-law*, this study was architected natively for Indian parliamentary drafting conventions (`Part`, `Chapter`, `Article`, `Clause`, `Sub-clause`, `Item`, `Proviso`, `Explanation`, `Schedule`, `Entry`, `Appendix`).

1. **Strict Single-Instrument Boundary:** Only the Constitution of India is verified. Citations to external statutes (e.g., *Government of India Act, 1935*; *Indian Independence Act, 1947*; *General Clauses Act, 1897*; *States Reorganisation Act, 1956*; *Representation of the People Act*) are explicitly typed as `ExternalStatuteRef` so they are never miscounted as internal dangling pointers.
2. **Forensic PDF Separation:** Official Legislative Department pocket editions interleave bracketed amendment insertions (`1[...]`) and numbered footnotes on the same page. Using PyMuPDF visual-row clustering (preventing right-column superscript footnote markers from reordering left-column text on the same baseline) and horizontal-rule geometry (`sources/official/constitution_of_india_2026_en.pdf`), our extractor separated operative wording from **783** bottom-of-page footnotes with **zero** footnote leakage into operative Article text (Hindi text not examined; English edition only).
3. **India-Specific Five-State Lifecycle (`ProvisionStatus`):** Every node in Lean 4 carries one of five states: `inForce`, `omitted`, `repealed`, `notYetCommenced`, or `judiciallyStruckDown`.
4. **Independent Audit Tiers & Adversarial Pass 2:** Every cataloged entry is graded under the independent audit tiers: `T1 — statement proved in Lean matches the claim`, `T2 — proved over the encoded data; claim rests on a reading`, `T3 — official note or judicial record`, `T4 — model-based reading`, or `Withdrawn`. Any Pass 1 candidate resolved by a proviso, Explanation, Art. 366/367 definition, preceding single-clause antecedent, or `ExternalStatuteRef` filter is archived in `rejected_candidates_audit.json` (14 refuted candidates).

---

## 2. Highlighted Findings Across All Five Error Classes

### A. Semantic & Bare-Text Loopholes (`15` Confirmed Faults)

- **Printed "Zombie Text" Struck Down by the Supreme Court (`COI-018`–`COI-022`):**
  The official September 2026 text still prints unconstitutional text verbatim in operative Articles:

| Provision(s) | Struck Down By | Year | Residual Printed Text in 2026 PDF | Lean Kernel Proof |
| :--- | :--- | :---: | :--- | :--- |
| `art/31C` (expansion & conclusive bar) | *Kesavananda Bharati* / *Minerva Mills* | 1973 / 1980 | `"all or any of the principles laid down in Part IV"` & `"no law ... shall be called in question"` (body keeps text; footnotes 4 and 6 printed at p. 18 / PDF p. 49) | `IndConst.Proofs.art31C_struck_words_still_printed` |
| `arts. 124A–124C` & `124, 127, 128, 217, 222, 224, 224A, 231` | *SCAORA v. Union of India* | 2015 | Complete NJAC machinery printed verbatim in operative text | `IndConst.Proofs.zombie_njac_invalidated` |
| `art/323A(2)(d)` & `art/323B(3)(d)` | *L. Chandra Kumar v. Union of India* | 1997 | Purports to exclude High Court Arts. 226/227 writ jurisdiction | `IndConst.Proofs.zombie_tribunals_invalidated` |
| `sch/10/para/7` | *Kihoto Hollohan v. Zachillhu* | 1992 | `"no court shall have any jurisdiction"` (marked `*7.` with empty footnote block on p. 379) | `IndConst.Proofs.zombie_sch10_para7_invalidated` |
| `part/IXB` (`arts. 243ZH–243ZT` State co-ops) | *Union of India v. Rajendra N. Shah* | 2021 | State co-operative rules printed with no 2021 invalidation note | `T3 — official note or judicial record` |

- **Conflicting Definitions of `"State"` (`COI-023`, `COI-024`, `T2`):** Both `art/152` and `art/308` remain `inForce` defining `"State"` as *excluding* `"the State of Jammu and Kashmir"` — the exclusion is still printed in Arts 152/308; obsolete and overridden by C.O. 273, not a contradiction (`IndConst.Proofs.art152_art308_jk_exclusion_and_sch1_ut8_app3_in_force`).
- **Unsatisfiable Numeric Bound in Article 171(1) (`COI-025`, `T1`):** A State Legislative Council `"shall not exceed one-third"` of the Assembly and `"shall in no case be less than forty"`—proved in Lean 4 (`IndConst.Proofs.art171_threshold_unsatisfiable_lt_120`) to be mathematically impossible for any State Assembly with fewer than `120` members. Restated against the encoded text at 3b4cca7: both the phrase-to-number mapping (`one-third` -> `3`, `forty` -> `40`) and the shape of the inequality (`c * denom <= a` and `floor <= c`, `a < 120`) are written by hand, and `art171_threshold_unsatisfiable_from_text` proves nothing about the Constitution unless paired with `art171_text_params` (which shows the verbatim text of `R-0384`, official English PDF p109, printed p78, yields `3` and `40`).
- **Withdrawn Semantic Entries (`COI-026`, `COI-027`, `COI-028`, `COI-029`):** Graded `Withdrawn` in the independent audit (not counted as defects).

### B. Broken & Inactive Cross-References

Live Articles pointing into omitted or struck-down targets (with `COI-007`, `COI-008`, `COI-010` graded `Withdrawn` in the independent audit):
- **`art/370/cl/1` → `art/238` (`COI-010`, `Withdrawn`):** Part VII / `art/238` was omitted in 1956 by the 7th Amendment; `art/370` ceased to operate under C.O. 273 (2019) except the new text.
- **`art/372/cl/3` → `art/382` & `art/382/cl/1` (`COI-011`, `COI-012`, `T2`):** omitted in 1956 (`fault_F_0011_holds`, `fault_F_0012_holds`).
- **`art/392/cl/3` → `art/391` (`COI-013`, `T2`)** and **`art/394` → `art/379, 380, 388, 391` (`COI-014`–`COI-017`, `T2`):** all omitted in 1956 (`fault_F_0013_holds`–`fault_F_0017_holds`).
- **`art/323B/cl/2` → `art/329A` (`COI-009`, `T2`):** omitted by the 44th Amendment, 1978 (`fault_F_0009_holds`).
- **`art/124/cl/2`, `art/217/cl/1`, `art/222/cl/1` → `art/124A` (`COI-003`–`COI-005`, `T2`):** NJAC struck down in 2015 (`fault_F_0003_holds`–`fault_F_0005_holds`).

### C. Textual Slips at Amendment Seams (`5` Confirmed Faults)

- **`art/243ZH(b)` (`COI-033`, 97th Amendment, 2011):** `"to which the direction and control of the management of the affairs of a society is entrusted to;"`—a doubled preposition `"to"` (Hindi text not examined; English edition only).
- **`art/335` Proviso (`COI-034`, 82nd Amendment, 2000):** `"shall prevent in making of any provision ... for reservation in matters or promotion"`—two English drafting slips (`"prevent in making of"` and `"matters or promotion"` for `"of"`; Hindi text not examined; English edition only).
- **`art/334A` & `art/330A` (`COI-035`–`COI-037`, 106th Amendment, 2023):** Marginal heading `"Reservation of seats for women take effect."` (subject-verb error / missing `"to"`), singular `"foregoing provision of this Part"` for multiple Articles, hyphen-minus instead of em-dash in `art/330A` (`"People.- (1)"` on p. 221 / printed p. 190 where the edition uses `".—"`), and garbled 2026 PDF footnotes on pp. 223–224 (`"(date yet (w.e.f. 16-4-2026). to be notified)."`).

### D. Temporal Deadlines & Uncommenced Limbo

- **`art/22/cl/4` (`COI-002`, `Withdrawn`):** Graded `Withdrawn` in the independent audit (the original Art. 22(4) is in force; only its substitution by s. 3 of the 44th Amendment Act, 1978 is unnotified).
- **Dead-Letter Representation (`art/334(b)` → `art/331` & `art/333`, `COI-038`, `T2`):** Anglo-Indian nomination ceased on 25 January 2020, yet `art/81(1)` and `art/170(1)` remain explicitly `"Subject to the provisions of article 331/333"`.
- **Spent 1950–1965 Windows (`COI-039`–`COI-045`, `T2`):** `art/369` (1955), `art/273`, `art/337`, `art/344` (1960), `art/378A` (1961), `art/343(2)` & `art/349` (1965)—encoded as `inForce` in `IndConst` (`IndConst.Proofs.spent_transitional_windows_still_inForce`).

### E. Designation & Structural Level Slips

- **`sch/7/list/II/entry/51` (`COI-047`, `T4`):** cites `"sub-paragraph (b) of this entry"` inside a List Entry.
- **TOC vs. Body Hyphenation Split (`COI-049`, `T2`):** `243-I`, `243-O`, `243Z-I`, `243Z-O`, `371-I` are hyphenated in the TOC but unhyphenated (`243I`, `243O`, `243ZI`, `243ZO`, `371I`) in operative body headings.
- **Withdrawn Designation Entries (`COI-001`, `COI-006`, `COI-046`, `COI-048`, `COI-050`):** Graded `Withdrawn` in the independent audit (not counted as defects).

---

## 3. Six Constitutional State Machines & Formal Loopholes (`IndConst/Proofs/Loopholes.lean`)

1. **Article 368 Self-Amendment (`art368_self_amendment_reachable`):** Bare Art. 368 permits amending Art. 368 itself with 2/3 parliamentary majority and 1/2 State ratification; external judicial Basic Structure doctrine (*Kesavananda Bharati*) supplies the missing non-amendability boundary.
2. **Money Bill Certification Finality (`art110_money_bill_bypasses_rajya_sabha`):** Speaker certification under Art. 110(3) is declared `"final"` and forces bicameral passage after 14 days even when Rajya Sabha withholds consent.
3. **Ordinance Re-Promulgation Loop (`art123_ordinance_repromulgation_unbounded`):** In the bare text of Arts. 123 and 213, consecutive re-promulgations across prorogations face no numeric cap `n` (constrained externally by *D.C. Wadhwa* and *Krishna Kumar Singh*).
4. **Emergency Matrix (`art359_protects_art20_art21`):** Formalizes the post-44th Amendment safeguard preventing Presidential suspension of Arts. 20 and 21 under Art. 359(1).
5. **Tenth Schedule Delay & Merger Threshold (`sch10_speaker_delay_unbounded`, `sch10_merger_two_thirds_boundary`):** Speaker adjudication under Para 6(1) has no constitutional day ceiling in the bare text, while Para 4(2) `qualifiesAsMerger` holds at `7/10` (`>= 2/3`) and fails at `6/10`.
6. **Governor Pocket Veto (`art200_pocket_veto_unbounded`):** Art. 200 specifies no numeric day limit for pending State Bills in the bare text (`governorExceededBareTextDeadline (.pending days) = false` for all `days`).

---

## 4. Highlights from the 12-Module Mechanical Suite (`mechanical_tests.json`)

- **Checker-Input Mutations (M1):** **182** distinct, non-vacuous checker-input mutants (of **240** runs) across all 4 mutation classes all rejected; these test that the checker functions reject altered inputs, not the corpus data or the generated Lean (run of 10 Dec 2026 05:08 IST, 2 workers, 78 s); **32 / 32** controls and **32 / 32** neutral edits passed.
- **Cross-Reference Graph & SCCs (M7):** `509` nodes, `396` edges, **17 strongly connected components** (largest SCC: **19** interconnected salary/oath/disqualification nodes linking Arts. `59, 65, 75, 97, 99, 102, 124, 125, 148, 158, 164, 186, 188, 191, 219, 221` with Schedules `2, 3, 10`). Longest non-cyclic dependency chain (**9 hops**): `art/394 -> art/366 -> art/352 -> art/102 -> art/1 -> art/13 -> art/246A -> art/246 -> art/371E`.
- **Orphan & Dead-Letter Separation (M8):** `290` `inForce` Articles have zero incoming citations—`269` standalone substantive grants/institutions vs. `21` transitional/dead-letter provisions.
- **Constitutional Duty Holders (M9):** Across `35` typed actors, the **President** holds the highest total rule count (**185** rules: `72` mandatory duties, `39` discretionary powers, `36` prohibitions), followed by **Parliament** (**156** rules: `38` duties, `38` powers, `29` prohibitions), **Supreme Court** (**90**), **State** (**85**), and **Governor** (**64**).
- **Duty vs. Prohibition Clashes (M10):** Identifies **4 unconditional bare-text clashes/tensions** (`art/170(1)` vs. `371F–I`, `art/171(1)` numeric impossibility, Arts. `323A(2)(d)/323B(3)(d)/Sch.10 Para 7` vs. `art/226`, and Part IXB vs. `art/368(2)`) alongside **4 conditional override pairs** (`art/368` vs. `13(2)`, `art/31B` vs. `13(2)`, `art/358` vs. `19(1)`, `art/109` vs. `107`).
- **Chronological Passed Deadlines (M11) & Defunct Designations (M12):** Tracks **14** chronological expired/uncommenced windows (`1955`–`2020` + 48-year uncommenced Art. 22(4)) and **10** defunct categories still appearing in operative text (`Dominion of India` in 16 Articles, `Part A/B/C State` in 5, `Federal Court` in 6, `Privy Council / His Majesty` in 5, `Ruler of an Indian State` in 4, `Rajpramukh` in `arts. 255, 361`).

---

## 5. Amendment Hygiene & `BillLint` (demonstrations on hand-built slices)

Scoring all **106 Constitutional Amendments** (excluding `Withdrawn` entries) reveals that **"reorganisation and omnibus" amendments** generate the highest downstream structural debt: the **7th Amendment Act, 1956** accounts for **10** residual defects (leaving dead pointers to omitted `art/379`, `art/380`, `art/382`, `art/388`, `art/391` and obsolete J&K exclusions in `art/152`/`art/308`, score `0/100`), followed by the **99th Amendment Act, 2014** (`4` defects, score `0/100`), **42nd Amendment Act, 1976** (`2` defects, score `50/100`), **97th Amendment Act, 2011** (`2` defects, score `67/100`), **52nd Amendment Act, 1985** (`2` defects, score `75/100`), **106th Amendment Act, 2023** (`3` defects, score `76/100`), and the **44th Amendment Act, 1978** (`1` defect, score `85/100`).

Our Lean 4 amendment simulator (`IndConst/BillLint/`) demonstrates both retrospective and modern linting:
1. **`HistoricalActLint.lean`:** On a hand-built 10-node slice with 7 hand-entered references modelled on the 7th Amendment Act, 1956, the engine computes **7 `INACTIVE_REF` findings** (`seventhAmendment_introduces_7_faults`); 4 of the 7 references come from Art. 394 and are commencement references; the fixed toy Bill deletes reference edges, not Bill text (`seventhAmendment_fixed_clean`).
2. **`ModernBillLint.lean`:** On a hand-built 4-node slice for the 106th Amendment Act, 2023, the reference ops lint clean and the engine reports **1 finding**, an editorial note on the Art. 334A heading that was recorded by hand, not detected (`amendment106_actual_flags_1_issue`); the 330A anomaly (hyphen-minus `"People.-"` where the edition prints an em-dash elsewhere, p221/190) is real and is recorded in `COI-036`; it is not among the `BillLint` findings because the engine detects no text issues and only one hand-recorded note (334A) is kept.

---

## 6. Verification Rigor & Limitations

Every structural claim above is backed by `tools/build-all.sh` (Lean 4.33.0, **268** `theorem` declarations, zero `sorry`), **182 distinct, non-vacuous checker-input mutants (of 240 runs) all rejected** (testing that the checker functions reject altered inputs, not the corpus data or the generated Lean; run of 10 Dec 2026 05:08 IST, 2 workers, 78 s; `tests/mutation_harness.py`), PDF quote audit in `tests/audit_quotes.py` (**1,435 of 1,761** strict verbatim `L0`, **318** words-in-order `L2`–`L4` [`L2`: 60, `L3`: 184, `L4`: 74], **7** short whole-unit entries, **1** quote flagged unverifiable [`R-1013`, art 367(4), stars only], **1,760** matched, **0** `not_found`, scoped to the source node's own text window in the PDF, with a counted page-span fallback, with all seeded controls—100 one-word deletions and 55 adjacent splices—failing to match), **16/16 clean-room fault agreement** (`tests/recheck_faults.py`), and `tests/validate_bundle.py`.

**Limitations:** Formal verification proves consistency against the typed structural and state-machine model encoded in Lean 4—it does not adjudicate open questions of substantive constitutional interpretation (such as Basic Structure boundaries or the pending 7-judge reference on Art. 110 Money Bills), which remain the province of the Supreme Court of India and Parliament.
