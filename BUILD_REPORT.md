# BUILD_REPORT: Lean build baseline

Date: 9 Dec 2026, about 10:05 PM IST (Asia/Calcutta). Author: Lemma.
Repo: advocu/lean-indian-constitution (private), clone /workspace/lean-constitution/src.
Branch: `lemma/build-baseline` (local only, not pushed). Commit: `2e13df224f5b20f213a0971e40ed54bece6fb7d3` ("Sync GROKBOT_PUBLISH_MANIFEST counts (3,109 nodes, 1,765 rules) and repo_url", 9 Dec 2026 9:29 PM IST).
Working tree before this report: clean. This file is the only new file in src. Not committed.

## Toolchain
- elan 4.5.0 (36ddaff58 2026-11-30), installed user-local with the official elan-init.sh `-y --default-toolchain none`.
- src/lean-toolchain: `leanprover/lean4:v4.33.0`.
- `lean --version`: Lean (version 4.33.0, x86_64-unknown-linux-gnu, commit d8b18978322de05a8f3dba51ef03cf5461676c17, Release)
- `lake --version`: Lake version 5.0.0-src+d8b1897 (Lean version 4.33.0)
- No Mathlib: lake-manifest.json has `"packages": []`. `lake exe cache get` skipped.

## Results

| Check | Command | Result |
|---|---|---|
| Lean build (full, after `lake clean`) | `lake clean && lake build` | PASS, exit 0, "Build completed successfully (96 jobs).", wall 120 s |
| Lean build (first run) | `lake build` | PASS, exit 0, 96 jobs (wall time not captured: /usr/bin/time absent) |
| Repo script | `bash tools/build-all.sh` (unchanged) | PASS, exit 0: lake build "96 jobs" + "OK: Zero sorry/admit/axiom across all Lean code in IndConst/" (cached build, 2 s) |
| Quote fidelity | `.venv/bin/python tests/audit_quotes.py` | PASS: 1765/1765 exact verbatim matches, 0 placeholders, 0 mismatches |
| Clean-room fault recheck | `.venv/bin/python tests/recheck_faults.py` | PASS: 17 lean / 17 cleanroom, 17 exact matches |
| Bundle validation | `.venv/bin/python tests/validate_bundle.py` | PASS: 8 schemas OK, CSV 50 rows match, 40 cited Lean symbols found in oleans, "ALL PHASE 7 VALIDATION GATES PASSED!" |
| pytest | `.venv/bin/pytest -v -p no:cacheprovider tests` | PASS: 3 passed in 0.35 s |
| Mutation harness | `.venv/bin/python tests/mutation_harness.py` | PASS: 304 runs; mutants 240/240 rejected; controls 32/32; neutral edits 32/32; 25.2 s |

Warnings: 0 (grep -i warning on both build logs). Errors: 0.
Progress lines: each build log has 94 lines of the form "✔ [n/96]", numbered 2 to 95. Jobs [1/96] and [96/96] are not printed; lake's own summary says 96 jobs. The repo has 94 library .lean files (IndConst.lean + 93 under IndConst/), plus lakefile.lean.

Side effect: `tests/mutation_harness.py` rewrote the tracked file `sources/normalized/mutation_results.json` (610 changed lines, timing fields only; identical to the committed version once fields ending in "seconds" are ignored). I saved the rewritten copy to /workspace/lean-constitution/build-logs/mutation_results.after-run.json and restored the tracked file with `git checkout --`. Tree is clean apart from this report.

Environment note: the repo expects `.venv/bin/python` (tools/build-all.sh, README), but `.venv` was absent. I created `src/.venv` (gitignored) with Python 3.13.5 and installed pytest, jsonschema, networkx, pymupdf. WORKLOG says the original used Python 3.14.10.

CI: no `.github/` directory, so no CI workflow commands to run.
Not run: pipeline/*.py (they regenerate data under sources/ and dist/).

## sorry / admit / axiom grep (Lean sources, excluding .lake)
- `rg -n -i 'sorry|admit|axiom' --glob '*.lean'`: 1 hit, `IndConst/Rules/RulesBatch01.lean:16`, the English word "admit" inside the verbatim quote of Art 2 ("Parliament may by law admit into the Union...").
- Word-boundary counts: sorry 0, admit 1 (the quote above), axiom 0. native_decide 0, unsafe 0, opaque 0.
- tools/build-all.sh string/comment-aware check: "OK: Zero sorry/admit/axiom across all Lean code in IndConst/".
- Theorem/lemma declarations: 123.

## #print axioms
Scratch file outside the repo: /workspace/lean-constitution/axiom-check/AxiomsAll.lean (`import IndConst` + one `#print axioms` per theorem), run with `lake env lean`. Covered all 123 theorems. Exit 0.

Tally over all 123 theorems:

| Axioms | Theorems |
|---|---|
| propext, Classical.choice, Quot.sound | 113 |
| none | 6 |
| propext | 3 |
| propext, Quot.sound | 1 |
| sorryAx or any other axiom | 0 |

Headline theorems. How chosen: every Lean symbol the survey (repo-survey.md section 5) ties to one of the 50 findings, the aggregate `provedFaults_hold`, all 17 `fault_F_00xx_holds` in IndConst/Proofs/ProvedFaults.lean (director asked for 3 to 5 from that file; all 17 are listed), the other Proofs/BillLint theorems, and the two count theorems.

| Theorem | Axioms |
|---|---|
| IndConst.Proofs.provedFaults_hold | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.fault_F_0001_holds ... fault_F_0017_holds (17 theorems) | propext, Classical.choice, Quot.sound (each) |
| IndConst.Proofs.art368_self_amendment_reachable | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.art110_money_bill_bypasses_rajya_sabha | none |
| IndConst.Proofs.art123_ordinance_repromulgation_unbounded | propext |
| IndConst.Proofs.art359_protects_art20_art21 | none |
| IndConst.Proofs.sch10_speaker_delay_unbounded | propext |
| IndConst.Proofs.sch10_merger_two_thirds_boundary | none |
| IndConst.Proofs.art200_pocket_veto_unbounded | propext |
| IndConst.Proofs.art171_threshold_unsatisfiable_lt_120 | propext, Quot.sound |
| IndConst.Proofs.nonObstante_provisions_exist | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.mutual_nonObstante_cycle_exists | none |
| IndConst.Proofs.zombie_art31C_invalidated | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.zombie_njac_invalidated | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.zombie_tribunals_invalidated | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.zombie_sch10_para7_invalidated | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.art152_art308_jk_contradiction_with_sch1 | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.art80_cap_exceeds_sch4_headroom | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.art170_min60_vs_part21_exception_gap | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.spent_transitional_windows_still_inForce | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.sch2_header_pinpoint_targets_inForce | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.allValidConstitutionRefs_hold | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.allRulesValid_hold | propext, Classical.choice, Quot.sound |
| IndConst.Proofs.totalTypedRuleCount_eq | none |
| IndConst.constitutionIndex_size | none |
| IndConst.BillLint.Historical.pre1956_is_clean | propext, Classical.choice, Quot.sound |
| IndConst.BillLint.Historical.seventhAmendment_introduces_7_faults | propext, Classical.choice, Quot.sound |
| IndConst.BillLint.Historical.seventhAmendment_fixed_clean | propext, Classical.choice, Quot.sound |
| IndConst.BillLint.Modern.amendment106_actual_flags_2_issues | propext, Classical.choice, Quot.sound |
| IndConst.BillLint.Modern.amendment106_fixed_clean | propext, Classical.choice, Quot.sound |

No theorem depends on sorryAx or on any axiom outside propext, Classical.choice, Quot.sound. This says the proofs are kernel-clean. It does not say the encoded data is faithful to the official text (see survey section 6).

## Antigravity CLI
`/home/box/.local/bin/agy` exists; `agy --version` gives `1.5.26`. Not run on the repo.

## Open problems (baseline, not fixed here)
1. Known data bugs queued for step 3: Art 368(4)/(5) marked inForce; children of uncommenced Art 22(4) marked inForce; amendment footnotes copied from parents onto 1,178 child records; node/rule count drift in WORKLOG.
2. Most "proved" findings are `by decide` over the encoded index. Whether the theorem states the finding itself is for Doubt to tier.
3. The two official Constitution PDFs (constitution_of_india_2026_en.pdf, _diglot.pdf) are gitignored and absent; sources/MANIFEST.sha256 lists them. audit_quotes.py compares against the normalized AST, not the PDF, so quote fidelity to the PDF itself is not re-verified here.

## Logs
- /workspace/lean-constitution/build-logs/baseline-clean-20261209.log (full clean build)
- /workspace/lean-constitution/build-logs/baseline-20261209-215748.log (first build)
- /workspace/lean-constitution/build-logs/build-all-20261209.log
- /workspace/lean-constitution/build-logs/check-*.log (tests)
- /workspace/lean-constitution/build-logs/print-axioms-all-20261209.log (all 123 theorems)


## Step 3 (final state)

- Capped build: `rc=0`, 97 jobs, 0 warnings (fresh full build at `41d70d7`: 779 s, peak 3.66 GB; later builds peaked 3.84 GB at most).
- Python / verification gates: `pytest` 21 passed; `audit_quotes` 1759/1759; `audit_node_text` 3072/3084 matched with 12 known allowlisted nodes; `check_bracket_footnotes` pass (60/60 controls); `check_stated_numbers` pass; `validate_bundle` pass; `recheck_faults` 16/16.
- Axioms: standard only (`propext`, `Classical.choice`, `Quot.sound`; no custom axioms, no `sorry`).
- Theorem counts:
  - Source declarations at HEAD (`^(private )?(protected )?theorem ` across `IndConst/**/*.lean`): **276** (includes the auto-generated rule and coverage theorems).
  - `dist/grokbot_bundle/summary_metrics.json` (`verification_gates`): `lean_theorems_count = 276` (declared theorems), `theorems_declared_total = 276` (declared theorems), `theorems_total = 224` (theorems that have a `#print axioms` line scanned; `theorems_axiom_check_scope = "theorem declarations under IndConst/"`), `theorems_using_classical_choice = 172`.
  - Historical `lean_theorems_count` from `git show <hash>:dist/grokbot_bundle/summary_metrics.json`: `17dca8d` -> `223`, `7588a2e` -> `224`, `41d70d7` -> `271` (+47 from `JKClaims.lean`), `905025a` -> `276` (+5 from `SW-024`). Earlier 217/223 figures quoted (e.g., by the reviewer) were the declared-theorem count at earlier commits (217 at `7cb5779`-era, 223 at `afe28db`/`17dca8d`, 224 at `7588a2e`, 271 at `41d70d7`, 276 at `905025a`) before `JKClaims` (+47) and `SW-024` (+5).
  - Note on `Classical.choice`: the `172` figure in the docs (`theorems_using_classical_choice`) was computed at `7588a2e` (over the 224 `#print axioms`-scanned theorems) before `JKClaims` and `SW-024` added theorems and is stale by up to a few theorems (`compute_metrics.py` ran with `--no-rerun`).
- Source PDF: `sources/official/constitution_of_india_2026_en.pdf` is not in git; sha256 `c2e0f5f7a670d362038190d6792a688a37c25b3918b62f924cb7fe7444ae2608` (prefix `c2e0f5f7`).
- Commits (`git log --oneline 17dca8d..HEAD`, 21 commits):
  - `02e0dfc` SW-023: derive judiciallyStruckDown from PDF footnote wording; OPEN comments for 323A(2)(d), 323B(3)(d)
  - `905025a` SW-024: Tenth Schedule para 4(2) merger threshold on the legislature party, for all values (printed p347 / physical p378)
  - `5a51ce2` SW-024: Rename legislatureSize to legislaturePartySize in TenthSchState and qualifiesAsMerger
  - `d050a78` SW-023: Rename remaining zombie_*_invalidated theorems to *_status_is_struckDown and sync pipeline/bundle references
  - `f379691` SW-016: Classify app/II and app/III refs to art/370 as historical (art/334(a) inForce to 2030)
  - `617aaa9` SW-015: Populate schedule unit and proviso titles in references_and_nodes.json and Lean nodes
  - `a7a2434` SW-034: Narrow snip.endswith(gap_str) to exact art/368/cl/2/scl/e ratification tail and add art/368 end-cut controls
  - `df848a4` SW-017: Trim art/368/cl/2/scl/e before ratification tail (kept on proviso/1) and allow proviso suffix in audit_node_text
  - `1b563f7` SW-034: Add target clause PDF page comments next to M1/M2 in ModernBillLint.lean
  - `1d88611` SW-033: Record setNodeStatus/omitNode on absent ProvisionId in BillState.missingTargets and emit UNKNOWN_TARGET in lintBill
  - `8c4b9bb` SW-034: Encode M1/M2 clause targets (art/330/cl/2, art/332/cl/3) with .clause in ModernBillLint and add LEVEL_SLIP example
  - `fc03253` SW-080: Catch quotes flagged, proved_faults_by_kind, JSON Schemas, 304-run/mutant runs, Pass-2 refuted in check_stated_numbers.py
  - `01bde94` SW-064: Document footnote-only text policy (sch/6/para/3A,3B omitted vs R-1766 retained) in README.md and WORKLOG.md
  - `53ba409` SW-045: Update IndexData.lean header comment dynamically from sorted_nodes count (3,135)
  - `621470e` SW-087: node-text audit anchors start and end; seeded controls (last sibling, 1-/3-word end cuts, 2-word start cut)
  - `9a54034` SW-079: shrink node-text allowlist 16 -> 12
  - `f1e4d82` SW-004/006/002/001/088: 99th Amdt status, Part IXB ids, art/367 cl 4, derived struck-down, Part/Ch provenance
  - `2856ba2` recheck_faults: resolve "clause (X) of that article" (art/376 cl 2 -> art/217 cl 1)
  - `41d70d7` COI-023/024: JKClaims.lean, low-memory real-claim theorems (printed p70, p173, p253-262, p231, p371)
  - `7588a2e` Fix splice leak; SW-092; SW-089; check Art 366 cl26-30 rules (p257-258)
  - `80f3544` WIP b13 data fixes (NOT green: 1 quote-matcher control fails)
- Open items:
  - `SW-023` (partial): `art/323A(2)(d)` and `art/323B(3)(d)` struck-down status hand-listed (no PDF invalidation note on printed pp. 183–185).
  - `SW-028`: emergency durations/approvals (Arts. 352, 356, 360) not modelled.
  - `SW-029`: Tenth Schedule paras 2 and 6 member-disqualification model incomplete.
  - `SW-030`: Art. 200 first proviso ("as soon as possible") not modelled.
  - `art/334(b)`: 70-year window ended 26-1-2020 (printed pp. 192–193 / physical pp. 223–224 fn. 1), still encoded `inForce`.
  - Remaining low/partial audit items: `SW-001` (non-star/non-footnoted hand lists), `SW-020` (heuristic rule fields), `SW-040`–`SW-042` (summary/WORKLOG count/definition discrepancies), `SW-054` (7 allowlisted bracket residuals), `SW-079` (12 allowlisted node-text entries), `art31C_struck_words_still_printed` span (ii) past 320-char cap, checker-only mutants, and 13 withdrawn findings (`COI-001, 002, 006, 007, 008, 010, 026, 027, 028, 029, 046, 048, 050`).
