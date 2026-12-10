# Autonomous Discoveries, Engineering Innovations & Phase 2 Roadmap

## 1. Unexpected Discoveries in the Official 2026 Legislative Department Corpus

1. **2026 Updates Already Reflected in the Official September 2026 PDF:**
   - The official PDF (`As on 10th September, 2026`, `constitution_of_india_2026_en.pdf`) incorporates the **Kerala (Alteration of Name) Act, 2026 (18 of 2026)** changing `"Kerala"` to `"Keralam"` in Art. 31A(2)(a)(i) and First Schedule Entry 5 / Fourth Schedule Entry 15.
   - It records the **Supreme Court (Number of Judges) Amendment Act, 2026 (14 of 2026)** raising the footnote statutory bench cap to `"thirty-seven"` (w.e.f. 16-5-2026), while bare Art. 124(1) still prints `"seven"`.
   - It reflects the **16-4-2026 commencement notification** for the 106th Amendment Act, 2023—leaving a real editorial artifact on pp. 223–224 where `(w.e.f. 16-4-2026).` was pasted inside `(date yet to be notified).`.
2. **English Drafting Slips in Arts. 335 and 243ZH(b) (Hindi text not examined; English edition only):**
   - `art/335` Proviso (82nd Amendment, 2000) prints `"shall prevent in making of"` and `"matters or promotion"`.
   - `art/243ZH(b)` (97th Amendment, 2011) prints `"to which ... is entrusted to;"`.
3. **Missing Footnote for Struck-Down Tenth Schedule Para 7 (`*7.`):**
   - On p. 379 of the September 2026 PDF, Paragraph 7 is marked `*7.`, yet the footnote block on p. 379 is empty (`footnotes: []`), leaving readers with an orphaned asterisk.
4. **TOC vs. Body Article ID Hyphenation Split:**
   - The Table of Contents prints `243-I`, `243-O`, `243Z-I`, `243Z-O`, and `371-I` with hyphens, while the body headings and internal cross-references print `243I`, `243O`, `243ZI`, `243ZO`, and `371I` without hyphens.
5. **PDF Superscript Baseline-Ordering Trap & Bootstrap Dataset Gaps:**
   - PyMuPDF splits superscript footnote markers (e.g., `3[in matters of promotion...` in Art. 16(4A), `368.`, and First Schedule entries) into separate line objects with slightly higher `y0` coordinates than left-side text on the same baseline, scrambling 129 line pairs unless clustered by visual row and sorted left-to-right.
   - Forensic reconciliation (`pipeline/reconcile_official_pdf.py`) caught real defects in `GSMS-B/constitution-of-india-json` (footnote leakage inside Art. 103, dropped sub-clauses in Art. 72, truncated Art. 31A, and truncated Art. 393), confirming why direct PyMuPDF geometric extraction from the official PDF was indispensable.

## 2. Lean 4 Engineering Extensions Implemented

- **Pre-Balanced `IndexTree` (`IndConst/Core/Structure.lean` & `IndexData.lean`):** Encoding all **3,124** `ProvisionNode`s as a balanced binary search tree reduced kernel check times across all 40 sharded modules and 36 `RulesBatch` files to seconds.
- **Direct Kernel Proofs for Semantic & Temporal Contradictions (`IndConst/Proofs/SemanticContradictions.lean`):** Encodes kernel-checked theorems covering the Art. 152/308 vs. First Schedule UT Entry 8 Jammu & Kashmir contradiction (`T2`), the Art. 171(1) numeric threshold (`T1`, `COI-025`), and the 8 spent transitional provisions (`T2`). Independent audit grading of the 50 cataloged entries: **1 `T1`**, **22 `T2`**, **10 `T3`**, **4 `T4`**, and **13 `Withdrawn`**.
- **`O(log N)` Tree Mutation Operators (`IndConst/Core/MutationHelpers.lean`):** `setStatus` and `treeWithout` allowed our 304-run mutation harness (`tests/mutation_harness.py`) to test status flips and subdivision drops directly inside Lean's kernel (run of 10 Dec 2026, 2 workers, about 79 s; 182 distinct, non-vacuous checker-input mutants of 240 runs all rejected—testing that the checker functions reject altered inputs, not the corpus data or the generated Lean).
- **String/Comment-Aware `sorry` Guard (`tools/build-all.sh`):** Because Article 2 literally uses the English word `"admit"` (`"Parliament may by law admit into the Union..."`), naive `grep` flagged Article 2's `verbatimQuote`! A Lean lexer-aware comment/string stripper enforces zero `sorry`/`admit`/`axiom` cleanly without false positives.

## 3. Phase 2 Roadmap: Formalizing Indian Statutory Codes

Building on `IndConst/`, a Phase 2 study can apply the exact same Lean 4 architecture (strictly isolating each statutory instrument in its own namespace) to:
1. **Criminal Law Triplet (2023/2024):** *Bharatiya Nyaya Sanhita (BNS)*, *Bharatiya Nagarik Suraksha Sanhita (BNSS)*, and *Bharatiya Sakshya Adhiniyam (BSA)*—checking cross-reference integrity against repealed IPC/CrPC/IEA schedules and internal section-renumbering slips.
2. **Taxation & Federal GST:** *Central Goods and Services Tax Act, 2017*, *IGST Act, 2017*, and *Income-tax Act*—formalizing rate-cap arithmetic, threshold conditions, and constitutional Art. 246A / 279A / Seventh Schedule vires edges.
3. **Electoral Law:** *Representation of the People Acts, 1950 & 1951*—linking disqualification rules directly to Articles 102, 191, and Tenth Schedule state machines.
