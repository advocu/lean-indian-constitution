# Formal Verification of the Constitution of India in Lean 4

An open-source, kernel-checked structural and logical audit of the **Constitution of India** (Legislative Department official English edition as on 10th September, 2026, incorporating up to the Constitution (One Hundred and Sixth Amendment) Act, 2023 and the Kerala (Alteration of Name) Act, 2026) in **Lean 4 (`v4.33.0`)**.

- **Single-Instrument Scope:** Constitution of India ONLY (Preamble, 26 Parts, 23 Chapters, 506 Articles including alphanumeric insertions and omitted tombstones, 877 Clauses, 670 Sub-clauses, 177 Provisos, 38 Explanations, 12 Schedules / 704 schedule units, and 3 Appendices). External statutes are typed as `ExternalStatuteRef`.
- **Zero `sorry` / No Custom Axioms:** **276** `theorem` declarations under `IndConst/` compile with zero `sorry`/`admit` and no custom axioms; only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`); Classical.choice is used by 172 of 276 theorem declarations under IndConst/ (computed by tools/compute_metrics.py --axioms, 10 Dec 2026).
- **3,135 Canonical Lean Nodes & 1,759 `TypedRule`s:** PDF quote check (`sources/normalized/quote_audit_report.json`): **1,435 of 1,759** strict verbatim (`L0`), **317** words-in-order (`L2`: 59, `L3`: 184, `L4`: 74), **7** short whole-unit entries, **0** quotes flagged unverifiable, **1,759** total matched, and **0** `not_found`; matching is scoped to the source node's own text window in the PDF (with a counted page-span fallback) and seeded controls (100 one-word deletions, 55 adjacent splices) all fail to match.
- **16 Proved Reference-Graph Faults & 50 Cataloged Entries:** **16** reference-graph faults proved in `IndConst/Proofs/ProvedFaults.lean` over the encoded data (13 `inactiveRef`, 2 `levelSlip`, 1 `missingSubdivision`), **703** valid internal references in `AllValidRefs` (**1,240** total valid references), and **50** cataloged entries graded by audit tier (**1** `T1`, **22** `T2`, **10** `T3`, **4** `T4`, **13** `Withdrawn`), plus **14** Pass-2 refuted candidates archived in `dist/grokbot_bundle/rejected_candidates_audit.json`.
- **182 Distinct Non-Vacuous Checker-Input Mutants Rejected:** 182 distinct, non-vacuous checker-input mutants (of 240 runs) all rejected; these test that the checker functions reject altered inputs, not the corpus data or the generated Lean (`32/32` controls passed, `32/32` neutral edits passed), plus **16/16** clean-room fault re-check agreement (`tests/recheck_faults.py`).

## Repository Structure

```text
├── IndConst/
│   ├── Core/           # Types, balanced IndexTree, Reference, Rules, Faults, StateMachines, MutationHelpers
│   ├── Parts/          # Sharded structural + reference modules (Preamble, Part01..Part22, 04A, 09A, 09B, 14A)
│   ├── Schedules/      # Sharded Schedule 1..12 modules + enabling-Article checks
│   ├── Appendices/     # Appendices I–III
│   ├── Rules/          # 36 sharded TypedRule modules (1,759 rules)
│   ├── Proofs/         # AllValidRefs, ProvedFaults, RulesCoverage, Overrides, Loopholes, SemanticContradictions
│   └── BillLint/       # Lean 4 Amendment Bill Linter (Engine, HistoricalActLint, ModernBillLint)
├── pipeline/           # Official PDF extractor, AST parser, reconciler, reference/rule extractors, 12-module suite
├── tests/              # mutation_harness.py, recheck_faults.py, audit_quotes.py, validate_bundle.py, pytest suite
├── sources/            # Official Amendment Acts, normalized AST/JSONs, and SHA-256 manifest
└── dist/grokbot_bundle/# Schema-validated JSONs/CSV, 9 JSON Schemas, editorial_report.md, legislative_memorandum.md
```

## Build & Verification

### Building on a fresh clone

1. Install `elan` and the Lean toolchain pinned in [`lean-toolchain`](lean-toolchain) (`leanprover/lean4:v4.33.0`).
2. Set up the Python virtual environment (`.venv`) with the packages used by the pipeline and test suite (`pytest`, `jsonschema`, `pymupdf`, `networkx`, `psutil`, `pyyaml`, `tabulate`):

```bash
python3 -m venv .venv
.venv/bin/pip install pytest jsonschema pymupdf networkx psutil pyyaml tabulate
```

3. Run Lean builds and guarded Python scripts through the memory-cap watchdogs in `tools/`:

```bash
# Capped Lean build (6 GB RSS limit, LEAN_NUM_THREADS=2, nice -n 10)
tools/capbuild.sh /tmp/capbuild.log 600

# Capped command wrapper for build-all.sh, metrics, mutation harness, or bundle compilation
tools/capcmd.sh /tmp/metrics.log 120 .venv/bin/python tools/compute_metrics.py --axioms
```

`tools/capbuild.sh` and `tools/capcmd.sh` export `WATCHDOG_CAPPED=1` and `WATCHDOG_PID=$$` (the watchdog shell's PID). Guarded Lean build and harness/metrics entrypoints (`tools/build-all.sh`, `tests/mutation_harness.py`, `tools/compute_metrics.py`, `pipeline/compile_grokbot_bundle.py`) verify both variables—including that `WATCHDOG_PID` is a live `capcmd.sh` or `capbuild.sh` ancestor process—and refuse to run (exit code `3`) otherwise.

```bash
# 1. Build all 96 Lean 4 targets and verify zero sorry/admit/axiom (under capcmd.sh)
tools/capcmd.sh /tmp/build-all.log 600 ./tools/build-all.sh

# 2. Run quote fidelity, clean-room fault recheck, and JSON Schema / .olean symbol validation
.venv/bin/pytest -v

# 3. Run the 304-run Lean kernel checker-input mutation harness (240 mutant runs, 182 distinct non-vacuous + 32 controls + 32 neutral edits)
MUTATION_WORKERS=2 tools/capcmd.sh /tmp/mutation.log 600 .venv/bin/python tests/mutation_harness.py
```

## Key Deliverables (`dist/grokbot_bundle/`)

- [`editorial_report.md`](dist/grokbot_bundle/editorial_report.md) — Long-form investigative technical essay.
- [`legislative_memorandum.md`](dist/grokbot_bundle/legislative_memorandum.md) — Neutral drafting dossier covering all 50 cataloged entries with minimal remedial patches.
- [`SUGGESTIONS_AND_DISCOVERIES.md`](dist/grokbot_bundle/SUGGESTIONS_AND_DISCOVERIES.md) — Engineering extensions, 2026 PDF discoveries, and Phase 2 statutory roadmap.
- [`faults_catalog.json`](dist/grokbot_bundle/faults_catalog.json) & [`faults_catalog.csv`](dist/grokbot_bundle/faults_catalog.csv) — Searchable database of all 50 cataloged entries.
- [`amendment_hygiene_scorecard.json`](dist/grokbot_bundle/amendment_hygiene_scorecard.json) — 1st–106th Amendment hygiene audit.
- [`mechanical_tests.json`](dist/grokbot_bundle/mechanical_tests.json) — Complete results for all 12 mechanical verification modules.
- [`GROKBOT_PUBLISH_MANIFEST.json`](dist/grokbot_bundle/GROKBOT_PUBLISH_MANIFEST.json) — Deployment and route manifest.

## Corpus Policy: Footnote-Only Text

- **Body-printed provisions only for `ProvisionNode`s:** Structural nodes, cross-references, and typed rules are extracted only from provisions printed in the main body of the official English PDF (`sources/official/constitution_of_india_2026_en.pdf`). State-specific insertions printed solely inside editorial footnotes—specifically Sixth Schedule paragraphs `3A` and `3B` (Assam-only insertions in footnote 2 to paragraph 3, printed pp. 284–285 / physical pp. 315–316)—are omitted from `ProvisionNode`s, references, and rules (unlike body-printed paragraphs `20BA` and `20BB` on printed p. 308 / physical p. 339, which are nodes).
- **Exception for live operative Art. 370 text (`R-1766`):** In the official PDF (printed p. 231 / physical p. 262), the operative C.O. 273 replacement text of Art. 370 is printed in the footnote (`See Appendix III`, `C.O. 273`; full declaration in Appendix III on printed p. 371 / physical p. 402). Because this is the sole live constitutional text of Art. 370, rule `R-1766` on `art/370` is retained from that footnote text.

