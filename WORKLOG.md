# Autonomous Research Worklog — Formal Verification of the Constitution of India in Lean 4

## Phase 0 — Workstation & Toolchain Bootstrap (2026-12-09)
- Initialized repository at `/home/repo-owner/Work/lean-indian-constitution/`.
- Installed Python 3.14.10 virtual environment `.venv` with `pdfplumber`, `pypdf`, `pymupdf`, `networkx`, `pandas`, `pydantic`, `jsonschema`, `pytest`.
- Installed Lean 4 (`v4.33.0`, Lake `5.0.0`) into `~/.elan/toolchains/leanprover--lean4---v4.33.0` via conda-forge (`micromamba`) and pinned `leanprover/lean4:v4.33.0` in `lean-toolchain`.
- Created `lakefile.lean`, `IndConst/Core/Types.lean`, `IndConst.lean`, `tools/build-all.sh`, `LICENSE`, `README.md`.
- Verified `lake build IndConst.Core.Types` and `tools/build-all.sh` exit cleanly with zero `sorry`.

## Phase 1 — Official Corpus Acquisition & Forensic Reconciliation (2026-12-09)
- Acquired official Legislative Department PDFs:
  - `sources/official/constitution_of_india_2026_en.pdf` (As on 10th September, 2026; 402 pages; up to 106th Amendment Act, 2023 + 2026 Kerala/Keralam alteration).
  - `sources/official/constitution_of_india_2026_diglot.pdf` (As on 1st May, 2026 Diglot Hindi-English).
  - All 114 Amendment Act PDFs in `sources/official/amendments/` + `amendment_acts_metadata.json`.
- Recorded 118 SHA-256 checksums in `sources/MANIFEST.sha256`.
- Implemented `pipeline/extract_official_pdf.py`, `pipeline/parse_constitution_ast.py`, and `pipeline/reconcile_official_pdf.py`.
- Reconciled 100% of TOC (26 Parts, 22 Chapters, 506 Articles, 12 Schedules, 3 Appendices, at that time) and cross-checked against `GSMS-B/constitution-of-india-json` (0 missing articles, 0 footnote leaks, 0 hyphenation join slips).
- Parsed 910 clauses, 735 sub-clauses, 176 provisos, 37 explanations, 693 schedule units, and 1,560 footnotes (at that time).

## Phase 2 — Lean 4 Structural Model & Kernel Reference Proofs (2026-12-09)
- Implemented `IndConst/Core/Structure.lean`, `Reference.lean`, `Rules.lean`, `Faults.lean`, and `IndexData.lean` (3,128 canonical `ProvisionNode`s in a pre-balanced BST, at that time).
- Implemented `pipeline/extract_references.py` extracting 1,188 typed references (757 internal, 322 self/relative, 87 historical, 22 external statute refs) and 17 structural/reference faults (at that time).
- Implemented `pipeline/generate_lean_phase2.py` generating 40 sharded Lean modules (`Preamble`, 26 Parts, 12 Schedules, `Appendices`), `AllValidRefs.lean`, and `ProvedFaults.lean`.
- Verified `./tools/build-all.sh` passes all 51 Lake build jobs with zero `sorry`/`admit`/`axiom`.

## Phase 3 — 100% Typed Semantic Rules Layer & Quote Fidelity (2026-12-09)
- Extracted **1,764 `TypedRule`s** (at that time) covering operative provisions with actors, modalities, numeric parameters, temporal bounds, conditions, definitions, and 320 override edges (`pipeline/extract_typed_rules.py`).
- Emitted 36 sharded Lean modules (`IndConst/Rules/RulesBatch01..36.lean`) and `IndConst/Proofs/RulesCoverage.lean` proving `totalTypedRuleCount = 1764` (`by rfl`) and `allRulesValid_hold` across all 1,764 rules (`by decide`) (at that time).
- Ran `tests/audit_quotes.py` achieving **100.0% exact verbatim quote match (1,764 / 1,764, 0 placeholders, 0 Lean mismatches)** against the AST (at that time).
- Updated `tools/build-all.sh` to strip string literals/comments before checking for `sorry`/`admit`/`axiom`; full 88-job `lake build` passed cleanly.

## Phase 4 — Exhaustive Five-Class Error Sweep, Adversarial Pass 2 & Origin Attribution (2026-12-09)
- Executed sweep across 506 Articles, 12 Schedules (704 schedule units, excluding the 3 Seventh Schedule list containers, in `references_and_nodes.json`), and 3 Appendices (`pipeline/audit_errors_pass1_pass2.py`; Hindi text not examined, English edition only).
- Confirmed **50 cataloged entries** (15 Semantic, 14 Reference, 9 Temporal, 7 Designation, 5 Textual; 16 Substantive/Loophole, 22 Structural, 12 Slip) with AST quote verification (at that time) and root-cause/origin/patch attribution in `dist/grokbot_bundle/faults_catalog.json` and `.csv`.
- Falsified and archived **14 Pass 1 candidates** in `dist/grokbot_bundle/rejected_candidates_audit.json`.
- Built the **1st–106th Amendment Hygiene Scorecard** in `dist/grokbot_bundle/amendment_hygiene_scorecard.json` (identifying the 7th Amendment Act, 1956 as introducing 12 downstream breakage/omission defects, and the 99th, 42nd, 44th, 52nd, 97th, and 106th Amendments as major hygiene culprits).

## Phase 5 — 12-Module Mechanical Test Suite & 200+ Mutant Gate (2026-12-09)
- Implemented `IndConst/Core/MutationHelpers.lean` and `tests/mutation_harness.py` executing **304 live Lean 4 kernel runs** (240 mutant runs — 182 distinct, non-vacuous checker-input mutants across 4 classes — + 32 unmutated controls + 32 neutral edits) in 20.31s across 16 cores: **182 distinct, non-vacuous checker-input mutants (of 240 runs) all rejected, 100.0% control pass (32/32), 100.0% neutral-edit pass (32/32)** (at that time).
- Implemented `tests/recheck_faults.py` independent clean-room fault recomputation: **17/17** agreement (at that time) with `IndConst/Proofs/ProvedFaults.lean`.
- Implemented `pipeline/run_mechanical_suite.py` running all **12 mechanical modules** (structure re-derivation, quote fidelity, broken refs & clustering, missing authority, NetworkX cycles/SCCs/chains, orphan analysis, duty holders, duty-vs-prohibition clashes, passed deadlines, defunct bodies) and exporting `dist/grokbot_bundle/mechanical_tests.json`.

## Phase 6 — Deep Indian Extensions & BillLint Walkthroughs (2026-12-09)
- Implemented `IndConst/Core/StateMachines.lean` formalizing 6 constitutional mechanisms: Art. 368 self-amendment, Art. 110(3) Money Bill bypass, Arts. 123/213 Ordinance re-promulgation loop, Arts. 352/356/358/359/360 Emergency matrix, Tenth Schedule anti-defection & 2/3 merger arithmetic, and Art. 200 pocket-veto window.
- Implemented `IndConst/Proofs/Overrides.lean` proving `mutual_nonObstante_cycle_exists` across the 26 constitution-wide non-obstante clauses and kernel-verifying the Zombie Text Inventory (`zombie_art31C_invalidated`, `zombie_njac_invalidated`, `zombie_tribunals_invalidated`, `zombie_sch10_para7_invalidated`).
- Implemented `IndConst/Proofs/Loopholes.lean` proving 8 kernel-checked theorems including `art368_self_amendment_reachable`, `art110_money_bill_bypasses_rajya_sabha`, `art123_ordinance_repromulgation_unbounded`, `art359_protects_art20_art21`, `sch10_speaker_delay_unbounded`, `sch10_merger_two_thirds_boundary`, `art200_pocket_veto_unbounded`, and `art171_threshold_unsatisfiable_lt_120`.
- Implemented `IndConst/BillLint/Engine.lean`, `HistoricalActLint.lean` (replaying the 7th Amendment Act, 1956 flagging 7 `INACTIVE_REF` errors and passing cleanly with `[]` once fixed), and `ModernBillLint.lean` (linting the 106th Amendment Act, 2023 and passing cleanly with `[]` once patched). (demo on hand-built slices; text issues are hand-recorded, not detected — corrected 10 Dec, SW-031/SW-032)
- Verified full 95-job `./tools/build-all.sh` passes with zero `sorry`/`admit`/`axiom`.

## Phase 7 — Grokbot Bundle Compilation, Schema Validation & Final Audit (2026-12-09)
- Compiled all Grokbot deliverables in `dist/grokbot_bundle/`: `GROKBOT_PUBLISH_MANIFEST.json`, `summary_metrics.json`, `faults_catalog.json` & `.csv`, `rejected_candidates_audit.json`, `mechanical_tests.json`, `amendment_hygiene_scorecard.json`, `override_and_citation_graph.json`, `loopholes_and_state_machines.json`, `articles_health_index.json`, `editorial_report.md`, `legislative_memorandum.md`, `SUGGESTIONS_AND_DISCOVERIES.md`, and 9 strict JSON Schemas in `dist/grokbot_bundle/schemas/`.
- Added `tests/validate_bundle.py` and `tests/test_suite.py`; verified JSON Schema pass, CSV parity, cross-artifact consistency, and presence of all 35 cited Lean theorem symbols (at that time) in compiled `.olean` artifacts.
- Verified full `./tools/build-all.sh` (95 Lean jobs, zero `sorry`/`admit`/`axiom`) and `pytest` pass cleanly after all final edits.

## Post-Audit Expansion & Cleanup (2026-12-09)
- Fixed visual-row baseline clustering in `pipeline/extract_official_pdf.py` (fixing 129 superscript-offset pairs such as Art. 16(4A), Art. 368, and First Schedule entries) and removed a duplicated append block in `parse_footnotes_block` (780 unique footnotes at that time).
- Prevented Roman item leakage into alphabetical sub-clauses in `pipeline/parse_constitution_ast.py` (3,109 clean Lean `ProvisionNode`s, 1,765 `TypedRule`s with 100.0% AST quote fidelity) (at that time).
- Added `IndConst/Proofs/SemanticContradictions.lean` and wired all extension/BillLint modules into `IndConst.lean` (96 Lake jobs), expanding Tier 1 Lean 4 kernel-proved faults from 22 to 35 out of 50 (at that time; subsequently re-graded under independent audit tiers).
- Cleaned `amendment_hygiene_scorecard.json` titles and dates (filtering `SOR` duplicates, portal upload timestamps, and trailing enforcement prose; adding #37/#78/#101 metadata).
- Expanded `dist/grokbot_bundle/editorial_report.md`, `SUGGESTIONS_AND_DISCOVERIES.md`, and `legislative_memorandum.md` (complete 50-fault drafting schedule).
- Re-verified `./tools/build-all.sh` (96 jobs, zero `sorry`), `tests/mutation_harness.py` (182 distinct, non-vacuous checker-input mutants of 240 runs rejected, 32/32 controls, 32/32 neutral edits), `tests/validate_bundle.py`, and `pytest`.

## Current Computed State (2026-12-10, `tools/compute_metrics.py`)
- **Corpus & Nodes (`references_and_nodes.json`):** 3,135 `ProvisionNode`s (1 Preamble, 26 Parts, 23 Chapters, 506 Articles, 877 Clauses, 670 Sub-clauses, 177 Provisos, 38 Explanations, 95 Items, 12 Schedules / 704 schedule units, 3 Appendices) and 783 footnotes parsed (`pages_clean.json`).
- **Cross-References & Lean Proofs:** 1,260 extracted refs (725 internal, 338 self/relative, 83 external statute, 114 historical); 705 valid internal refs in `AllValidRefs` (1,240 total valid refs); **16** reference-graph faults proved in `IndConst/Proofs/ProvedFaults.lean` over the encoded data (13 `inactiveRef`, 2 `levelSlip`, 1 `missingSubdivision`); **271** `theorem` declarations under `IndConst/`.
- **Typed Rules & PDF Quote Check (`sources/normalized/quote_audit_report.json`):** 1,759 `TypedRule`s (310 override edges). PDF quote check: **1,435 of 1,759** strict verbatim (`L0`), **317** words-in-order (`L2`: 59, `L3`: 184, `L4`: 74), **7** short whole-unit entries, **0** quotes flagged unverifiable (**1,759** total matched), and **0** `not_found`; matching is scoped to the source node's own text window in the PDF (with a counted page-span fallback) and seeded controls (100 one-word deletions, 55 adjacent splices) all fail to match.
- **Cataloged Findings & Audit Tiers (`dist/grokbot_bundle/faults_catalog.json`):** **50** cataloged entries (**1** `T1`, **22** `T2`, **10** `T3`, **4** `T4`, **13** `Withdrawn`), plus **14** Pass-2 refuted candidates (`rejected_candidates_audit.json`).
- **Verification Gates:** 182 distinct, non-vacuous checker-input mutants (of 240 runs) all rejected; these test that the checker functions reject altered inputs, not the corpus data or the generated Lean (`32/32` controls, `32/32` neutral edits in `mutation_results.json`), **16/16** clean-room fault re-check agreement (`recheck_faults_report.json`), 106 amendments scored.
- **Footnote-Only Text Policy (`SW-064`):** `ProvisionNode`s, cross-references, and `TypedRule`s are extracted only from body-printed provisions; footnote-only State-specific insertions such as Sixth Schedule paragraphs `3A` and `3B` (Assam-only, printed pp. 284–285 / physical pp. 315–316, fn. 2) have no nodes, refs, or rules (whereas body-printed `20BA` and `20BB` on printed p. 308 / physical p. 339 are nodes). The sole exception is `R-1766` on `art/370`, which is retained from the C.O. 273 footnote text (printed p. 231 / physical p. 262; Appendix III printed p. 371 / physical p. 402) because it is the live operative text of Art. 370.

