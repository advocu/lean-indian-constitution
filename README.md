# Formal Verification of the Constitution of India in Lean 4

An open-source, kernel-checked structural and logical audit of the **Constitution of India** (Legislative Department official English edition as on 10th September, 2026, incorporating up to the Constitution (One Hundred and Sixth Amendment) Act, 2023 and the Kerala (Alteration of Name) Act, 2026) in **Lean 4 (`v4.33.0`)**.

- **Single-Instrument Scope:** Constitution of India ONLY (Preamble, 26 Parts, 22 Chapters, 506 Articles including alphanumeric insertions and omitted tombstones, 868 Clauses, 670 Sub-clauses, 177 Provisos, 38 Explanations, 12 Schedules / 706 schedule units, and 3 Appendices). External statutes are typed as `ExternalStatuteRef`.
- **Zero `sorry` / No Custom Axioms:** **217** `theorem` declarations under `IndConst/` compile with zero `sorry`/`admit` and no custom axioms; only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`); Classical.choice is used by 165 of 217 theorem declarations under IndConst/ (computed by tools/compute_metrics.py --axioms, 10 Dec 2026).
- **3,124 Canonical Lean Nodes & 1,753 `TypedRule`s:** PDF quote check (`sources/normalized/quote_audit_report.json`): **1,428 of 1,753** strict verbatim (`L0`), **317** words-in-order (`L2`: 57, `L3`: 185, `L4`: 75), **7** short whole-unit entries, **1** quote flagged unverifiable (`R-1013`, art 367(4), stars only), **1,752** total matched, and **0** `not_found`; matching is restricted to the source node's page span and seeded controls (100 one-word deletions, 55 adjacent splices) all fail to match.
- **15 Proved Reference-Graph Faults & 50 Cataloged Entries:** **15** reference-graph faults proved in `IndConst/Proofs/ProvedFaults.lean` over the encoded data (12 `inactiveRef`, 2 `levelSlip`, 1 `missingSubdivision`), **711** valid internal references in `AllValidRefs` (**1,228** total valid references), and **50** cataloged entries graded by audit tier (**1** `T1`, **22** `T2`, **10** `T3`, **4** `T4`, **13** `Withdrawn`), plus **14** Pass-2 refuted candidates archived in `dist/grokbot_bundle/rejected_candidates_audit.json`.
- **182 Distinct Non-Vacuous Checker-Input Mutants Rejected:** 182 distinct, non-vacuous checker-input mutants (of 240 runs) all rejected; these test that the checker functions reject altered inputs, not the corpus data or the generated Lean (`32/32` controls passed, `32/32` neutral edits passed), plus **15/15** clean-room fault re-check agreement (`tests/recheck_faults.py`).

## Repository Structure

```text
├── IndConst/
│   ├── Core/           # Types, balanced IndexTree, Reference, Rules, Faults, StateMachines, MutationHelpers
│   ├── Parts/          # Sharded structural + reference modules (Preamble, Part01..Part22, 04A, 09A, 09B, 14A)
│   ├── Schedules/      # Sharded Schedule 1..12 modules + enabling-Article checks
│   ├── Appendices/     # Appendices I–III
│   ├── Rules/          # 36 sharded TypedRule modules (1,753 rules)
│   ├── Proofs/         # AllValidRefs, ProvedFaults, RulesCoverage, Overrides, Loopholes, SemanticContradictions
│   └── BillLint/       # Lean 4 Amendment Bill Linter (Engine, HistoricalActLint, ModernBillLint)
├── pipeline/           # Official PDF extractor, AST parser, reconciler, reference/rule extractors, 12-module suite
├── tests/              # mutation_harness.py, recheck_faults.py, audit_quotes.py, validate_bundle.py, pytest suite
├── sources/            # Official Amendment Acts, normalized AST/JSONs, and SHA-256 manifest
└── dist/grokbot_bundle/# Schema-validated JSONs/CSV, 9 JSON Schemas, editorial_report.md, legislative_memorandum.md
```

## Build & Verification

```bash
# 1. Build all 96 Lean 4 targets and verify zero sorry/admit/axiom
./tools/build-all.sh

# 2. Run quote fidelity, clean-room fault recheck, and JSON Schema / .olean symbol validation
.venv/bin/pytest -v

# 3. Run the 304-run Lean kernel checker-input mutation harness (240 mutant runs, 182 distinct non-vacuous + 32 controls + 32 neutral edits)
.venv/bin/python tests/mutation_harness.py
```

## Key Deliverables (`dist/grokbot_bundle/`)

- [`editorial_report.md`](dist/grokbot_bundle/editorial_report.md) — Long-form investigative technical essay.
- [`legislative_memorandum.md`](dist/grokbot_bundle/legislative_memorandum.md) — Neutral drafting dossier covering all 50 cataloged entries with minimal remedial patches.
- [`SUGGESTIONS_AND_DISCOVERIES.md`](dist/grokbot_bundle/SUGGESTIONS_AND_DISCOVERIES.md) — Engineering extensions, 2026 PDF discoveries, and Phase 2 statutory roadmap.
- [`faults_catalog.json`](dist/grokbot_bundle/faults_catalog.json) & [`faults_catalog.csv`](dist/grokbot_bundle/faults_catalog.csv) — Searchable database of all 50 cataloged entries.
- [`amendment_hygiene_scorecard.json`](dist/grokbot_bundle/amendment_hygiene_scorecard.json) — 1st–106th Amendment hygiene audit.
- [`mechanical_tests.json`](dist/grokbot_bundle/mechanical_tests.json) — Complete results for all 12 mechanical verification modules.
- [`GROKBOT_PUBLISH_MANIFEST.json`](dist/grokbot_bundle/GROKBOT_PUBLISH_MANIFEST.json) — Deployment and route manifest.
