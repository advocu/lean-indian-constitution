# Technical Drafting Memorandum: Structural, Cross-Reference, and Textual Cleanup of the Constitution of India

**Prepared For:** Parliament of India, Ministry of Law and Justice (Legislative Department), and the Law Commission of India  
**Scope:** Constitution of India (Official Text as on 10th September, 2026)  
**Nature of Submission:** Neutral, non-partisan, mechanically verified technical drafting dossier  

---

## 1. Purpose and Scope

This memorandum catalogues **50 mechanically verified drafting, cross-reference, temporal, designation, and textual defects** identified through an exhaustive formal verification of the **Constitution of India** in **Lean 4** (`v4.33.0`). No external Acts of Parliament or State Legislatures are examined herein, and no policy positions are advocated; every proposed patch is a minimal, neutral housekeeping correction preserving settled constitutional intent and binding Supreme Court Constitution Bench declarations.

---

## 2. Priority I — Substantive & Zombie Text Reconciliation (Judicial Invalidations & Uncommenced Provisions)

### 2.1 Remove Judicially Invalidated ("Zombie") Text Still Printed in Operative Articles
1. **Articles 124A, 124B, 124C and NJAC Amendments (`arts. 124, 127, 128, 217, 222, 224, 224A, 231`):**  
   - *Origin:* Constitution (Ninety-ninth Amendment) Act, 2014 (struck down in toto in *SCAORA v. Union of India*, AIR 2016 SC 117).  
   - *Lean Proofs:* `IndConst.Proofs.zombie_njac_invalidated`, `fault_F_0003_holds`, `fault_F_0004_holds`, `fault_F_0005_holds`.  
   - *Minimal Patch:* Enact a housekeeping Constitution Amendment formally omitting arts. 124A–124C and restoring pre-2014 text across arts. 124, 127, 128, 217, 222, 224, 224A, and 231.
2. **Article 31C:**  
   - *Origin:* 42nd Amendment Act, 1976, s. 4 (*Minerva Mills*, 1980) and 25th Amendment Act, 1971, s. 3 (*Kesavananda Bharati*, 1973).  
   - *Lean Proof:* `IndConst.Proofs.zombie_art31C_invalidated`.  
   - *Minimal Patch:* Restore `"the principles specified in clause (b) or clause (c) of article 39"` and delete the invalidated conclusive-declaration clause.
3. **Articles 323A(2)(d) and 323B(3)(d):**  
   - *Origin:* 42nd Amendment Act, 1976, s. 46 (*L. Chandra Kumar*, 1997).  
   - *Lean Proof:* `IndConst.Proofs.zombie_tribunals_invalidated`.  
   - *Minimal Patch:* Delete the exclusion of High Court writ jurisdiction under articles 226 and 227.
4. **Tenth Schedule, Paragraph 7:**  
   - *Origin:* 52nd Amendment Act, 1985, s. 6 (*Kihoto Hollohan*, 1992). Note also missing `*7.` footnote on p. 379 of the 2026 PDF.  
   - *Lean Proof:* `IndConst.Proofs.zombie_sch10_para7_invalidated`.  
   - *Minimal Patch:* Formally omit Paragraph 7 of the Tenth Schedule.
5. **Part IXB (Articles 243ZH–243ZT):**  
   - *Origin:* 97th Amendment Act, 2011, s. 4 (*Union of India v. Rajendra N. Shah*, 2021).  
   - *Minimal Patch:* Either obtain State ratification under art. 368(2) proviso or restrict Part IXB expressly to multi-State co-operative societies and Union territories, and add an editorial footnote reflecting the 2021 judgment.

### 2.2 Resolve Uncommenced Amendment Limbo & Territorial Definition Contradictions
- **Article 22(4) & (7) (`44th Amendment Act, 1978, s. 3`):** Uncommenced for 48 years (`fault_F_0002_holds`). Either notify commencement or formally repeal s. 3.
- **Articles 152 and 308:** Both still exclude `"the State of Jammu and Kashmir"` despite C.O. 273 (Appendix III) and First Schedule UT Entry 8. Omit the obsolete exclusion.
- **Article 171(1):** Resolve the numeric impossibility (`<= 1/3` Assembly vs `>= 40`) for Assemblies with `< 120` members (`IndConst.Proofs.art171_threshold_unsatisfiable_lt_120`).

---

## 3. Priority II — Dangling & Dead-Letter Cross-References (`1956–2020`)

| Provision | Dead / Inactive Target | Origin Instrument | Minimal Remedial Patch |
| :--- | :--- | :--- | :--- |
| `art/323B(2)(f)` | `art/329A` (omitted 1978) | 44th Amendment, s. 36 | Omit `"or article 329A"`. |
| `art/370(1)(a)` | `art/238` (repealed 1956) | 7th Amendment, s. 29 & Sch. | Delete `"the provisions of article 238 shall not apply"` alongside C.O. 273 cleanup. |
| `art/372(3)(b)` | `art/382` / `art/382(1)` (omitted 1956) | 7th Amendment, s. 29 & Sch. | Repeal spent transitional sub-clause `(b)`. |
| `art/392(3)` | `art/391` (omitted 1956) | 7th Amendment, s. 29 & Sch. | Repeal spent reference to article 391. |
| `art/394` | `arts. 379, 380, 388, 391` (omitted 1956) | 7th Amendment, s. 29 & Sch. | Add editorial/saving annotation preserving historical commencement record. |
| `art/312A(3)-(4)` | `art/314` (omitted 1972) | 28th Amendment, ss. 2–3 | Mark spent or self-contain historical reference. |
| `art/81(1)` & `art/170(1)` | `art/331` & `art/333` (expired 25-1-2020) | 104th Amendment, 2019 | Omit spent `arts. 331, 333` and delete `"Subject to article 331/333"`. |
| `art/170(1)` | `arts. 371F–371-I` (30/40-seat Assemblies) | 36th/53rd/55th/56th Amendments | Insert saving pointer `"Subject to the provisions of Part XXI"`. |

---

## 4. Priority III — Textual, Editorial & Designation Corrections

1. **`art/243ZH(b)` (`97th Amendment, 2011`):** Delete redundant trailing `"to"` in `"to which ... is entrusted to;"` (absent in Diglot Hindi text).
2. **`art/335` Proviso (`82nd Amendment, 2000`):** Replace `"shall prevent in making of any provision"` with `"shall prevent the making of any provision"`, and replace `"matters or promotion"` with `"matters of promotion"` (confirmed by Diglot Hindi `"आरक्षण के मामलों में"`).
3. **`art/334A` (`106th Amendment, 2023`):** Correct marginal heading `"Reservation of seats for women take effect"` to `"to take effect"` and `"foregoing provision"` to `"foregoing provisions"`.
4. **`art/330A` & pp. 223–224 Footnotes (`2026 Official PDF`):** Insert standard `.— ` separator after `"House of the People."` before `"(1)"` and clean interleaved `"(date yet (w.e.f. 16-4-2026). to be notified)."` footnotes.
5. **Level Slips & Designation Consistency:**
   - `art/7` proviso: `"clause (b) of article 6"` → `"sub-clause (b) of article 6"`.
   - `art/305`: `"sub-clause (ii) of clause (6) of article 19"` → `"item (ii) of clause (6) of article 19"`.
   - `sch/7/list/II/entry/51`: `"sub-paragraph (b) of this entry"` → `"item (b) of this entry"`.
   - `sch/2` header: standardize `"164 (5)"`, `"125"`, `"221"` → `"125(1)"`, `"164(5)"`, `"221(1)"`.
   - Harmonize hyphenation between TOC and body for `243-I`, `243-O`, `243Z-I`, `243Z-O`, `371-I`.

---

## 5. Priority IV — Spent Transitional Provisions (`1955–1973`)

Enact a periodic **Constitutional Transitional Repeal Schedule** identifying spent fixed-window provisions (`arts. 273, 336, 337, 343(2), 344(1), 349, 369, 371A(2), 378A`) so readers and automated legal systems can distinguish active constitutional mandates from historical transitional clauses.

---

## 6. Recommendation on Pre-Enactment Verification

Adopt an automated pre-introduction **Constitution Amendment Bill Linter** modeled on `IndConst/BillLint/` inside the Legislative Department drafting workflow. Every Bill amending, substituting, or omitting an Article or Schedule would be verified mechanically against the constitutional reference graph before introduction in Parliament, eliminating accidental dangling pointers, level slips, and substitution-seam errors at zero legislative cost.
