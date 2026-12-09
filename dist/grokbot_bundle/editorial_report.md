# Formal Verification of the Constitution of India in Lean 4

*An exhaustive, mechanically checked structural and logical audit of the world's longest written constitution—converting 100% of its September 2026 official text into typed Lean 4 values, proving valid cross-references, proving 35 of 50 confirmed faults directly in the Lean 4 kernel, and rejecting 240/240 proof mutations.*

---

## Executive Summary

Constitutional drafting is software engineering in natural language—except when an amendment leaves behind a dangling pointer, an uncommenced clause, or a silent contradiction, no compiler refuses to build. Over seventy-six years and **106 Constitutional Amendments**, the **Constitution of India** has grown from 395 Articles and 8 Schedules into **506 Article entries** (including alphanumeric insertions and omitted/repealed tombstones), **26 Parts**, **22 Chapters**, **12 Schedules** (**703 Schedule units**), and **3 Appendices**.

We converted **100% of the official English text of the Constitution of India (as on 10th September, 2026, Legislative Department, Ministry of Law and Justice)** into **3,109 canonical typed nodes** and **1,765 `TypedRule`s** inside **Lean 4 (`v4.33.0`)**, compiled across **96 Lake build jobs** with **zero `sorry` placeholders and zero unchecked axioms**.

### Headline Verification Metrics

| Metric | Verified Result |
| :--- | :--- |
| Official Corpus Coverage | **100%** (Preamble, 26 Parts, 22 Chapters, 506 Articles, 856 Clauses, 667 Sub-clauses, 177 Provisos, 38 Explanations, 12 Schedules / 703 units, 3 Appendices) |
| Canonical Lean 4 `ProvisionNode`s | **3,109** (indexed in `IndConst.constitutionIndex`, balanced BST) |
| Official Footnotes Parsed | **780** unique bottom-of-page provenance notes separated with **0** leaks |
| Extracted Cross-References | **1,188** (**757** internal, **322** self/relative, **87** historical baselines, **22** typed `ExternalStatuteRef`) |
| Typed Semantic Rules (`TypedRule`) | **1,765** across 36 sharded Lean modules (**320** override edges) |
| Verbatim Quote Fidelity Audit | **100.0%** (**1,765 / 1,765** exact substring matches against the official 2026 PDF) |
| Confirmed Constitutional Faults | **50** (**15** Semantic, **14** Reference, **9** Temporal, **7** Designation, **5** Textual) |
| Lean 4 Kernel-Proved Faults | **35 / 50** (Tier 1 kernel proofs across `ProvedFaults`, `Overrides`, `Loopholes`, `SemanticContradictions`) |
| Severity Breakdown | **16** Substantive / Loophole, **22** Structural, **12** Slip |
| Adversarial Pass 2 Refuted Candidates | **14** false alarms disproved and archived in `rejected_candidates_audit.json` |
| Proof Mutation Kill Rate | **100.0%** (**240 / 240** mutants rejected in **19.39s**; **32 / 32** controls passed; **32 / 32** neutral edits passed) |
| Clean-Room Fault Re-Check Agreement | **100.0%** (**17 / 17** exact match with `IndConst/Proofs/ProvedFaults.lean`) |

---

## 1. Methodology: Strict Single-Instrument Scope & Four-Tier Evidence

Inspired by formal-verification-of-law work such as Lexifina's *lean-us-law*, this study was architected natively for Indian parliamentary drafting conventions (`Part`, `Chapter`, `Article`, `Clause`, `Sub-clause`, `Item`, `Proviso`, `Explanation`, `Schedule`, `Entry`, `Appendix`).

1. **Strict Single-Instrument Boundary:** Only the Constitution of India is verified. Citations to external statutes (e.g., *Government of India Act, 1935*; *Indian Independence Act, 1947*; *General Clauses Act, 1897*; *States Reorganisation Act, 1956*; *Representation of the People Act*) are explicitly typed as `ExternalStatuteRef` so they are never miscounted as internal dangling pointers.
2. **Forensic PDF Separation:** Official Legislative Department pocket editions interleave bracketed amendment insertions (`1[...]`) and numbered footnotes on the same page. Using PyMuPDF visual-row clustering (preventing right-column superscript footnote markers from reordering left-column text on the same baseline) and horizontal-rule geometry (`sources/official/constitution_of_india_2026_en.pdf`), our extractor separated operative wording from **780** bottom-of-page footnotes with **zero** footnote leakage into operative Article text, and cross-checked high-severity defects against the **2026 Diglot Hindi-English edition** (`Article 394A`).
3. **India-Specific Five-State Lifecycle (`ProvisionStatus`):** Every node in Lean 4 carries one of five states: `inForce`, `omitted`, `repealed`, `notYetCommenced`, or `judiciallyStruckDown`.
4. **Four-Tier Evidence & Adversarial Pass 2:** Every finding is tagged Tier 1 (Lean 4 kernel theorem), Tier 2 (deterministic AST/rule check), Tier 3 (official Gazette/judicial record), or Tier 4 (adversarial two-pass reading). Any Pass 1 candidate resolved by a proviso, Explanation, Art. 366/367 definition, preceding single-clause antecedent, or `ExternalStatuteRef` filter is archived in `rejected_candidates_audit.json` (14 refuted candidates).

---

## 2. Highlighted Findings Across All Five Error Classes

### A. Semantic & Bare-Text Loopholes (`15` Confirmed Faults)

- **Printed "Zombie Text" Struck Down by the Supreme Court (`COI-018`–`COI-022`):**
  The official September 2026 text still prints unconstitutional text verbatim in operative Articles:

| Provision(s) | Struck Down By | Year | Residual Printed Text in 2026 PDF | Lean Kernel Proof |
| :--- | :--- | :---: | :--- | :--- |
| `art/31C` (expansion & conclusive bar) | *Kesavananda Bharati* / *Minerva Mills* | 1973 / 1980 | `"all or any of the principles laid down in Part IV"` & `"no law ... shall be called in question"` | `IndConst.Proofs.art31C_struck_words_still_printed` |
| `arts. 124A–124C` & `124, 127, 128, 217, 222, 224, 224A, 231` | *SCAORA v. Union of India* | 2015 | Complete NJAC machinery printed verbatim in operative text | `IndConst.Proofs.zombie_njac_invalidated` |
| `art/323A(2)(d)` & `art/323B(3)(d)` | *L. Chandra Kumar v. Union of India* | 1997 | Purports to exclude High Court Arts. 226/227 writ jurisdiction | `IndConst.Proofs.zombie_tribunals_invalidated` |
| `sch/10/para/7` | *Kihoto Hollohan v. Zachillhu* | 1992 | `"no court shall have any jurisdiction"` (marked `*7.` with empty footnote block on p. 379) | `IndConst.Proofs.zombie_sch10_para7_invalidated` |
| `part/IXB` (`arts. 243ZH–243ZT` State co-ops) | *Union of India v. Rajendra N. Shah* | 2021 | State co-operative rules printed with no 2021 invalidation note | Tier 3 Judicial Record |

- **Conflicting Definitions of `"State"` (`COI-023`, `COI-024`):** Both `art/152` and `art/308` remain `inForce` defining `"State"` as *excluding* `"the State of Jammu and Kashmir"`, directly contradicting Appendix III (`C.O. 273`, 2019) and First Schedule UT Entry 8 (`IndConst.Proofs.art152_art308_jk_contradiction_with_sch1`). The authoritative Diglot Hindi text mirrors the exclusion verbatim.
- **Unsatisfiable Numeric Bound in Article 171(1) (`COI-025`):** A State Legislative Council `"shall not exceed one-third"` of the Assembly and `"shall in no case be less than forty"`—proved in Lean 4 (`IndConst.Proofs.art171_threshold_unsatisfiable_lt_120`) to be mathematically impossible for any State Assembly with fewer than `120` members.
- **Article 170(1) 60-Seat Minimum vs. Part XXI (`COI-028`):** Article 170(1) states `"not less than sixty"` subject only to expired Art. 333 with no saving reference to Part XXI, while `art/371F(a)` (30 seats), `art/371G` (40 seats), `art/371H(b)` (30 seats), and `art/371-I` (30 seats) are simultaneously `inForce` (`IndConst.Proofs.art170_min60_vs_part21_exception_gap`).
- **Council of States Seat Headroom (`COI-026`):** Article 80(1)(b) caps elected State/UT seats at `238` (`250` total with 12 nominated), whereas Fourth Schedule's 31 entries allocate `233` seats (`245` total), leaving `5` unallocated slots (`IndConst.Proofs.art80_cap_exceeds_sch4_headroom`).
- **26 Mutual Constitution-Wide Non-Obstante Clauses (`COI-029`):** Twenty-six provisions simultaneously assert `"Notwithstanding anything in this Constitution"`, preventing a strict partial order in the bare text (`IndConst.Proofs.mutual_nonObstante_cycle_exists`).

### B. Broken & Inactive Cross-References (`14` Confirmed Faults)

Thirteen years after 1956, twenty-eight years after 1978, and eleven years after 2015, live Articles still point into dead tombstones—all kernel-proved in `IndConst/Proofs/ProvedFaults.lean`:
- **`art/370/cl/1` → `art/238`** (repealed in 1956 by the 7th Amendment; `fault_F_0010_holds`).
- **`art/372/cl/3` → `art/382` & `art/382/cl/1`** (omitted in 1956; `fault_F_0011_holds`, `fault_F_0012_holds`).
- **`art/392/cl/3` → `art/391`** and **`art/394` → `art/379, 380, 388, 391`** (all omitted in 1956; `fault_F_0013_holds`–`fault_F_0017_holds`).
- **`art/312A/cl/3` & `(4)` → `art/314`** (omitted simultaneously by the 28th Amendment, 1972; `fault_F_0007_holds`, `fault_F_0008_holds`).
- **`art/323B/cl/2` → `art/329A`** (omitted by the 44th Amendment, 1978; `fault_F_0009_holds`).
- **`art/124/cl/2`, `art/217/cl/1`, `art/222/cl/1` → `art/124A`** (NJAC struck down in 2015; `fault_F_0003_holds`–`fault_F_0005_holds`).

### C. Textual Slips at Amendment Seams (`5` Confirmed Faults)

- **`art/243ZH(b)` (`COI-033`, 97th Amendment, 2011):** `"to which the direction and control of the management of the affairs of a society is entrusted to;"`—a doubled preposition `"to"` absent in the Diglot Hindi translation (`जिसको ... सौंपा गया है`).
- **`art/335` Proviso (`COI-034`, 82nd Amendment, 2000):** `"shall prevent in making of any provision ... for reservation in matters or promotion"`—two English drafting slips (`"prevent in making of"` and `"matters or promotion"` for `"of"`), confirmed against Diglot Hindi `"आरक्षण के मामलों में"`.
- **`art/334A` & `art/330A` (`COI-035`–`COI-037`, 106th Amendment, 2023):** Marginal heading `"Reservation of seats for women take effect."` (subject-verb error / missing `"to"`), singular `"foregoing provision of this Part"` for multiple Articles, missing `.— ` separator (`"People.(1)"`), and garbled 2026 PDF footnotes on pp. 223–224 (`"(date yet (w.e.f. 16-4-2026). to be notified)."`).

### D. Temporal Deadlines & Uncommenced Limbo (`9` Confirmed Faults)

- **48 Years in Limbo (`art/22/cl/4`, `COI-002`):** Section 3 of the *44th Amendment Act, 1978* reducing preventive detention without an Advisory Board from 3 to 2 months has never been notified into force; `art/22/cl/7` still points to `clause (4)` (`fault_F_0002_holds`).
- **Dead-Letter Representation (`art/334(b)` → `art/331` & `art/333`, `COI-038`):** Anglo-Indian nomination ceased on 25 January 2020, yet `art/81(1)` and `art/170(1)` remain explicitly `"Subject to the provisions of article 331/333"`.
- **Spent 1950–1965 Windows (`COI-039`–`COI-045`):** `art/369` (1955), `art/273`, `art/337`, `art/344` (1960), `art/378A` (1961), `art/343(2)` & `art/349` (1965)—all proved still `inForce` in Lean (`IndConst.Proofs.spent_transitional_windows_still_inForce`).

### E. Designation & Structural Level Slips (`7` Confirmed Faults)

- **`art/7` (`COI-001`):** cites `"clause (b) of article 6"` when `art/6` has only root sub-clauses (`fault_F_0001_holds`).
- **`art/305` (`COI-006`):** cites `"sub-clause (ii) of clause (6) of article 19"` when `(ii)` is an `item` (`fault_F_0006_holds`).
- **`art/3` Expl. I (`COI-046`):** labels lettered `(a)`–`(e)` as `"clauses (a) to (e)"`.
- **`sch/7/list/II/entry/51` (`COI-047`):** cites `"sub-paragraph (b) of this entry"` inside a List Entry.
- **`sch/10/para/8(1)(b)` (`COI-048`):** cites `"clause (b) of sub-paragraph (1) of paragraph 2"`.
- **TOC vs. Body Hyphenation Split (`COI-049`):** `243-I`, `243-O`, `243Z-I`, `243Z-O`, `371-I` are hyphenated in the TOC but unhyphenated (`243I`, `243O`, `243ZI`, `243ZO`, `371I`) in operative body headings.
- **Second Schedule Enabling Header (`COI-050`):** mixes bare Article citations (`125`, `221` omitting `(1)`) with clause citations and prints an errant space in `164 (5)` (`IndConst.Proofs.sch2_header_pinpoint_targets_inForce`).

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

- **Proof Mutations (M1):** **240 / 240** mutants across all 4 mutation classes rejected in **19.39s** across 16 cores; **32 / 32** controls and **32 / 32** neutral edits passed.
- **Cross-Reference Graph & SCCs (M7):** `509` nodes, `396` edges, **17 strongly connected components** (largest SCC: **19** interconnected salary/oath/disqualification nodes linking Arts. `59, 65, 75, 97, 99, 102, 124, 125, 148, 158, 164, 186, 188, 191, 219, 221` with Schedules `2, 3, 10`). Longest non-cyclic dependency chain (**9 hops**): `art/394 -> art/366 -> art/352 -> art/102 -> art/1 -> art/13 -> art/246A -> art/246 -> art/371E`.
- **Orphan & Dead-Letter Separation (M8):** `290` `inForce` Articles have zero incoming citations—`269` standalone substantive grants/institutions vs. `21` transitional/dead-letter provisions.
- **Constitutional Duty Holders (M9):** Across `35` typed actors, the **President** holds the highest total rule count (**185** rules: `72` mandatory duties, `39` discretionary powers, `36` prohibitions), followed by **Parliament** (**156** rules: `38` duties, `38` powers, `29` prohibitions), **Supreme Court** (**90**), **State** (**85**), and **Governor** (**64**).
- **Duty vs. Prohibition Clashes (M10):** Identifies **4 unconditional bare-text clashes/tensions** (`art/170(1)` vs. `371F–I`, `art/171(1)` numeric impossibility, Arts. `323A(2)(d)/323B(3)(d)/Sch.10 Para 7` vs. `art/226`, and Part IXB vs. `art/368(2)`) alongside **4 conditional override pairs** (`art/368` vs. `13(2)`, `art/31B` vs. `13(2)`, `art/358` vs. `19(1)`, `art/109` vs. `107`).
- **Chronological Passed Deadlines (M11) & Defunct Designations (M12):** Tracks **14** chronological expired/uncommenced windows (`1955`–`2020` + 48-year uncommenced Art. 22(4)) and **10** defunct categories still appearing in operative text (`Dominion of India` in 16 Articles, `Part A/B/C State` in 5, `Federal Court` in 6, `Privy Council / His Majesty` in 5, `Ruler of an Indian State` in 4, `Rajpramukh` in `arts. 255, 361`).

---

## 5. Amendment Hygiene & `BillLint`: Catching Drafting Bugs Before Enactment

Scoring all **106 Constitutional Amendments** reveals that **"reorganisation and omnibus" amendments** generate the highest downstream structural debt: the **7th Amendment Act, 1956** accounts for **12** residual defects (leaving dead pointers to omitted `art/238`, `art/379`, `art/380`, `art/382`, `art/388`, `art/391` and obsolete J&K exclusions in `art/152`/`art/308`), followed by the **99th Amendment Act, 2014** (`4` defects, score `0`), **52nd Amendment Act, 1985** (`3` defects), **106th Amendment Act, 2023** (`3` defects), and the **42nd**, **44th**, **28th**, and **97th** Amendments.

Our Lean 4 amendment simulator (`IndConst/BillLint/`) demonstrates both retrospective and modern linting:
1. **`HistoricalActLint.lean`:** Replaying the 7th Amendment Act, 1956 against the pre-1956 index immediately emits **7 `INACTIVE_REF` findings** (`seventhAmendment_introduces_7_faults`); adding consequential cleanup patches proves `lintBill ... = []` (`seventhAmendment_fixed_clean`).
2. **`ModernBillLint.lean`:** Linting the 106th Amendment Act, 2023 flags the `art/334A` grammar slip and `art/330A` punctuation slip (`amendment106_actual_flags_2_issues`), then passes cleanly with `[]` once patched (`amendment106_fixed_clean`).

---

## 6. Verification Rigor & Limitations

Every structural claim above is backed by `tools/build-all.sh` (96 Lean 4.33.0 jobs, zero `sorry`), **240/240 proof mutants rejected** in 19.39 seconds (`tests/mutation_harness.py`), **100.0% quote fidelity** (`1,765/1,765` in `tests/audit_quotes.py`), **100.0% clean-room fault agreement** (`17/17` in `tests/recheck_faults.py`), and `tests/validate_bundle.py`.

**Limitations:** Formal verification proves consistency against the typed structural and state-machine model encoded in Lean 4—it does not adjudicate open questions of substantive constitutional interpretation (such as Basic Structure boundaries or the pending 7-judge reference on Art. 110 Money Bills), which remain the province of the Supreme Court of India and Parliament.
