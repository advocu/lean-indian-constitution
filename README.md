# Lean 4 Encoding & Structural Audit of the Constitution of India

An open-source Lean 4 encoding of the Constitution of India (official English text as on 10 Sep 2026), with machine-checked structural checks and a separately tiered audit of the findings. Only one catalogued finding, COI-025, is graded as proved in Lean.

- **Single-Instrument Scope:** Constitution of India ONLY (Preamble, 26 Parts, 23 Chapters, 506 Articles including alphanumeric insertions and omitted tombstones, 877 Clauses, 670 Sub-clauses, 177 Provisos, 38 Explanations, 12 Schedules / 704 schedule units, and 3 Appendices). External statutes are typed as `ExternalStatuteRef`.
- **Zero `sorry` / No Custom Axioms:** **276** `theorem` declarations under `IndConst/` compile with zero `sorry`/`admit` and no custom axioms; only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`); 178 of the 234 theorems that can currently be checked with `#print axioms` use `Classical.choice` (276 declared; 42 `private` theorems are not yet checked).
- **3,135 Canonical Lean Nodes & 1,759 `TypedRule`s:** PDF quote check (`sources/normalized/quote_audit_report.json`): **1,435 of 1,759** strict verbatim (`L0`), **317** words-in-order (`L2`: 59, `L3`: 184, `L4`: 74), **7** short whole-unit entries, **0** quotes flagged unverifiable, **1,759** total matched, and **0** `not_found`; matching is scoped to the source node's own text window in the PDF (with a counted page-span fallback) and seeded controls (100 one-word deletions, 55 adjacent splices) all fail to match.
- **16 Reference-Graph Faults & 50 Cataloged Entries:** **16** reference-graph faults stated as Lean theorems in `IndConst/Proofs/ProvedFaults.lean` over the encoded data (13 `inactiveRef`, 2 `levelSlip`, 1 `missingSubdivision`) — these are structural checks over the encoded data, not graded findings — alongside **703** valid internal references in `AllValidRefs` (**1,240** total valid references), and **50** cataloged entries graded by audit tier (**1** `T1`, **22** `T2`, **10** `T3`, **4** `T4`, **13** `Withdrawn`; see [Audit Tiers](#audit-tiers) and [`dist/grokbot_bundle/faults_catalog.json`](dist/grokbot_bundle/faults_catalog.json)), plus **14** Pass-2 refuted candidates archived in `dist/grokbot_bundle/rejected_candidates_audit.json`.
- **182 Distinct Non-Vacuous Checker-Input Mutants Rejected:** 182 distinct, non-vacuous checker-input mutants (of 240 runs) all rejected; these test that the checker functions reject altered inputs, not the corpus data or the generated Lean (`32/32` controls passed, `32/32` neutral edits passed), plus **16/16** clean-room fault re-check agreement (`tests/recheck_faults.py`).

## How this was made

This project was built by Suyash Verma with a team of Grok Bot agents: a build agent (Lemma), a separate AI auditor on the same team (Doubt), and a docs agent (Vyakhya). Google Antigravity wrote the Lean and pipeline code under their written direction. Suyash Verma owns the project and decides what is published; the commit history was consolidated under his name at publication.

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

## Audit Tiers

All 50 cataloged entries are graded in [`dist/grokbot_bundle/faults_catalog.json`](dist/grokbot_bundle/faults_catalog.json):

| Tier | Count | Meaning |
|---|---|---|
| `T1` | 1 | Statement proved in Lean matches the claim (`COI-025` only) |
| `T2` | 22 | Proved over the encoded data; claim rests on a reading |
| `T3` | 10 | Official note or judicial record |
| `T4` | 4 | Model-based reading |
| `Withdrawn` | 13 | Retracted during audit (listed below) |

## Known open items

### Open sweep items & status gaps
- `SW-001`: struck-down status for `art/323A/cl/2/scl/d` and `art/323B/cl/3/scl/d` is hand-listed in `pipeline/parse_constitution_ast.py` because the PDF carries no invalidation note on printed pp. 183–185 / physical pp. 214–216.
- `SW-002`: `art/367/cl/4` is marked `ceasedToOperate`, which is not supported by the PDF (printed p. 227 / physical p. 258 fn. 5 only says the clause was added by C.O. 272, and C.O. 273 on printed p. 371 / physical p. 402 does not mention Art. 367 or C.O. 272).
- `SW-020`: `TypedRule` `actor`, `modality`, and `overrideEdges` fields are heuristic (about 11 of 25 sampled rules had wrong actor/modality tags; underlying rule-metadata data is unchanged).
- `SW-071`: `tests/audit_quotes.py` matches quotes inside each node's own text window, but 5 of 747 wider same-article placements still pass.
- `SW-079`: `tests/audit_node_text.py` passes with 12 entries still allowlisted.
- `SW-087`: `tests/audit_node_text.py` catches interior edits, but a one-word cut at the start of a node can still pass.
- `SW-090`: `art/371D/cl/5` is marked `judiciallyStruckDown`, while its proviso is still marked `inForce` despite the printed note (physical p. 271) stating that clause (5) and its proviso were declared unconstitutional and void.
- `SW-099`: the `Known open items` list in `README.md` was incomplete and partly stale (updated here).
- `SW-028`: emergency durations and parliamentary approvals (Arts. 352(4)–(6), 356(3)–(5), 360(2)–(3)) are not modelled.
- `SW-029`: Tenth Schedule paras 2 and 6 `stillMemberInBareText` model is incomplete (any Speaker decision is treated as disqualified unless merger; para 2 grounds absent).
- `SW-030`: Art. 200 first proviso ("as soon as possible") is not modelled (`governorExceededBareTextDeadline` returns `false` for all constructors).
- `SW-040`: schedule-unit count and definition discrepancies across summary documents and `WORKLOG.md`.
- `SW-041`: `footnotes_parsed` count definition discrepancy across summary documents and `WORKLOG.md`.
- `SW-042`: cited theorem-symbol count discrepancy between `WORKLOG.md` (35) and `dist/grokbot_bundle/faults_catalog.json` (39 citations across 31 distinct symbols).
- `SW-080`: `tests/check_stated_numbers.py` misses some document figures.
- `SW-081`: `README.md` line 7 still mentions a "counted page-span fallback" for quote matching, whereas `scope_fallback_pages` is 0 and the fallback now fails unless allowlisted.
- `SW-082`: `tools/watchdog_guard.py` is an honesty check only, and `tools/capbuild.sh` header comments say `LEAN_NUM_THREADS=2` while the code defaults to `1`.
- `SW-096`: rule `R-1771` (`art/366/cl/26`, `"securities"` includes stock, printed p. 226 / physical p. 257) is dropped in the committed `sources/normalized/typed_rules.json` (1,759 rules); `art/366/cl/26` also absorbs trailing `* * *`, lacks fn. 1, and has no tombstone for omitted `(26A)`.
- `SW-097`: `tools/compute_metrics.py --axioms` exits 1 because it cannot resolve the 42 `private` theorems in `IndConst/Proofs/JKClaims.lean` (only 234 of 276 theorems can currently be checked with `#print axioms`).
- `SW-098`: 51 held footnotes in `tests/check_bracket_footnotes.py` sit on unlocated nodes and are not checked.
- `art/334(b)` (`art/334/scl/b`): 70-year window for Anglo-Indian nomination ended 26-1-2020 per printed pp. 192–193 / physical pp. 223–224 fn. 1 (104th Amendment Act, 2019, s. 2), still encoded `inForce` in `sources/normalized/references_and_nodes.json`.
- `art31C_struck_words_still_printed` covers span (i) only (span (ii) lies past the 320-char `verbatimQuote` cap); `tests/mutation_harness.py` tests checker functions on altered inputs rather than corpus-data edits.

### Withdrawn findings (13 of 50 cataloged entries)
- `COI-001` (Art 7 proviso `'clause (b) of article 6'`): The Constitution itself calls lettered divisions directly under an article "clauses" (Art 3 Expl. I, Art 33).
- `COI-002` (Art 22(7) cites uncommenced 22(4)): False — original Art 22(4) is in force; only its 44th Amendment s. 3 substitution is unnotified.
- `COI-006` (Art 305 `'sub-clause (ii) of clause (6) of article 19'`): The word `"item (i...)"` never occurs in the Constitution (0 hits); encoding artifact.
- `COI-007` (Art 312A(3) cites omitted Art 314): Text reads `"article 314 as originally enacted"`, a deliberate historical reference made by the 28th Amendment.
- `COI-008` (Art 312A(4) cites omitted Art 314): Text reads `"article 314 as originally enacted"`, a deliberate historical reference made by the 28th Amendment.
- `COI-010` (Art 370(1)(a) cites repealed Art 238): Under C.O. 273, every clause of Art 370 ceased to operate on 6-8-2019 except the new text.
- `COI-026` (Art 80 seat ceiling): Numbers are right — 12 nominated + `"not more than 238"` elected; Fourth Schedule prints `"Total [233]"`.
- `COI-027` (Art 124(1) `'seven other Judges'`): Text delegates (`"until Parliament by law prescribes a larger number"`), so a statutory figure above 7 is the design working.
- `COI-028` (Art 170(1) min 60 vs 30/40-seat States): Arts 371F, 371G, 371H, and 371-I each open `"Notwithstanding anything in this Constitution"`, overriding 170(1).
- `COI-029` (Mutual non-obstante `'cycle'`): An artifact of the encoding.
- `COI-046` (Art 3 Expl I `'clauses (a) to (e)'`): Text's own convention for lettered divisions directly under an article (same as Arts 33 and 7).
- `COI-048` (Sch 10 para 8 `'clause (b) of sub-paragraph (1)'`): Schedules consistently use `"clause (x) of sub-paragraph (n)"` (3 hits).
- `COI-050` (Second Schedule header): The theorem does not touch the claim, and the pinpoint claim is false.

