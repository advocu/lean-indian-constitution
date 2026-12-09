# Formal Verification of the Constitution of India in Lean 4

An exhaustive, open-source, kernel-checked formal verification and structural audit of the **Constitution of India** (Legislative Department official edition as on 10th September, 2026, incorporating up to the Constitution (One Hundred and Sixth Amendment) Act, 2023 and the Kerala (Alteration of Name) Act, 2026) in **Lean 4 (`v4.33.0`)**.

- **Strict Single-Instrument Scope:** Constitution of India ONLY (Preamble, 26 Parts, 22 Chapters, 506 Articles including alphanumeric insertions and omitted/repealed tombstones, 856 Clauses, 667 Sub-clauses, 177 Provisos, 38 Explanations, 12 Schedules / 703 units, and 3 Appendices). External statutes are explicitly typed as `ExternalStatuteRef`.
- **Zero `sorry` / Zero `axiom`:** All **96 Lake build jobs** compile cleanly with zero `sorry`, `admit`, or unchecked axioms.
- **3,109 Canonical Lean Nodes & 1,765 `TypedRule`s:** **100.0% verbatim quote fidelity** (`1,765 / 1,765`) against the official September 2026 PDF.
- **50 Confirmed Constitutional Defects:** **35** proved directly in the Lean 4 kernel (`ProvedFaults`, `Overrides`, `Loopholes`, `SemanticContradictions`), plus **14** Pass-2 falsified candidates archived in `dist/grokbot_bundle/rejected_candidates_audit.json`.
- **240/240 Proof Mutants Rejected:** 304 live Lean kernel runs (`240` mutants rejected, `32/32` controls passed, `32/32` neutral edits passed) and **100.0% (17/17)** clean-room fault re-check agreement.

## Repository Structure

```text
├── IndConst/
│   ├── Core/           # Types, balanced IndexTree, Reference, Rules, Faults, StateMachines, MutationHelpers
│   ├── Parts/          # Sharded structural + reference modules (Preamble, Part01..Part22, 04A, 09A, 09B, 14A)
│   ├── Schedules/      # Sharded Schedule 1..12 modules + enabling-Article checks
│   ├── Appendices/     # Appendices I–III
│   ├── Rules/          # 36 sharded TypedRule modules (1,765 rules)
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

# 3. Run the 304-run Lean kernel proof mutation harness (240 mutants + 32 controls + 32 neutral edits)
.venv/bin/python tests/mutation_harness.py
```

## Key Deliverables (`dist/grokbot_bundle/`)

- [`editorial_report.md`](dist/grokbot_bundle/editorial_report.md) — Long-form investigative technical essay.
- [`legislative_memorandum.md`](dist/grokbot_bundle/legislative_memorandum.md) — Neutral drafting dossier covering all 50 confirmed faults with minimal remedial patches.
- [`SUGGESTIONS_AND_DISCOVERIES.md`](dist/grokbot_bundle/SUGGESTIONS_AND_DISCOVERIES.md) — Engineering extensions, 2026 PDF discoveries, and Phase 2 statutory roadmap.
- [`faults_catalog.json`](dist/grokbot_bundle/faults_catalog.json) & [`faults_catalog.csv`](dist/grokbot_bundle/faults_catalog.csv) — Searchable database of all 50 confirmed defects.
- [`amendment_hygiene_scorecard.json`](dist/grokbot_bundle/amendment_hygiene_scorecard.json) — 1st–106th Amendment hygiene audit.
- [`mechanical_tests.json`](dist/grokbot_bundle/mechanical_tests.json) — Complete results for all 12 mechanical verification modules.
- [`GROKBOT_PUBLISH_MANIFEST.json`](dist/grokbot_bundle/GROKBOT_PUBLISH_MANIFEST.json) — Deployment and route manifest.
