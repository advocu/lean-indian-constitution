# Technical Drafting Memorandum: Structural, Cross-Reference, and Textual Cleanup of the Constitution of India

**Prepared For:** Parliament of India, Ministry of Law and Justice (Legislative Department), and the Law Commission of India  
**Scope:** Constitution of India (As on 10th September, 2026 (incorporating up to 106th Amendment Act, 2023))  
**Nature of Submission:** Neutral, non-partisan, mechanically verified technical drafting dossier  

---

## 1. Purpose, Scope, and Verification Standard

This memorandum catalogues **50 entries** examined during formal verification of the **Constitution of India** in **Lean 4** (`leanprover/lean4:v4.33.0`), graded under the independent audit into **37 active findings (T1–T4)** and **13 Withdrawn entries**. Coverage spans 100% of the official text (**26 Parts**, **23 Chapters**, **506 Articles**, **12 Schedules / 704 units**, and **3 Appendices**, encoded as **3,135 Lean `ProvisionNode`s** and **1,761 `TypedRule`s**). No external Acts of Parliament or State Legislatures are verified herein, and no policy positions are advocated; every proposed patch for an active finding is a minimal, neutral housekeeping correction preserving settled constitutional intent and binding Supreme Court Constitution Bench declarations.

- **T1 — statement proved in Lean matches the claim:** 1 finding (`COI-025`).
- **T2 — proved over the encoded data; claim rests on a reading:** 22 findings.
- **T3 — official note or judicial record:** 10 findings.
- **T4 — model-based reading:** 4 findings.
- **Withdrawn:** 13 entries (retained for catalog reconciliation; not counted as defects).


---

## 2. Executive Priority Grouping

1. **Priority I — Substantive, Zombie Text & Uncommenced Limbo (11 active T1–T4; 5 Withdrawn):** Reconcile provisions already declared unconstitutional by Supreme Court Constitution Benches (*Kesavananda Bharati*, *Minerva Mills*, *Kihoto Hollohan*, *L. Chandra Kumar*, *SCAORA*, *Rajendra N. Shah*), remove superseded Jammu & Kashmir exclusions (`arts. 152, 308`), and address bare-text numeric/procedural deadlocks (`art/171(1)`, `art/200`, `sch/10 para 6`, `art/368`).
2. **Priority II — Dangling & Inactive Cross-References (17 active T1–T4; 5 Withdrawn):** Clean up live Articles still pointing to omitted tombstones (`329A`, `379`, `380`, `382`, `388`, `391`) and expired Anglo-Indian/transitional windows (`arts. 273, 331, 333, 334(b), 337, 343(2), 344(1), 349, 369, 378A`). (`COI-007`, `COI-008`, `COI-010`, `COI-026`, `COI-028` are `Withdrawn`.)
3. **Priority III — Textual & Designation Slips (9 active T1–T4; 4 Withdrawn):** Correct unambiguous English drafting/typesetting errors in `art/243ZH(b)`, `art/335`, `art/334A`, `art/330A`, and standardize `sch/7` and TOC hyphenation. (`COI-001`, `COI-046`, `COI-048`, `COI-050` are `Withdrawn`.)

---

## 3. Amendment Hygiene Concentration (1st–106th Amendments)

Tracing every fault to its originating instrument shows that **omnibus reorganisation and broad structural amendments** without automated cross-reference checks produce the greatest downstream debt:

| Amendment | Year / Date | Defects Traced (T1–T4) | Primary Failure Pattern | Hygiene Score |
| :--- | :---: | :---: | :--- | :---: |
| The Constitution (Seventh Amendment) Act, 1956 | 19/10/1956 | 10 (COI-011, COI-012, COI-013, COI-014, COI-015, COI-016, COI-017, COI-023, COI-024, COI-045) | Refs: 7, Slips: 0, Struck Down: 0, Uncommenced: 0 | 0/100 |
| The Constitution (Ninety-ninth Amendment) Act, 2014 | 31/12/2014 | 4 (COI-003, COI-004, COI-005, COI-019) | Refs: 3, Slips: 0, Struck Down: 4, Uncommenced: 0 | 0/100 |
| The Constitution (Forty-second Amendment) Act, 1976 | 28/08/1976 | 2 (COI-018, COI-020) | Refs: 0, Slips: 0, Struck Down: 2, Uncommenced: 0 | 50/100 |
| The Constitution (Ninety-seventh Amendment)Act, 2011 | 12/01/2012 | 2 (COI-022, COI-033) | Refs: 0, Slips: 1, Struck Down: 1, Uncommenced: 0 | 67/100 |
| The Constitution (Fifty-second Amendment) Act, 1985 | 1985 | 2 (COI-021, COI-031) | Refs: 0, Slips: 0, Struck Down: 1, Uncommenced: 0 | 75/100 |
| The Constitution (One Hundred And Sixth Amendment) Act, 2023 | 28/09/2023 | 3 (COI-035, COI-036, COI-037) | Refs: 0, Slips: 3, Struck Down: 0, Uncommenced: 0 | 76/100 |
| The Constitution (Forty-fourth Amendment) Act, 1978 | 1978 | 1 (COI-009) | Refs: 1, Slips: 0, Struck Down: 0, Uncommenced: 0 | 85/100 |
| The Constitution (Seventy-third Amendment) Act, 1992 | 1992 | 1 (COI-049) | Refs: 0, Slips: 1, Struck Down: 0, Uncommenced: 0 | 92/100 |
| The Constitution (Eighty-second Amendment) Act, 2000 | 2000 | 1 (COI-034) | Refs: 0, Slips: 1, Struck Down: 0, Uncommenced: 0 | 92/100 |
| The Constitution (Twenty-fourth Amendment) Act, 1971 | 05/11/1971 | 1 (COI-032) | Refs: 0, Slips: 0, Struck Down: 0, Uncommenced: 0 | 100/100 |
| THE CONSTITUTION (ONE HUNDRED AND FOURTH AMENDMENT) ACT, 2019 | 21/01/2020 | 1 (COI-038) | Refs: 0, Slips: 0, Struck Down: 0, Uncommenced: 0 | 100/100 |

---

## 4. Complete Master Drafting Schedule (50 Cataloged Entries: 37 Active T1–T4, 13 Withdrawn)

### 4.1 Priority I — Substantive / Loophole Entries (11 Active T1–T4, 5 Withdrawn)

#### COI-002 — Uncommenced amendment in limbo / inactiveRef (`temporal` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/22/cl/4` (Affected: `art/22/cl/4`, `art/22/cl/7`)
- **Verification:** Withdrawn · Lean symbol: None
- **Origin & Mode:** Constitution (Forty-fourth Amendment) Act, 1978, s. 3 (`uncommenced_limbo`)
- **Verbatim Quote:** `"clause (4)"`
- **Finding & Boundary:** Parliament enacted stricter preventive detention safeguards in s. 3 of the 44th Amendment Act, 1978, but the Central Government has never issued the commencement notification for 48 years, keeping the enacted text suspended in footnotes. Section 3 of the 44th Amendment Act, 1978 (reducing preventive detention without Advisory Board from 3 to 2 months and omitting art. 22(7)(a)) remains unnotified since 1978, leaving art. 22(4) in split printed/footnote limbo while art. 22(7) cross-references clause (4).
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Either notify s. 3 of the Constitution (Forty-fourth Amendment) Act, 1978 into force via Gazette notification or formally repeal the uncommenced amendment.

#### COI-003 — Struck-down target reference (inactiveRef) (`reference` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/124A` (Affected: `art/124/cl/2`, `art/124A`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0003_holds`
- **Origin & Mode:** Constitution (Ninety-ninth Amendment) Act, 2014, s. 2 (`broken_by_judicial_invalidation`)
- **Verbatim Quote:** `"article 124A"`
- **Finding & Boundary:** Operative text of art/124/cl/2 cites the National Judicial Appointments Commission under article 124A, which was declared unconstitutional and void in 2015. art/124/cl/2 still prints the 99th Amendment NJAC reference to 'article 124A' despite the Supreme Court striking down the entire 99th Amendment in SCAORA v. Union of India (16-10-2015, AIR 2016 SC 117), reviving the pre-2014 Collegium text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Restore the pre-99th Amendment judicial consultation text in art/124/cl/2 by formal constitutional housekeeping amendment.

#### COI-004 — Struck-down target reference (inactiveRef) (`reference` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/124A` (Affected: `art/217/cl/1`, `art/124A`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0004_holds`
- **Origin & Mode:** Constitution (Ninety-ninth Amendment) Act, 2014, s. 6 (`broken_by_judicial_invalidation`)
- **Verbatim Quote:** `"article 124A"`
- **Finding & Boundary:** Operative text of art/217/cl/1 cites the National Judicial Appointments Commission under article 124A, which was declared unconstitutional and void in 2015. art/217/cl/1 still prints the 99th Amendment NJAC reference to 'article 124A' despite the Supreme Court striking down the entire 99th Amendment in SCAORA v. Union of India (16-10-2015, AIR 2016 SC 117), reviving the pre-2014 Collegium text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Restore the pre-99th Amendment judicial consultation text in art/217/cl/1 by formal constitutional housekeeping amendment.

#### COI-005 — Struck-down target reference (inactiveRef) (`reference` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/124A` (Affected: `art/222/cl/1`, `art/124A`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0005_holds`
- **Origin & Mode:** Constitution (Ninety-ninth Amendment) Act, 2014, s. 7 (`broken_by_judicial_invalidation`)
- **Verbatim Quote:** `"article 124A"`
- **Finding & Boundary:** Operative text of art/222/cl/1 cites the National Judicial Appointments Commission under article 124A, which was declared unconstitutional and void in 2015. art/222/cl/1 still prints the 99th Amendment NJAC reference to 'article 124A' despite the Supreme Court striking down the entire 99th Amendment in SCAORA v. Union of India (16-10-2015, AIR 2016 SC 117), reviving the pre-2014 Collegium text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Restore the pre-99th Amendment judicial consultation text in art/222/cl/1 by formal constitutional housekeeping amendment.

#### COI-018 — Zombie / judicially struck-down text printed as in-force (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/31C` (Affected: `art/31C`, `art/14`, `art/19`)
- **Verification:** T3 — official note or judicial record · Lean symbol: `IndConst.Proofs.art31C_struck_words_still_printed`
- **Origin & Mode:** Constitution (Twenty-fifth Amendment) Act, 1971, s. 3 & Forty-second Amendment Act, 1976, s. 4 (`broken_by_judicial_invalidation`)
- **Verbatim Quote:** `"all or any of the principles laid down in Part IV shall be deemed to be void"`
- **Finding & Boundary:** The official 2026 text of article 31C keeps both the 42nd Amendment expansion to all Directive Principles (invalidated in Minerva Mills Ltd. v. Union of India, AIR 1980 SC 1789) and the judicial-review bar (invalidated in Kesavananda Bharati v. State of Kerala, AIR 1973 SC 1461) in the body text and carries both footnotes (footnotes 4 and 6 at printed p. 18 / PDF p. 49). Two distinct portions of printed Art. 31C are void: (i) the 42nd Amendment words 'all or any of the principles laid down in Part IV' (struck down in Minerva Mills v. UOI, 1980, leaving only art. 39(b)-(c) operative) and (ii) the conclusive declaration bar (struck down in Kesavananda Bharati, 1973).
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Amend article 31C to restore 'the principles specified in clause (b) or clause (c) of article 39' and delete '; and no law containing a declaration that it is for giving effect to such policy shall be called in question in any court on the ground that it does not give effect to such policy'.

#### COI-019 — Zombie / judicially struck-down Articles 124A-124C printed as in-force (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/124A` (Affected: `art/124A`, `art/124B`, `art/124C`, `art/124`, `art/127`, `art/128`, `art/217`, `art/222`, `art/224`, `art/224A`, `art/231`)
- **Verification:** T3 — official note or judicial record · Lean symbol: `IndConst.Proofs.zombie_njac_invalidated`
- **Origin & Mode:** Constitution (Ninety-ninth Amendment) Act, 2014, ss. 2-10 (`broken_by_judicial_invalidation`)
- **Verbatim Quote:** `"124A. National Judicial Appointments Commission."`
- **Finding & Boundary:** The entire NJAC apparatus (articles 124A, 124B, 124C and references across 8 judicial appointment articles) remains printed in the official 2026 text 11 years after being struck down as unconstitutional. Articles 124A, 124B, 124C and consequential amendments in arts. 124, 127, 128, 217, 222, 224, 224A, 231 were struck down in toto by a 5-judge Constitution Bench in SCAORA v. Union of India (2015), yet remain printed as main body text in 2026.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Enact a clean constitutional repeal of the 99th Amendment Act, 2014 text (omitting arts. 124A-124C and restoring pre-2014 wording in arts. 124, 127, 128, 217, 222, 224, 224A, 231).

#### COI-020 — Zombie / struck-down judicial-review exclusion in Tribunals (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/323A/cl/2/scl/d` (Affected: `art/323A/cl/2/scl/d`, `art/323B/cl/3/scl/d`, `art/226`, `art/227`)
- **Verification:** T3 — official note or judicial record · Lean symbol: `IndConst.Proofs.zombie_tribunals_invalidated`
- **Origin & Mode:** Constitution (Forty-second Amendment) Act, 1976, s. 46 (`broken_by_judicial_invalidation`)
- **Verbatim Quote:** `"exclude the jurisdiction of all courts, except the jurisdiction of the Supreme Court under article 136"`
- **Finding & Boundary:** Articles 323A(2)(d) and 323B(3)(d) still purport to exclude High Court writ jurisdiction under articles 226 and 227, directly contradicting L. Chandra Kumar (1997) which held High Court judicial review is part of the Basic Structure. Only sub-clauses 323A(2)(d) and 323B(3)(d) (excluding High Court arts. 226/227 writ jurisdiction) were struck down in L. Chandra Kumar v. Union of India (1997); all other clauses of Part XIVA remain valid.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Amend articles 323A(2)(d) and 323B(3)(d) to remove the exclusion of High Court jurisdiction under articles 226 and 227.

#### COI-021 — Zombie / struck-down bar of court jurisdiction in Tenth Schedule (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `sch/10/para/7` (Affected: `sch/10/para/7`, `art/136`, `art/226`, `art/227`)
- **Verification:** T3 — official note or judicial record · Lean symbol: `IndConst.Proofs.zombie_sch10_para7_invalidated`
- **Origin & Mode:** Constitution (Fifty-second Amendment) Act, 1985, s. 6 (`broken_by_judicial_invalidation`)
- **Verbatim Quote:** `"no court shall have any jurisdiction in respect of any matter connected with the disqualification of a member of a House under this Schedule."`
- **Finding & Boundary:** Tenth Schedule Paragraph 7 purports to bar all court jurisdiction (even Supreme Court and High Courts) and remains printed in the 2026 text—with an asterisk '*7.' whose explanatory footnote is omitted on p. 379. Paragraph 7 of the Tenth Schedule was struck down in Kihoto Hollohan v. Zachillhu (1992) for lacking State ratification under art. 368(2) proviso; Paragraphs 1, 2, 4, 5, 6, 8 remain valid (Para 3 omitted in 2003).
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Formally omit Paragraph 7 of the Tenth Schedule.

#### COI-022 — Zombie / partially struck-down Part IXB co-operative provisions (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `part/IXB` (Affected: `art/243ZH`, `art/243Z-I`, `art/243ZJ`, `art/243ZK`, `art/243ZL`, `art/243ZM`, `art/243ZN`, `art/243Z-O`, `art/243ZP`, `art/243ZQ`, `art/243ZS`, `art/243ZT`)
- **Verification:** T3 — official note or judicial record · Lean symbol: None
- **Origin & Mode:** Constitution (Ninety-seventh Amendment) Act, 2011, s. 4 (`broken_by_judicial_invalidation`)
- **Verbatim Quote:** `"the Legislature of a State may, by law, make provisions with respect to the incorporation, regulation and winding up of co-operative societies"`
- **Finding & Boundary:** Articles 243ZH–243ZT still purport to bind State Legislatures regarding intra-State co-operative societies despite the 2021 Supreme Court Constitution Bench judgment holding those provisions unconstitutional. In Union of India v. Rajendra N. Shah (2021), the Supreme Court struck down Part IXB insofar as it applies to State co-operative societies (for lack of art. 368(2) proviso State ratification), upholding it only for Multi-State Co-operative Societies (art. 243ZR) and UTs (art. 243ZS).
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Amend Part IXB either after obtaining State ratification under art. 368(2) proviso or restrict Part IXB expressly to multi-State co-operative societies and Union territories.

#### COI-023 — Conflicting definitions ('State' excludes J&K vs Appendix III C.O. 273) (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/152` (Affected: `art/152`, `art/308`, `app/III`, `sch/1`)
- **Verification:** T3 — official note or judicial record · Lean symbol: `IndConst.Proofs.art152_art308_jk_exclusion_and_sch1_ut8_app3_in_force` (the exclusion is still printed in Arts 152/308; obsolete and overridden by C.O. 273, not a contradiction)
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 & Sch. / C.O. 273 (2019) (`broken_later_by_amendment`)
- **Verbatim Quote:** `"the expression “State” does not include the State of Jammu and Kashmir."`
- **Finding & Boundary:** Both Article 152 (Part VI) and Article 308 (Part XIV) still define 'State' as excluding 'the State of Jammu and Kashmir', creating a direct textual contradiction with Appendix III (C.O. 273) and First Schedule UT Entry 8. Arts. 152 and 308 explicitly exclude 'the State of Jammu and Kashmir', clashing with Appendix III (C.O. 273) which applies all provisions notwithstanding art. 152 or art. 308, and with First Schedule UT Entry 8 (J&K is no longer a State since 2019).
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Repeal the obsolete J&K exclusion text in articles 152 and 308 and reconcile article 370 with Appendix III.

#### COI-024 — Conflicting definitions ('State' in Art. 308 vs Art. 12, 36 & App III) (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/308` (Affected: `art/308`, `art/12`, `art/36`, `app/III`)
- **Verification:** T3 — official note or judicial record · Lean symbol: `IndConst.Proofs.art152_art308_jk_exclusion_and_sch1_ut8_app3_in_force` (the exclusion is still printed in Arts 152/308; obsolete and overridden by C.O. 273, not a contradiction)
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"the expression “State” does not include the State of Jammu and Kashmir."`
- **Finding & Boundary:** Article 308 retains the superseded 1956 exclusion of the State of Jammu and Kashmir from Part XIV (Services under the Union and the States). Art. 308 restricts 'State' in Part XIV (Services) by excluding J&K, contradicting C.O. 273 (2019) and Part XIV's uniform application across India.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Omit the words 'does not include the State of Jammu and Kashmir' in article 308 or omit article 308.

#### COI-025 — Conflicting numeric thresholds (Art. 171(1) 1/3 cap vs min 40) (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/171/cl/1` (Affected: `art/171/cl/1`, `art/170/cl/1`)
- **Verification:** T1 — statement proved in Lean matches the claim · Lean symbol: `IndConst.Proofs.art171_threshold_unsatisfiable_lt_120`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`wrong_at_birth`)
- **Verbatim Quote:** `"shall not exceed one-third of the total number of members in the Legislative Assembly of that State: Provided that the total number of members in the Legislative Council of a State shall in no case be less than forty."`
- **Finding & Boundary:** Article 171(1) mandates both that a State Legislative Council shall not exceed 1/3 of the Assembly size and shall never be less than 40—mathematically impossible for any State whose Assembly has fewer than 120 members (such as Goa, Sikkim, Mizoram, or smaller States seeking a Council). In art. 171(1), any State Legislative Assembly with fewer than 120 members makes max <= floor(Assembly/3) < 40 impossible to satisfy simultaneously with 'in no case be less than forty'. Restated against the encoded text at 3b4cca7: both the phrase-to-number mapping (`one-third` -> `3`, `forty` -> `40`) and the shape of the inequality (`c * denom <= a` and `floor <= c`, `a < 120`) are written by hand, and `art171_threshold_unsatisfiable_from_text` proves nothing about the Constitution unless paired with `art171_text_params` (which shows the verbatim text of `R-0384`, official English PDF p109, printed p78, yields `3` and `40`).
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Insert an explicit proviso or minimum-Assembly threshold (e.g. Assembly >= 120) in article 171(1) or qualify the 40-seat floor.

#### COI-029 — Unresolved mutual 'Notwithstanding anything in this Constitution' overrides (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/368/cl/1` (Affected: `art/368/cl/1`, `art/35`, `art/243-O`, `art/243ZG`, `art/329`, `art/363`, `art/371A`)
- **Verification:** Withdrawn · Lean symbol: `IndConst.Proofs.mutual_nonObstante_cycle_exists`
- **Origin & Mode:** Constitution (Twenty-fourth Amendment) Act, 1971 & multiple Amendments (`wrong_at_birth`)
- **Verbatim Quote:** `"Notwithstanding anything in this Constitution, Parliament may in exercise of its constituent power amend by way of addition, variation or repeal any provision of this Constitution"`
- **Finding & Boundary:** Twenty-six provisions (including article 368(1), article 35, article 243-O, article 243ZG, article 329, article 363, and articles 371A–371-I) simultaneously claim supremacy 'Notwithstanding anything in this Constitution', forming mutual override deadlocks in the bare text. 26 Articles simultaneously assert 'Notwithstanding anything in this Constitution' without an explicit textual precedence hierarchy, creating formal mutual-override cycles resolved only by external judicial doctrine.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Establish an explicit textual precedence rule distinguishing constituent power (art. 368) from ordinary legislative non-obstante clauses.

#### COI-030 — Unbounded Governor assent window ('as soon as possible') pocket-veto loophole (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/200` (Affected: `art/200`, `art/201`)
- **Verification:** T4 — model-based reading · Lean symbol: `IndConst.Proofs.art200_pocket_veto_unbounded`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`wrong_at_birth`)
- **Verbatim Quote:** `"Provided that the Governor may, as soon as possible after the presentation to him of the Bill for assent, return the Bill"`
- **Finding & Boundary:** Article 200 imposes no enforceable time limit on a Governor to grant assent, withhold assent, or reserve a State Bill for the President, enabling an indefinite pocket-veto deadlock in the bare text (addressed only recently via judicial directives). Art. 200 places no concrete calendar deadline on the Governor's declaration of assent/withholding/reservation, using 'as soon as possible' only in the return proviso.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Prescribe explicit statutory/constitutional timelines (e.g. 30 days) for Governor action under article 200.

#### COI-031 — Unbounded Speaker disqualification adjudication window in Tenth Schedule (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `sch/10/para/6` (Affected: `sch/10/para/6`, `sch/10/para/2`)
- **Verification:** T4 — model-based reading · Lean symbol: `IndConst.Proofs.sch10_speaker_delay_unbounded`
- **Origin & Mode:** Constitution (Fifty-second Amendment) Act, 1985, s. 6 (`wrong_at_birth`)
- **Verbatim Quote:** `"the question shall be referred for the decision of the Chairman or, as the case may be, the Speaker of such House and his decision shall be final"`
- **Finding & Boundary:** Paragraph 6(1) of the Tenth Schedule prescribes no timeframe for the Speaker or Chairman to decide defection petitions, allowing members facing disqualification to sit and vote indefinitely until judicial intervention. Paragraph 6(1) vests final disqualification adjudication in the Speaker/Chairman with zero constitutional deadline, enabling indefinite pendency loopholes.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Amend Paragraph 6(1) of the Tenth Schedule to mandate a fixed adjudication deadline (e.g. 90 days) or transfer adjudication to an independent tribunal/Election Commission.

#### COI-032 — Article 368 self-amendment loophole (bare text vs Basic Structure) (`semantic` | `Substantive / Loophole`)
- **Primary Responsible Provision:** `art/368` (Affected: `art/368`, `art/13`)
- **Verification:** T4 — model-based reading · Lean symbol: `IndConst.Proofs.art368_self_amendment_reachable`
- **Origin & Mode:** Constitution (Twenty-fourth Amendment) Act, 1971 & Forty-second Amendment Act, 1976 (`broken_later_by_amendment`)
- **Verbatim Quote:** `"No amendment of this Constitution (including the provisions of Part III) made or purporting to have been made under this article"`
- **Finding & Boundary:** Article 368 permits self-amendment without textual entrenchment, and clauses (4) and (5) (struck down in Minerva Mills, 1980) remain printed in the 2026 text claiming 'there shall be no limitation whatever on the constituent power of Parliament'. Art. 368(1) & (2)(e) allow art. 368 itself to be amended with 1/2 State ratification, and clauses (4)-(5) (added by 42nd Amendment, struck down in Minerva Mills) remain printed verbatim attempting to remove all limits.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Formally omit clauses (4) and (5) of article 368 (invalidated in Minerva Mills) and codify non-amendable constitutional essentials.

### 4.2 Priority II — Structural, Cross-Reference & Spent Transitional Defects (22)

#### COI-007 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/312A/cl/3` (Affected: `art/312A/cl/3`, `art/314`)
- **Verification:** Withdrawn · Lean symbol: `IndConst.Proofs.fault_F_0007_holds`
- **Origin & Mode:** Constitution (Twenty-eighth Amendment) Act, 1972, ss. 2-3 (`wrong_at_birth`)
- **Verbatim Quote:** `"article 314"`
- **Finding & Boundary:** Article 312A(3) declares that nothing in article 314 shall be construed as preventing Parliament from varying conditions of service of former ICS officers—yet article 314 was omitted by section 3 of the same 28th Amendment Act, 1972. Art. 312A(3) preserves a non-derogation link to art. 314 even though the very same 28th Amendment omitted art. 314 simultaneously (s. 3), leaving an intentional transitional bar that points to a tombstone.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Remove the dead reference to omitted article 314 in article 312A(3) once transitional ICS service cohorts have retired.

#### COI-008 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/312A/cl/4` (Affected: `art/312A/cl/4`, `art/314`)
- **Verification:** Withdrawn · Lean symbol: `IndConst.Proofs.fault_F_0008_holds`
- **Origin & Mode:** Constitution (Twenty-eighth Amendment) Act, 1972, ss. 2-3 (`wrong_at_birth`)
- **Verbatim Quote:** `"article 314"`
- **Finding & Boundary:** Article 312A(4) cross-references omitted article 314 (deleted by s. 3 of the 28th Amendment Act, 1972). Art. 312A(4) refers to 'article 314 as in force immediately before the commencement of the Constitution (Twenty-eighth Amendment) Act, 1972'—historical savings rely on deleted text not printed in the 2026 edition.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Mark article 312A(3)-(4) as spent transitional provisions or replace the dangling pointer with self-contained text.

#### COI-009 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/323B/cl/2` (Affected: `art/323B/cl/2`, `art/329A`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0009_holds`
- **Origin & Mode:** Constitution (Forty-fourth Amendment) Act, 1978, s. 36 (`broken_later_by_amendment`)
- **Verbatim Quote:** `"article 329A"`
- **Finding & Boundary:** Article 323B(2)(f) empowers legislatures to create tribunals for election offences excluding matters referred to in article 329 or article 329A, even though article 329A was omitted in 1979. Sub-clause (f) of art. 323B(2) cites 'article 329A' (inserted by 39th Amendment, omitted by 44th Amendment s. 36); neighbouring sub-clauses (a)-(e) and (g)-(i) of art. 323B(2) remain operative.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** In article 323B(2)(f), omit the words 'or article 329A'.

#### COI-010 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/370/cl/1` (Affected: `art/370/cl/1`, `art/238`)
- **Verification:** Withdrawn · Lean symbol: None
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"article 238"`
- **Finding & Boundary:** Article 370(1)(a) continues to exempt Jammu and Kashmir from article 238, even though article 238 (and all of Part VII) was omitted by the 7th Amendment Act, 1956. Art. 370(1)(a) states 'the provisions of article 238 shall not apply', though Part VII / art. 238 was omitted in 1956 and art. 370 itself was superseded by C.O. 273 (Appendix III) in 2019.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Update article 370 alongside Appendix III (C.O. 273) and delete the dead reference to omitted article 238.

#### COI-011 — Missing subdivision in omitted article (missingSubdivision) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/372/cl/3` (Affected: `art/372/cl/3`, `art/382`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0011_holds`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"clause (1) of article 382"`
- **Finding & Boundary:** Article 372(3)(b) cites 'clause (1) of article 382', whose parent article 382 was omitted in 1956 leaving no operative clauses. Art. 372(3)(b) references 'clause (1) of article 382', which no longer exists because art. 382 was omitted in full in 1956; art. 372(1)-(2) remain operative.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Clean up spent transitional sub-clause (b) of article 372(3) and its dead reference to omitted article 382.

#### COI-012 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/372/cl/3` (Affected: `art/372/cl/3`, `art/382`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0012_holds`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"article 382"`
- **Finding & Boundary:** Article 372(3)(b) cites omitted article 382 (omitted by 7th Amendment Act, 1956). Art. 372(3)(b) points directly to omitted tombstone art. 382.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Omit the spent reference to article 382 in article 372(3)(b).

#### COI-013 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/392/cl/3` (Affected: `art/392/cl/3`, `art/391`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0013_holds`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"article 391"`
- **Finding & Boundary:** Article 392(3) refers to power exercised under article 391, which was omitted by the 7th Amendment Act, 1956. Art. 392(3) cites omitted art. 391 (omitted by 7th Amendment, 1956); art. 392 itself is spent transitional text from 1950.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Omit spent transitional reference to article 391 in article 392(3).

#### COI-014 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/394` (Affected: `art/394`, `art/379`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0014_holds`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"379, 380, 388, 391"`
- **Finding & Boundary:** Article 394 (Commencement) enumerates article 379, which was omitted by the 7th Amendment Act, 1956 without updating article 394's list. Art. 394 lists art/379 among provisions commencing on 26 Nov 1949; art/379 was omitted in 1956 while art. 394 remains unamended as a historical commencement record.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Annotate or append a saving note in article 394 noting that articles 379, 380, 388 and 391 were subsequently omitted in 1956 (while preserving historical commencement fact).

#### COI-015 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/394` (Affected: `art/394`, `art/380`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0015_holds`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"379, 380, 388, 391"`
- **Finding & Boundary:** Article 394 (Commencement) enumerates article 380, which was omitted by the 7th Amendment Act, 1956 without updating article 394's list. Art. 394 lists art/380 among provisions commencing on 26 Nov 1949; art/380 was omitted in 1956 while art. 394 remains unamended as a historical commencement record.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Annotate or append a saving note in article 394 noting that articles 379, 380, 388 and 391 were subsequently omitted in 1956 (while preserving historical commencement fact).

#### COI-016 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/394` (Affected: `art/394`, `art/388`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0016_holds`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"379, 380, 388, 391"`
- **Finding & Boundary:** Article 394 (Commencement) enumerates article 388, which was omitted by the 7th Amendment Act, 1956 without updating article 394's list. Art. 394 lists art/388 among provisions commencing on 26 Nov 1949; art/388 was omitted in 1956 while art. 394 remains unamended as a historical commencement record.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Annotate or append a saving note in article 394 noting that articles 379, 380, 388 and 391 were subsequently omitted in 1956 (while preserving historical commencement fact).

#### COI-017 — Omitted target reference (inactiveRef) (`reference` | `Structural`)
- **Primary Responsible Provision:** `art/394` (Affected: `art/394`, `art/391`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.fault_F_0017_holds`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (`broken_later_by_amendment`)
- **Verbatim Quote:** `"379, 380, 388, 391"`
- **Finding & Boundary:** Article 394 (Commencement) enumerates article 391, which was omitted by the 7th Amendment Act, 1956 without updating article 394's list. Art. 394 lists art/391 among provisions commencing on 26 Nov 1949; art/391 was omitted in 1956 while art. 394 remains unamended as a historical commencement record.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Annotate or append a saving note in article 394 noting that articles 379, 380, 388 and 391 were subsequently omitted in 1956 (while preserving historical commencement fact).

#### COI-026 — Conflicting seat ceiling (Art. 80(1) 250 vs Fourth Sch. 233+12=245) (`semantic` | `Structural`)
- **Primary Responsible Provision:** `art/80/cl/1` (Affected: `art/80/cl/1`, `sch/4`)
- **Verification:** Withdrawn · Lean symbol: `IndConst.Proofs.art80_cap_exceeds_sch4_headroom`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956 & subsequent State Acts (`broken_later_by_amendment`)
- **Verbatim Quote:** `"not more than two hundred and thirty-eight representatives of the States and of the Union territories."`
- **Finding & Boundary:** Article 80(1)(b) caps elected State/UT seats at 238 (250 total with 12 nominated), whereas Fourth Schedule allocates 233 seats (245 total), leaving 5 potential seats unallocated without specifying allocation rules. Art. 80(1) sets Council of States composition at 12 nominated + 'not more than 238' representatives (= 250 max), while Fourth Schedule allocates 233 seats (= 245 total), leaving 5 unallocated slots.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Clarify whether the 5-seat headroom in article 80(1)(b) is a ceiling pending future States/UTs or align Fourth Schedule notes.

#### COI-027 — Obsolete numeric figure in bare Art. 124(1) vs statutory 37 (`semantic` | `Structural`)
- **Primary Responsible Provision:** `art/124/cl/1` (Affected: `art/124/cl/1`)
- **Verification:** Withdrawn · Lean symbol: None
- **Origin & Mode:** Original Constitution (26 Jan 1950) / Supreme Court (Number of Judges) Amendment Act, 2026 (`broken_later_by_amendment`)
- **Verbatim Quote:** `"until Parliament by law prescribes a larger number, of not more than seven other Judges."`
- **Finding & Boundary:** The bare text of article 124(1) still states 'not more than seven other Judges', relying on an unintegrated footnote citing the Supreme Court (Number of Judges) Amendment Act, 2026 (which sets 37 Judges). Bare Art. 124(1) still prints 'not more than seven other Judges' with a footnote noting Parliament raised it to 37 in 2026 (Act 14 of 2026, w.e.f. 16-5-2026).
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Keep 'until Parliament by law prescribes' or update editorial statutory cross-reference cleanly without obsolete hardcoded 'seven'.

#### COI-028 — Omitted saving clause in Art. 170(1) vs Art. 371F-I smaller Assemblies (`semantic` | `Structural`)
- **Primary Responsible Provision:** `art/170/cl/1` (Affected: `art/170/cl/1`, `art/371F`, `art/371G`, `art/371H`, `art/371-I`)
- **Verification:** Withdrawn · Lean symbol: `IndConst.Proofs.art170_min60_vs_part21_exception_gap`
- **Origin & Mode:** Constitution (Thirty-sixth / Fifty-third / Fifty-fifth / Fifty-sixth Amendment) Acts (`broken_later_by_amendment`)
- **Verbatim Quote:** `"Subject to the provisions of article 333, the Legislative Assembly of each State shall consist of not more than five hundred, and not less than sixty, members"`
- **Finding & Boundary:** Article 170(1) imposes a strict 60-seat minimum on every State Legislative Assembly subject only to (now-expired) article 333, omitting any saving cross-reference to articles 371F–371-I which permit 30–40 seat Assemblies. Art. 170(1) mandates 'not less than sixty' Assembly members subject only to art. 333, with no saving reference to Part XXI overrides (371F=30, 371G=40, 371H=30, 371-I=30).
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** In article 170(1), replace 'Subject to the provisions of article 333' with 'Subject to the provisions of Part XXI (articles 371F to 371-I)'.

#### COI-038 — Expired sunset deadline & dead-letter references (Arts. 331, 333 via 334(b)) (`temporal` | `Structural`)
- **Primary Responsible Provision:** `art/334` (Affected: `art/334`, `art/331`, `art/333`, `art/81/cl/1`, `art/170/cl/1`)
- **Verification:** T3 — official note or judicial record · Lean symbol: `IndConst.Proofs.spent_transitional_windows_still_inForce`
- **Origin & Mode:** Constitution (One Hundred and Fourth Amendment) Act, 2019, s. 2 (w.e.f. 25-1-2020) (`expired_by_time`)
- **Verbatim Quote:** `"seventy years in respect of clause (b)"`
- **Finding & Boundary:** Because the 104th Amendment extended SC/ST reservations to 80 years while letting Anglo-Indian representation expire at 70 years (25 Jan 2020), articles 331 and 333 are defunct—yet still printed as active and cross-referenced in articles 81(1) and 170(1). Art. 334(b) ceased Anglo-Indian representation on 25-1-2020 (70 years from 1950), rendering arts. 331 and 333 dead-letter provisions even though arts. 81(1) and 170(1) still say 'Subject to the provisions of article 331/333'.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Omit spent articles 331 and 333 and delete 'Subject to the provisions of article 331' in article 81(1) and 'Subject to the provisions of article 333' in article 170(1).

#### COI-039 — Spent / expired transitional deadline printed as in-force (`temporal` | `Structural`)
- **Primary Responsible Provision:** `art/337` (Affected: `art/337`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.spent_transitional_windows_still_inForce`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`expired_by_time`)
- **Verbatim Quote:** `"During the first three financial years after the commencement of this Constitution"`
- **Finding & Boundary:** art/337 enforces a fixed transitional window (10-year Anglo-Indian educational grants window (expired 26 Jan 1960)) that elapsed decades ago yet remains printed as active constitutional text. art/337 retains spent transitional timing (10-year Anglo-Indian educational grants window (expired 26 Jan 1960)) printed verbatim as active text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Reclassify art/337 as spent transitional text or repeal obsolete clauses via a Constitutional Repeal & Housekeeping Amendment.

#### COI-040 — Spent / expired transitional deadline printed as in-force (`temporal` | `Structural`)
- **Primary Responsible Provision:** `art/343` (Affected: `art/343`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.spent_transitional_windows_still_inForce`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`expired_by_time`)
- **Verbatim Quote:** `"for a period of fifteen years from the commencement of this Constitution, the English language shall continue to be used"`
- **Finding & Boundary:** art/343 enforces a fixed transitional window (15-year transitional English period in Art. 343(2) (expired 26 Jan 1965)) that elapsed decades ago yet remains printed as active constitutional text. art/343 retains spent transitional timing (15-year transitional English period in Art. 343(2) (expired 26 Jan 1965)) printed verbatim as active text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Reclassify art/343 as spent transitional text or repeal obsolete clauses via a Constitutional Repeal & Housekeeping Amendment.

#### COI-041 — Spent / expired transitional deadline printed as in-force (`temporal` | `Structural`)
- **Primary Responsible Provision:** `art/344` (Affected: `art/344`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.spent_transitional_windows_still_inForce`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`expired_by_time`)
- **Verbatim Quote:** `"at the expiration of five years from the commencement of this Constitution and thereafter at the expiration of ten years"`
- **Finding & Boundary:** art/344 enforces a fixed transitional window (5-year and 10-year Official Language Commission windows (expired 1955 & 1960)) that elapsed decades ago yet remains printed as active constitutional text. art/344 retains spent transitional timing (5-year and 10-year Official Language Commission windows (expired 1955 & 1960)) printed verbatim as active text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Reclassify art/344 as spent transitional text or repeal obsolete clauses via a Constitutional Repeal & Housekeeping Amendment.

#### COI-042 — Spent / expired transitional deadline printed as in-force (`temporal` | `Structural`)
- **Primary Responsible Provision:** `art/349` (Affected: `art/349`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.spent_transitional_windows_still_inForce`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`expired_by_time`)
- **Verbatim Quote:** `"During the period of fifteen years from the commencement of this Constitution, no Bill or amendment making provision for the language"`
- **Finding & Boundary:** art/349 enforces a fixed transitional window (15-year special procedure for language laws (expired 26 Jan 1965)) that elapsed decades ago yet remains printed as active constitutional text. art/349 retains spent transitional timing (15-year special procedure for language laws (expired 26 Jan 1965)) printed verbatim as active text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Reclassify art/349 as spent transitional text or repeal obsolete clauses via a Constitutional Repeal & Housekeeping Amendment.

#### COI-043 — Spent / expired transitional deadline printed as in-force (`temporal` | `Structural`)
- **Primary Responsible Provision:** `art/273` (Affected: `art/273`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.spent_transitional_windows_still_inForce`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`expired_by_time`)
- **Verbatim Quote:** `"until the expiration of ten years from the commencement of this Constitution"`
- **Finding & Boundary:** art/273 enforces a fixed transitional window (10-year jute export duty grants in lieu to Assam/Bihar/Odisha/WB (expired 1960)) that elapsed decades ago yet remains printed as active constitutional text. art/273 retains spent transitional timing (10-year jute export duty grants in lieu to Assam/Bihar/Odisha/WB (expired 1960)) printed verbatim as active text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Reclassify art/273 as spent transitional text or repeal obsolete clauses via a Constitutional Repeal & Housekeeping Amendment.

#### COI-044 — Spent / expired transitional deadline printed as in-force (`temporal` | `Structural`)
- **Primary Responsible Provision:** `art/369` (Affected: `art/369`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.spent_transitional_windows_still_inForce`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`expired_by_time`)
- **Verbatim Quote:** `"Parliament shall, during a period of five years from the commencement of this Constitution, have power to make laws"`
- **Finding & Boundary:** art/369 enforces a fixed transitional window (5-year temporary Parliament power over State List items (expired 26 Jan 1955)) that elapsed decades ago yet remains printed as active constitutional text. art/369 retains spent transitional timing (5-year temporary Parliament power over State List items (expired 26 Jan 1955)) printed verbatim as active text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Reclassify art/369 as spent transitional text or repeal obsolete clauses via a Constitutional Repeal & Housekeeping Amendment.

#### COI-045 — Spent / expired transitional deadline printed as in-force (`temporal` | `Structural`)
- **Primary Responsible Provision:** `art/378A` (Affected: `art/378A`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: `IndConst.Proofs.spent_transitional_windows_still_inForce`
- **Origin & Mode:** Constitution (Seventh Amendment) Act, 1956, s. 24 (`expired_by_time`)
- **Verbatim Quote:** `"shall, unless sooner dissolved, continue for a period of five years from the date referred to in the said section 29 and no longer"`
- **Finding & Boundary:** art/378A enforces a fixed transitional window (5-year transitional duration of 1956 Andhra Pradesh Assembly (expired 1962)) that elapsed decades ago yet remains printed as active constitutional text. art/378A retains spent transitional timing (5-year transitional duration of 1956 Andhra Pradesh Assembly (expired 1962)) printed verbatim as active text.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Reclassify art/378A as spent transitional text or repeal obsolete clauses via a Constitutional Repeal & Housekeeping Amendment.

### 4.3 Priority III — Textual & Designation Entries (9 Active T1–T4, 3 Withdrawn)

#### COI-001 — Wrong level word (levelSlip) (`designation` | `Slip`)
- **Primary Responsible Provision:** `art/7` (Affected: `art/7`, `art/6/scl/b`)
- **Verification:** Withdrawn · Lean symbol: `IndConst.Proofs.fault_F_0001_holds`
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`wrong_at_birth`)
- **Verbatim Quote:** `"clause (b) of article 6"`
- **Finding & Boundary:** Article 7's proviso cites 'clause (b) of article 6', but Article 6 has no numbered clauses—only root sub-clauses (a) and (b). Only the citation phrase 'clause (b) of article 6' in the proviso to Art. 7 mislabels the structural level; substantive migration citizenship rules in Arts. 6 and 7 remain operative.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** In the proviso to article 7, for 'clause (b) of article 6', substitute 'sub-clause (b) of article 6' (or number Article 6's subdivisions consistently).

#### COI-006 — Wrong level word (levelSlip) (`designation` | `Slip`)
- **Primary Responsible Provision:** `art/305` (Affected: `art/305`, `art/19/cl/6/item/ii`)
- **Verification:** Withdrawn · Lean symbol: `IndConst.Proofs.fault_F_0006_holds`
- **Origin & Mode:** Constitution (Fourth Amendment) Act, 1955, s. 4 (`broken_later_by_amendment`)
- **Verbatim Quote:** `"sub-clause (ii) of clause (6) of article 19"`
- **Finding & Boundary:** Article 305 refers to 'sub-clause (ii) of clause (6) of article 19', whereas (ii) inside clause (6) of article 19 is an item directly under clause (6) (with no intermediate lettered sub-clauses). Only the citation label 'sub-clause (ii)' in art. 305 is mistyped; the substantive saving of State monopoly laws remains fully operative.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** In article 305, for 'sub-clause (ii) of clause (6) of article 19', substitute 'item (ii) of clause (6) of article 19'.

#### COI-033 — Extra or repeated words (double 'to') (`textual` | `Slip`)
- **Primary Responsible Provision:** `art/243ZH` (Affected: `art/243ZH`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: None
- **Origin & Mode:** Constitution (Ninety-seventh Amendment) Act, 2011, s. 4 (`wrong_at_birth`)
- **Verbatim Quote:** `"to which the direction and control of the management of the affairs of a society is entrusted to;"`
- **Finding & Boundary:** Article 243ZH(b) writes 'to which the direction and control of the management of the affairs of a society is entrusted to;', duplicating the preposition 'to' at both ends of the relative clause. Redundant trailing preposition 'to' in sub-clause (b) of art. 243ZH ('to which ... is entrusted to'); rest of art. 243ZH definitions unaffected.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** In article 243ZH(b), delete the trailing word 'to' after 'entrusted'.

#### COI-034 — Grammar / substitution-seam slip in Art. 335 Proviso ('prevent in making of', 'matters or promotion') (`textual` | `Slip`)
- **Primary Responsible Provision:** `art/335` (Affected: `art/335`)
- **Verification:** T3 — official note or judicial record · Lean symbol: None
- **Origin & Mode:** Constitution (Eighty-second Amendment) Act, 2000, s. 2 (`wrong_at_birth`)
- **Verbatim Quote:** `"Provided that nothing in this article shall prevent in making of any provision in favour of the members of the Scheduled Castes and the Scheduled Tribes for relaxation in qualifying marks in any examination or lowering the standards of evaluation, for reservation in matters or promotion"`
- **Finding & Boundary:** The proviso to article 335 (82nd Amendment, 2000) contains two English drafting slips: 'shall prevent in making of any provision' (missing/misplaced article & preposition) and 'matters or promotion' (typo for 'matters of promotion'). Two clerical slips in the 2000 Proviso to art. 335 ('shall prevent in making of' and 'matters or promotion'); main body of art. 335 is intact.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** In the proviso to article 335, substitute 'prevent the making of' for 'prevent in making of' and 'matters of promotion' for 'matters or promotion'.

#### COI-035 — Grammar slip in Art. 334A marginal heading & clause (1) ('take effect', 'foregoing provision') (`textual` | `Slip`)
- **Primary Responsible Provision:** `art/334A` (Affected: `art/334A`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: None
- **Origin & Mode:** Constitution (One Hundred and Sixth Amendment) Act, 2023, s. 5 (`wrong_at_birth`)
- **Verbatim Quote:** `"334A. Reservation of seats for women take effect. — (1) Notwithstanding anything in the foregoing provision of this Part or Part VIII,"`
- **Finding & Boundary:** Article 334A (106th Amendment, 2023) contains a subject-verb/missing-'to' slip in its marginal heading ('Reservation of seats for women take effect') and uses singular 'foregoing provision' for multiple preceding provisions in Part XVI. Marginal heading subject-verb error ('Reservation ... take effect') and singular 'foregoing provision' when referencing multiple preceding articles in Part XVI.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Amend the marginal heading of article 334A to 'Reservation of seats for women to take effect' and replace 'foregoing provision' with 'foregoing provisions'.

#### COI-036 — Punctuation/typesetting slip in Art. 330A (hyphen-minus instead of em-dash) (`textual` | `Slip`)
- **Primary Responsible Provision:** `art/330A` (Affected: `art/330A`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: None
- **Origin & Mode:** Constitution (One Hundred and Sixth Amendment) Act, 2023, s. 2 (2026 Official Edition) (`wrong_at_birth`)
- **Verbatim Quote:** `"330A. Reservation of seats for women in the House of the People.- (1) Seats shall be reserved"`
- **Finding & Boundary:** In the official September 2026 PDF (pdf p. 221 / printed p. 190), the heading ends 'People.-' with a hyphen-minus where the edition uses an em-dash ('.—').
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Replace the hyphen-minus after 'People.' with an em-dash.

#### COI-037 — Garbled 2026 official PDF footnote on Arts. 330A & 334A (`textual` | `Slip`)
- **Primary Responsible Provision:** `art/334A` (Affected: `art/330A`, `art/334A`)
- **Verification:** T3 — official note or judicial record · Lean symbol: None
- **Origin & Mode:** Legislative Department 10th Sept 2026 Official Edition (footnotes to 106th Amendment) (`broken_later_by_amendment`)
- **Verbatim Quote:** `"334A. Reservation of seats for women take effect."`
- **Finding & Boundary:** In updating the 2026 official PDF for the 106th Amendment notification (w.e.f. 16-4-2026), Legislative Department footnotes on pp. 223–224 left leftover '(date yet to be notified)' fragments split around '(w.e.f. 16-4-2026).'. Official 2026 PDF pp. 223-224 footnotes interleave '(date yet (w.e.f. 16-4-2026). to be notified).' when updating commencement status.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Clean up editorial footnotes on pp. 223–224 to read uniformly '(w.e.f. 16-4-2026).' while noting the art. 334A delimitation trigger.

#### COI-046 — Wrong level word ('clauses (a) to (e)' in Art. 3 Expl. I) (`designation` | `Slip`)
- **Primary Responsible Provision:** `art/3` (Affected: `art/3`)
- **Verification:** Withdrawn · Lean symbol: None
- **Origin & Mode:** Constitution (Eighteenth Amendment) Act, 1966, s. 2 (`broken_later_by_amendment`)
- **Verbatim Quote:** `"in clauses (a) to (e), “State” includes a Union territory"`
- **Finding & Boundary:** Explanation I to article 3 labels lettered subdivisions (a) to (e) as 'clauses', mixing the numeric-clause and lettered-sub-clause naming convention. Explanation I to art. 3 calls subdivisions (a)-(e) 'clauses (a) to (e)', though lettered subdivisions (a)-(e) are treated elsewhere in the Constitution as sub-clauses/paragraphs.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Standardize terminology in article 3 Explanation I or note the convention in drafting guidelines.

#### COI-047 — Wrong level word ('sub-paragraph (b) of this entry' in Sch. 7 List II Entry 51) (`designation` | `Slip`)
- **Primary Responsible Provision:** `sch/7/list/II/entry/51` (Affected: `sch/7/list/II/entry/51`)
- **Verification:** T4 — model-based reading · Lean symbol: None
- **Origin & Mode:** Original Constitution (26 Jan 1950) (`wrong_at_birth`)
- **Verbatim Quote:** `"any substance included in sub-paragraph (b) of this entry."`
- **Finding & Boundary:** Entry 51 of List II (Seventh Schedule) calls its own lettered subdivision (b) 'sub-paragraph (b) of this entry', conflating Schedule paragraph terminology with List entry sub-items. Entry 51 of List II divides into (a) and (b), yet refers to '(b)' as 'sub-paragraph (b) of this entry' even though Seventh Schedule lists contain entries, not paragraphs.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** In Seventh Schedule, List II, Entry 51, for 'sub-paragraph (b) of this entry', substitute 'item (b) of this entry' or 'sub-entry (b)'.

#### COI-048 — Wrong level word ('clause (b) of sub-paragraph (1)' in Sch. 10 Para 8(1)(b)) (`designation` | `Slip`)
- **Primary Responsible Provision:** `sch/10/para/8` (Affected: `sch/10/para/8`, `sch/10/para/2`)
- **Verification:** Withdrawn · Lean symbol: None
- **Origin & Mode:** Constitution (Fifty-second Amendment) Act, 1985, s. 6 (`wrong_at_birth`)
- **Verbatim Quote:** `"clause (b) of sub-paragraph (1) of paragraph 2"`
- **Finding & Boundary:** Paragraph 8(1)(b) of the Tenth Schedule calls a lettered item inside a sub-paragraph a 'clause' ('clause (b) of sub-paragraph (1) of paragraph 2'). Sch. 10 Para 8(1)(b) calls '(b)' inside sub-paragraph (1) of paragraph 2 'clause (b)' (and elsewhere Sch. 10 calls paragraphs 'paragraph' and sub-paragraphs 'sub-paragraph').
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Standardize Tenth Schedule hierarchy nomenclature in drafting manual (paragraph -> sub-paragraph -> item/clause).

#### COI-049 — TOC vs Body hyphenation mismatch (243-I/243-O/243Z-I/243Z-O/371-I) (`designation` | `Slip`)
- **Primary Responsible Provision:** `art/243-I` (Affected: `art/243-I`, `art/243-O`, `art/243Z-I`, `art/243Z-O`, `art/371-I`)
- **Verification:** T2 — proved over the encoded data; claim rests on a reading · Lean symbol: None
- **Origin & Mode:** Constitution (56th / 73rd / 97th Amendment) Acts (Official 2026 Edition) (`wrong_at_birth`)
- **Verbatim Quote:** `"243I. Constitution of Finance Commission"`
- **Finding & Boundary:** The official 2026 Constitution uses hyphenated article IDs ('243-I', '243-O', '243Z-I', '243Z-O', '371-I') in the Table of Contents while printing unhyphenated IDs ('243I', '243O', '243ZI', '243ZO', '371I') in the operative body and cross-references. In the 2026 Legislative Department PDF, the Table of Contents prints '243-I', '243-O', '243Z-I', '243Z-O', '371-I' with hyphens, whereas the body text prints '243I', '243O', '243ZI', '243ZO', '371I' without hyphens.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Harmonize article ID hyphenation consistently across the Table of Contents and operative headings.

#### COI-050 — Incomplete pinpoint & spacing slip in Second Schedule header (`designation` | `Slip`)
- **Primary Responsible Provision:** `sch/2` (Affected: `sch/2`, `art/125`, `art/164`, `art/221`)
- **Verification:** Withdrawn · Lean symbol: `IndConst.Proofs.sch2_header_pinpoint_targets_inForce`
- **Origin & Mode:** Original Constitution (26 Jan 1950) & Seventh Amendment Act, 1956 (`wrong_at_birth`)
- **Verbatim Quote:** `"Articles 59(3), 65(3), 75(6), 97, 125, 148(3), 158(3), 164 (5), 186 and 221"`
- **Finding & Boundary:** The Second Schedule enabling header mixes clause-level citations (59(3), 65(3), 75(6), 148(3), 158(3), 164 (5)) with bare article citations (125, 221) and introduces an extraneous space in '164 (5)'. Second Schedule header '[Articles 59(3), 65(3), 75(6), 97, 125, 148(3), 158(3), 164 (5), 186 and 221]' uses an errant space in '164 (5)' and omits '(1)' on arts. 125 and 221 while pinpointing clauses on all other salary articles.
- **Art. 394A Bilingual Note:** Not assessed: this analysis uses the official English edition only.
- **Minimal Remedial Patch:** Standardize Second Schedule header to '[Articles 59(3), 65(3), 75(6), 97, 125(1), 148(3), 158(3), 164(5), 186 and 221(1)]'.

---

## 5. Recommendation on Pre-Enactment Verification (`BillLint`)

Adopt an automated pre-introduction **Constitution Amendment Bill Linter** modeled on `IndConst/BillLint/` (`HistoricalActLint.lean` and `ModernBillLint.lean`) inside the Legislative Department drafting workflow. Every Bill amending, substituting, or omitting an Article or Schedule would be checked mechanically against the constitutional reference graph before introduction in Parliament, eliminating accidental dangling pointers, level slips, and substitution-seam errors before enactment.
