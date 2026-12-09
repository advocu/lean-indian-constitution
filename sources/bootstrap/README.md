---
title: Constitution of India JSON
pretty_name: Constitution of India JSON (2026 Edition)
license: cc-by-4.0
language:
  - en
tags:
  - constitution-of-india
  - indian-constitution
  - indian-law
  - indian-legal
  - constitution
  - legal
  - law
  - legal-nlp
  - bare-act
  - india
  - government
  - public-domain
size_categories:
  - n<1K
configs:
  - config_name: articles
    data_files: articles.jsonl
    default: true
  - config_name: schedules
    data_files: schedules.jsonl
  - config_name: appendices
    data_files: appendices.jsonl
  - config_name: full
    data_files: CONSTITUTION_DATASET.json
---

<div align="center">

<h1 align="center">🇮🇳 The Constitution of India</h1>
<h3 align="center">Official English Text — Clean Flat Structured Dataset (2026 Edition)</h3>
<p align="center"><i>Incorporating all constitutional amendments through the Constitution (One Hundred and Sixth Amendment) Act, 2023</i></p>

<img src="assets/poster.png" alt="Constitution of India Dataset Poster" width="100%" style="border-radius: 12px; margin-top: 12px; margin-bottom: 16px; box-shadow: 0 8px 24px rgba(0,0,0,0.15);" />

<p align="center">
  <img src="https://img.shields.io/badge/Articles-506%20Records-blue?style=for-the-badge&logo=readme&logoColor=white" alt="506 Articles" />
  <img src="https://img.shields.io/badge/Schedules-12%20Complete-indigo?style=for-the-badge" alt="12 Schedules" />
  <img src="https://img.shields.io/badge/Appendices-3%20Orders-purple?style=for-the-badge" alt="3 Appendices" />
  <img src="https://img.shields.io/badge/Source-Official%20Government%20PDF-success?style=for-the-badge&logo=adobeacrobatreader&logoColor=white" alt="Official PDF" />
  <img src="https://img.shields.io/badge/License-CC--BY%204.0-amber?style=for-the-badge" alt="CC-BY 4.0" />
</p>

</div>

---

## 📖 About This Dataset

This repository provides an authoritative, clean, and structured digital dataset of the **Constitution of India** (as on **1st May, 2026**). It incorporates all constitutional amendments through the landmark **106th Amendment Act, 2023** (Nari Shakti Vandan Adhiniyam — Women's Reservation).

### Why This Dataset Was Created & How It Is Useful

- **Optimized for AI Agents & LLMs:** Built specifically for automated legal reasoning, AI agents, question answering, and statutory analysis without messy OCR errors or broken page boundaries.
- **Clean Separation of Text and Amendment Notes:** The operative constitutional text is strictly isolated in `text`, while historical notes, insertion dates (`w.e.f.`), and statutory amendments are neatly placed in `editorial_notes`. This prevents AI models and RAG pipelines from confusing footnotes with substantive law.
- **Hierarchical Context for RAG:** Every article preserves its exact Part number, Part title, Chapter, and Section grouping, making it easy to create rich metadata embeddings for semantic search.
- **Standardized Unicode & Typography:** All proprietary PDF glyphs (such as Private Use Area footnote asterisks) have been converted to universal UTF-8, and broken line-end hyphenations have been repaired.

---

## 📦 What Is Included in This Repository

You can access and download files individually depending on your project needs without needing to download large visual assets:

| File | Size | Description |
| :--- | :---: | :--- |
| **[`articles.jsonl`](articles.jsonl)** | ~800 KB | **506 Articles** in line-delimited JSON format. Ideal for tabular viewers, pandas, and training pipelines. |
| **[`CONSTITUTION_DATASET.json`](CONSTITUTION_DATASET.json)** | ~1 MB | **Master Document.** Contains full metadata, Preamble, complete Table of Contents, 506 Articles, 12 Schedules, and 3 Appendices in one structured JSON object. |
| **[`schedules.jsonl`](schedules.jsonl)** | ~150 KB | **12 Schedules** (First through Twelfth), covering States, Oaths, Tribal Areas, and Legislative Lists. |
| **[`appendices.jsonl`](appendices.jsonl)** | ~30 KB | **3 Appendices** (Appendix I: 100th Amendment Act 2015 Land Boundary Agreement, Appendix II: C.O. 272 Order 2019, Appendix III: C.O. 273 Declaration under Article 370). |
| **[`The Constitution of India in English 2026.pdf`](The%20Constitution%20of%20India%20in%20English%202026.pdf)** | ~3.9 MB | **Official Source PDF.** Published by the Ministry of Law and Justice, Government of India. Included for complete provenance and offline reference. |
| **[`assets/poster.png`](assets/poster.png)** | ~3.7 MB | Widescreen cover banner for the dataset card. |

---

## ⚡ Lightweight Download (Get Only What You Need)

If you only need the dataset files and do **not** want to download the 3.9 MB PDF or 3.7 MB poster image, you can download specific files directly:

### Option A: Using Python (`huggingface_hub`)

```python
from huggingface_hub import hf_hub_download

# Download only the flat articles (~800 KB)
articles_file = hf_hub_download(
    repo_id="GSMS-B/constitution-of-india-json",
    filename="articles.jsonl",
    repo_type="dataset"
)

# Or download only the complete master JSON (~1 MB)
master_json = hf_hub_download(
    repo_id="GSMS-B/constitution-of-india-json",
    filename="CONSTITUTION_DATASET.json",
    repo_type="dataset"
)
```

### Option B: Direct Download via `curl` / `wget`

```bash
# Download only articles.jsonl
curl -O https://huggingface.co/datasets/GSMS-B/constitution-of-india-json/resolve/main/articles.jsonl

# Download only master JSON
curl -O https://huggingface.co/datasets/GSMS-B/constitution-of-india-json/resolve/main/CONSTITUTION_DATASET.json
```

---

## 🚀 Quickstart & Usage

### 1. Load with Hugging Face `datasets`

```python
from datasets import load_dataset

# Load articles (default split)
dataset = load_dataset("GSMS-B/constitution-of-india-json", "articles")
print(dataset["train"][20])  # View Article 21 (Protection of life and personal liberty)

# Load schedules
schedules = load_dataset("GSMS-B/constitution-of-india-json", "schedules")
print(schedules["train"][6]) # Seventh Schedule (Union, State, Concurrent Lists)

# Load appendices
appendices = load_dataset("GSMS-B/constitution-of-india-json", "appendices")
```

### 2. Load with `pandas`

```python
import pandas as pd

# Load flat articles directly into a DataFrame
df = pd.read_json("articles.jsonl", lines=True)

# Filter Fundamental Rights (Part III)
fundamental_rights = df[df["part_number"] == "III"][["article_number", "article_title", "text"]]
print(fundamental_rights.head())
```

### 3. Load with Standard Python (`json`)

```python
import json

with open("CONSTITUTION_DATASET.json", "r", encoding="utf-8") as f:
    constitution = json.load(f)

# Access Preamble
print("Preamble:", constitution["preamble"]["text"])

# Search an Article by Number
art_map = {a["article_number"]: a for a in constitution["articles"]}
print(art_map["370"]["article_title"])
```

---

## 📐 Schema Reference

### Articles Schema (`articles.jsonl` / `articles` array)

```json
{
  "article_number": "21A",
  "article_title": "Right to education",
  "part_number": "III",
  "part_title": "FUNDAMENTAL RIGHTS",
  "chapter_number": null,
  "chapter_title": null,
  "section_title": "Right to Freedom",
  "text": "The State shall provide free and compulsory education to all children of the age of six to fourteen years in such manner as the State may, by law, determine.]",
  "editorial_notes": "1. Ins. by the Constitution (Eighty-sixth Amendment) Act, 2002, s. 2 (w.e.f. 1-4-2010)."
}
```

| Field | Type | Description |
| :--- | :--- | :--- |
| `article_number` | `string` | Standard identifier as a string (preserves lettered/hyphenated articles like `"21A"`, `"243-I"`, `"330A"`). |
| `article_title` | `string` | Marginal heading / title of the article. |
| `part_number` | `string` | Roman numeral identifier of the Part (`"I"` through `"XXII"`). |
| `part_title` | `string` | Official name of the parent Part. |
| `chapter_number` | `string \| null` | Chapter number within the Part, if applicable. |
| `chapter_title` | `string \| null` | Chapter title, if applicable. |
| `section_title` | `string \| null` | Sub-heading / thematic grouping (e.g., `"Right to Equality"`, `"Right to Freedom"`). |
| `text` | `string` | Verbatim constitutional text of the article. |
| `editorial_notes` | `string \| null` | Amendment history, footnote numbers, and effective dates (`w.e.f.`). |

### Schedules Schema (`schedules.jsonl`)

| Field | Type | Description |
| :--- | :--- | :--- |
| `schedule_number` | `string` | Name of the Schedule (e.g. `"First"`, `"Seventh"`, `"Twelfth"`). |
| `schedule_title` | `string` | Descriptive title of the Schedule. |
| `text` | `string` | Verbatim constitutional text and legislative tables. |

### Appendices Schema (`appendices.jsonl`)

| Field | Type | Description |
| :--- | :--- | :--- |
| `appendix_number` | `string` | Roman numeral (`"I"`, `"II"`, `"III"`). |
| `appendix_title` | `string` | Descriptive title of the constitutional order or agreement. |
| `text` | `string` | Verbatim text of the Presidential Order or Land Boundary Agreement. |

---

## 🏛️ Official Source & Authenticity

- **Source Document:** *The Constitution of India [As on 1st May, 2026]*
- **Publishing Authority:** Legislative Department, Ministry of Law and Justice, Government of India.
- **Source File Included:** `The Constitution of India in English 2026.pdf`
- **Source SHA-256 Checksum:**
  ```text
  5b1a6b7632eeaee87f50d6e04e97dfbf3bbaa9e0984f30b9ab5e283881291642
  ```

---

## 📜 Licensing & Attribution

- **Primary Source:** Ministry of Law and Justice, Legislative Department, Government of India.
- **Dataset Compilation & Schema:** Released under the **Creative Commons Attribution 4.0 International License (CC-BY 4.0)**.
- **Public Legal Heritage:** The Constitution of India and its statutory amendments constitute public legal heritage of the Republic of India.

---

## 📚 Citation

If you use this dataset in legal tech research, academic publications, or AI applications, please cite:

```bibtex
@dataset{constitution_of_india_json_2026,
  author       = {GSMS-B},
  title        = {The Constitution of India JSON: Clean Flat Article Dataset (2026 Edition)},
  year         = {2026},
  publisher    = {Hugging Face},
  version      = {1.0.0},
  url          = {https://huggingface.co/datasets/GSMS-B/constitution-of-india-json}
}
```
