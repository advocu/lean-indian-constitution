#!/usr/bin/env python3
"""
Extract all ProvisionNodes, internal cross-references, external statute refs,
historical refs, relative pointers, and structural/reference fault candidates
from sources/normalized/constitution_ast.json.
Writes sources/normalized/references_and_nodes.json.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"

ORDINAL_WORDS = {
    "first": "1", "second": "2", "third": "3", "fourth": "4",
    "fifth": "5", "sixth": "6", "seventh": "7", "eighth": "8",
    "ninth": "9", "tenth": "10", "eleventh": "11", "twelfth": "12",
}

ROMAN_PARTS = {
    "I", "II", "III", "IV", "IVA", "V", "VI", "VII", "VIII", "IX", "IXA", "IXB",
    "X", "XI", "XII", "XIII", "XIV", "XIVA", "XV", "XVI", "XVII", "XVIII", "XIX",
    "XX", "XXI", "XXII",
}

EXTERNAL_STATUTE_PATTERNS = [
    r"Government of India Act,\s*1935",
    r"Indian Independence Act,\s*1947",
    r"Abolition of Privy Council Jurisdiction Act,\s*1949",
    r"General Clauses Act,\s*1897",
    r"Representation of the People Act[^,;\.\)]*(?:,\s*\d{4})?",
    r"States Reorganisation Act,\s*1956",
    r"[A-Z][A-Za-z\s\-]+Reorganisation Act,\s*\d{4}",
    r"Andhra State Act,\s*1953",
    r"State of [A-Z][A-Za-z]+ Act,\s*\d{4}",
    r"Bengal Eastern Frontier Regulation,\s*1873",
    r"Multi-State Co-operative Societies Act[^,;\.\)]*",
    r"Code of Civil Procedure[^,;\.\)]*",
    r"Code of Criminal Procedure[^,;\.\)]*",
    r"Bharatiya Nagarik Suraksha Sanhita[^,;\.\)]*",
    r"Bharatiya Nyaya Sanhita[^,;\.\)]*",
    r"Indian Penal Code",
    r"Companies Act[^,;\.\)]*",
    r"Banking Regulation Act[^,;\.\)]*",
    r"Delimitation Commission Act[^,;\.\)]*",
    r"Supreme Court \(Number of Judges\)[^,;\.\)]*",
    r"Constitution \(Application to Jammu and Kashmir\) Order,\s*1954",
    r"Prohibition of Simultaneous Membership Rules,\s*1950",
    r"Tripura Tribal Areas Autonomous District Council Act,\s*\d{4}",
]

HISTORICAL_PATTERNS = [
    r"immediately before the commencement of this Constitution",
    r"commencement of the Constitution \([^)]+\) Act,\s*\d{4}",
    r"before the commencement of this Constitution",
]

# Known 1950-era or later repealed/omitted sub-clauses still referenced or absent
# PDF p43 / printed p12: original cl. (4) in force; 44th Amdt s.3 substitution date yet to be notified
KNOWN_INACTIVE_SUBDIV_TARGETS = {
    "art/19/cl/1/scl/f": "omitted",   # Right to property omitted by 44th Amendment 1978
    # PDF p49 / printed p18, fn 4 and 6: art/31C/proviso/1 is inForce; struck parts are word-spans in main body
    "art/323A/cl/2/scl/d": "judiciallyStruckDown",
    "art/323B/cl/3/scl/d": "judiciallyStruckDown",
    "art/368/cl/4": "judiciallyStruckDown",  # PDF p260 / printed p229, fn 3, Minerva Mills AIR 1980 SC 1789
    "art/368/cl/5": "judiciallyStruckDown",  # PDF p260 / printed p229, fn 3, Minerva Mills AIR 1980 SC 1789
    "sch/10/para/3": "omitted",
    "sch/10/para/7": "judiciallyStruckDown",
}


def norm_art(raw: str) -> str:
    m = {"243I": "243-I", "243O": "243-O", "243ZI": "243Z-I", "243ZO": "243Z-O", "371I": "371-I"}
    return m.get(raw.strip(), raw.strip())


AMENDMENT_ACTION_TYPES = {"inserted", "substituted", "omitted", "repealed", "renumbered"}

NO_OWN_FOOTNOTE_PROV = {
    "origin_kind": "noOwnFootnote",
    "amendment_number": None,
    "amendment_year": 0,
    "amending_section": "",
    "action_type": "original",
    "effective_date": "",
    "raw_footnote_text": "",
}


def select_provenance(
    footnotes: list[dict],
    *,
    has_any_footnote_in_scope: bool,
    omitting_prov: dict | None = None,
) -> dict:
    if omitting_prov is not None:
        return omitting_prov
    if footnotes:
        for fn in footnotes:
            if fn.get("action_type") in AMENDMENT_ACTION_TYPES:
                return fn
        return footnotes[0]
    if not has_any_footnote_in_scope:
        return {"origin_kind": "original1950", "year": 1950, "action_type": "original"}
    return dict(NO_OWN_FOOTNOTE_PROV)


def build_nodes(ast: dict) -> tuple[list[dict], dict[str, dict]]:
    nodes: list[dict] = []

    def add(
        nid: str,
        level: str,
        parent_id: str | None,
        desig: str,
        title: str,
        status: str,
        part_id: str | None = None,
        prov: dict | None = None,
        footnotes: list[dict] | None = None,
    ):
        node = {
            "id": nid,
            "level": level,
            "parent_id": parent_id,
            "designation": desig,
            "title": title,
            "status": status,
            "part_id": part_id,
            "provenance": prov or dict(NO_OWN_FOOTNOTE_PROV),
            "footnotes": footnotes if footnotes is not None else [],
        }
        nodes.append(node)

    # Preamble
    pre_fns = ast["preamble"].get("provenance", [])
    add(
        "preamble", "preamble", None, "preamble", "Preamble", "inForce", None,
        select_provenance(pre_fns, has_any_footnote_in_scope=bool(pre_fns)),
        pre_fns,
    )

    # Parts
    for p in ast["parts"]:
        p_fns = p.get("provenance", [])
        add(
            p["id"], "part", None, p["part"], p.get("title") or f"Part {p['part']}", p["status"], p["id"],
            select_provenance(p_fns, has_any_footnote_in_scope=True),
            p_fns,
        )

    # Chapters
    for c in ast["chapters"]:
        c_fns = c.get("provenance", [])
        add(c["id"], "chapter", f"part/{c['part']}", c["chapter"], c["title"], "inForce", f"part/{c['part']}",
            select_provenance(c_fns, has_any_footnote_in_scope=True), c_fns)

    # Articles and subdivisions
    for a in ast["articles"]:
        parent = a["chapter"] or a["part"]
        art_has_any_fn = bool(a.get("provenance"))
        art_fns = a.get("own_footnotes", a.get("provenance", []))
        art_prov = select_provenance(
            art_fns,
            has_any_footnote_in_scope=art_has_any_fn,
            omitting_prov=a.get("omitting_provenance"),
        )
        add(a["id"], "article", parent, a["article"], a["title"], a["status"], a["part"], art_prov, art_fns)
        subs = a["subdivisions"]
        for cl in subs["clauses"]:
            cl_fns = cl.get("footnotes", [])
            cl_prov = select_provenance(cl_fns, has_any_footnote_in_scope=art_has_any_fn)
            if cl["id"] == "art/22/cl/4":
                # PDF p43 / printed p12: original cl. (4) in force; 44th Amdt s.3 substitution date yet to be notified
                cl_prov = {
                    "origin_kind": "original1950",
                    "amendment_number": None,
                    "amendment_year": 1950,
                    "amending_section": "",
                    "action_type": "original",
                    "effective_date": "1950-01-26",
                    "raw_footnote_text": cl_fns[0].get("raw_footnote_text", "") if cl_fns else "",
                }
            cl_st = cl.get("status", a["status"])
            add(cl["id"], "clause", a["id"], cl["label"].strip("()"), cl["label"], cl_st, a["part"], cl_prov, cl_fns)
            for it in cl.get("items", []):
                it_fns = it.get("footnotes", [])
                add(it["id"], "item", cl["id"], it["label"].strip("()"), it["label"], it.get("status", cl_st), a["part"],
                    select_provenance(it_fns, has_any_footnote_in_scope=art_has_any_fn), it_fns)
            for scl in cl["sub_clauses"]:
                scl_st = scl.get("status", cl_st)
                scl_fns = scl.get("footnotes", [])
                add(scl["id"], "subClause", cl["id"], scl["label"].strip("()"), scl["label"], scl_st, a["part"],
                    select_provenance(scl_fns, has_any_footnote_in_scope=art_has_any_fn), scl_fns)
                for it in scl.get("items", []):
                    it_fns = it.get("footnotes", [])
                    add(it["id"], "item", scl["id"], it["label"].strip("()"), it["label"], it.get("status", scl_st), a["part"],
                        select_provenance(it_fns, has_any_footnote_in_scope=art_has_any_fn), it_fns)
            for pv in cl["provisos"]:
                pv_fns = pv.get("footnotes", [])
                pv_title = f"{pv['label']}: {pv['text'][:60].strip()}" if pv.get("text") else pv["label"]
                add(pv["id"], "proviso", cl["id"], pv["label"], pv_title, pv.get("status", cl_st), a["part"],
                    select_provenance(pv_fns, has_any_footnote_in_scope=art_has_any_fn), pv_fns)
            for ex in cl["explanations"]:
                ex_fns = ex.get("footnotes", [])
                add(ex["id"], "explanation", cl["id"], ex["label"], ex["label"], ex.get("status", cl_st), a["part"],
                    select_provenance(ex_fns, has_any_footnote_in_scope=art_has_any_fn), ex_fns)
        for it in subs.get("items", []):
            it_fns = it.get("footnotes", [])
            add(it["id"], "item", a["id"], it["label"].strip("()"), it["label"], a["status"], a["part"],
                select_provenance(it_fns, has_any_footnote_in_scope=art_has_any_fn), it_fns)
        for scl in subs["sub_clauses"]:
            scl_fns = scl.get("footnotes", [])
            add(scl["id"], "subClause", a["id"], scl["label"].strip("()"), scl["label"], scl.get("status", a["status"]), a["part"],
                select_provenance(scl_fns, has_any_footnote_in_scope=art_has_any_fn), scl_fns)
            for it in scl.get("items", []):
                it_fns = it.get("footnotes", [])
                add(it["id"], "item", scl["id"], it["label"].strip("()"), it["label"], a["status"], a["part"],
                    select_provenance(it_fns, has_any_footnote_in_scope=art_has_any_fn), it_fns)
        for pv in subs["provisos"]:
            pv_fns = pv.get("footnotes", [])
            pv_title = f"{pv['label']}: {pv['text'][:60].strip()}" if pv.get("text") else pv["label"]
            add(pv["id"], "proviso", a["id"], pv["label"], pv_title, pv.get("status", a["status"]), a["part"],
                select_provenance(pv_fns, has_any_footnote_in_scope=art_has_any_fn), pv_fns)
        for ex in subs["explanations"]:
            ex_fns = ex.get("footnotes", [])
            add(ex["id"], "explanation", a["id"], ex["label"], ex["label"], a["status"], a["part"],
                select_provenance(ex_fns, has_any_footnote_in_scope=art_has_any_fn), ex_fns)

    # Schedules & Units
    for s in ast["schedules"]:
        sch_has_any_fn = bool(s.get("provenance"))
        sch_fns = s.get("own_footnotes", [])
        add(
            s["id"], "schedule", None, str(s["schedule_number"]), s["name"], s["status"], None,
            select_provenance(sch_fns, has_any_footnote_in_scope=sch_has_any_fn),
            sch_fns,
        )
        if s["schedule_number"] == 7:
            for lst in ("I", "II", "III"):
                add(
                    f"sch/7/list/{lst}", "scheduleSection", "sch/7", lst, f"List {lst}", "inForce", None,
                    select_provenance([], has_any_footnote_in_scope=sch_has_any_fn),
                    [],
                )
        for u in s["units"]:
            uid = u["id"]
            if "/entry/" in uid:
                lvl = "scheduleEntry"
                parent = f"sch/7/list/{u['list']}" if s["schedule_number"] == 7 else s["id"]
                desig = u.get("entry", uid.rsplit("/", 1)[-1])
            elif "/para/" in uid:
                lvl = "schedulePara"
                parent = s["id"]
                desig = u.get("para", uid.rsplit("/", 1)[-1])
            elif "/form/" in uid:
                lvl = "scheduleForm"
                parent = s["id"]
                desig = u.get("form", uid.rsplit("/", 1)[-1])
            elif "/part/" in uid:
                lvl = "scheduleSection"
                parent = s["id"]
                desig = u.get("part", uid.rsplit("/", 1)[-1])
            else:
                lvl = "scheduleEntry"
                parent = s["id"]
                desig = uid.rsplit("/", 1)[-1]
            u_fns = u.get("footnotes", [])
            add(
                uid, lvl, parent, desig, u.get("title") or uid, u.get("status", "inForce"), None,
                select_provenance(u_fns, has_any_footnote_in_scope=sch_has_any_fn),
                u_fns,
            )

    # Appendices
    for ap in ast["appendices"]:
        ap_fns = ap.get("provenance", [])
        add(
            ap["id"], "appendix", None, ap["appendix"], ap["title"], ap["status"], None,
            select_provenance(ap_fns, has_any_footnote_in_scope=True),
            ap_fns,
        )

    # Deduplicate by id preserving first (track any duplicates!)
    node_map: dict[str, dict] = {}
    duplicates: list[dict] = []
    for n in nodes:
        if n["id"] in node_map:
            duplicates.append(n)
        else:
            node_map[n["id"]] = n
    return nodes, node_map


def _slug(s: str) -> str:
    """Return normalized 48-char lowercase underscore slug for external/historical ids."""
    return re.sub(r"[^a-zA-Z0-9]+", "_", s).strip("_").lower()[:48]


def extract_refs_from_text(source_id: str, text: str, all_art_ids: set[str], node_map: dict[str, dict], skip_art_refs: bool = False) -> list[dict]:
    refs: list[dict] = []
    seen_keys: set[tuple[str, str, str]] = set()
    ref_counter = 0

    def add_ref(target: str, raw: str, kind: str, cited_level: str | None = None):
        nonlocal ref_counter
        # References from Appendix II / III to art 370 (or its clauses) describe the 2019 enabling
        # power under which C.O. 272 and C.O. 273 were issued prior to cessation (PDF p262, p401).
        if source_id in ("app/II", "app/III") and (target == "art/370" or target.startswith("art/370/")) and kind == "internal":
            kind = "historical"
        key = (source_id, target, kind, raw[:140]) if kind == "externalStatute" else (source_id, target, kind)
        if key in seen_keys:
            return
        seen_keys.add(key)
        ref_counter += 1
        refs.append({
            "ref_id": f"{source_id}::ref_{ref_counter}",
            "source_provision": source_id,
            "target_provision": target,
            "raw_text": raw[:140],
            "ref_kind": kind,
            "cited_level": cited_level,
        })

    # 1. External statutes
    for pat in EXTERNAL_STATUTE_PATTERNS:
        for m in re.finditer(pat, text):
            add_ref(f"ext/{_slug(m.group(0))}", m.group(0), "externalStatute", None)

    # 2. Historical baseline markers
    for pat in HISTORICAL_PATTERNS:
        for m in re.finditer(pat, text, re.IGNORECASE):
            add_ref(f"hist/{_slug(m.group(0))}", m.group(0), "historical", None)

    # 3. Relative / self pointers
    for m in re.finditer(r"\b(this\s+(?:article|clause|sub-clause|Part|Chapter|Schedule|paragraph)|the\s+(?:preceding|said)\s+(?:clause|sub-clause|article|paragraph))\b", text):
        slug = re.sub(r"\s+", "_", m.group(1).lower())
        add_ref(f"rel/{slug}", m.group(0), "selfOrRelative", None)

    is_reproduced_act = source_id.startswith("app/") and bool(re.search(r"\bBE it enacted by Parliament\b", text, re.IGNORECASE))

    # Mask external statute / agreement citations so e.g. "section 3 of the ... Act" or "Article 2 of the agreement" isn't treated as Constitution art/2
    masked = text
    _ext_agreement_pat = r"\bArticles?\s+[^.;:]+?(?:\s+of\s+the\s+(?:\d{4}\s+)?(?:agreement|protocol)|:\s*ENCLAVES)\b"
    for m in re.finditer(_ext_agreement_pat, masked, re.IGNORECASE):
        target_ext = (
            "ext/india_bangladesh_protocol_2011"
            if re.search(r"\bprotocol\b", m.group(0), re.IGNORECASE)
            else "ext/india_bangladesh_agreement_1974"
        )
        add_ref(target_ext, m.group(0), "externalStatute", None)
    masked = re.sub(_ext_agreement_pat, "EXT_AGREEMENT_ART", masked, flags=re.IGNORECASE)
    if is_reproduced_act:
        m_proto_sec = re.search(r"EXTRACTS\s+FROM\s+THE\s+PROTOCOL\b", masked, re.IGNORECASE)
        proto_start = m_proto_sec.start() if m_proto_sec else len(masked)
        _ext_agreement_hdr_pat = r"\bArticle\s+\d+(?:\s*\([^)]+\))?:\s*(?:\([IVX]+\)|[A-Z][a-z]+)"
        for m in re.finditer(_ext_agreement_hdr_pat, masked):
            target_ext = (
                "ext/india_bangladesh_protocol_2011"
                if m.start() >= proto_start
                else "ext/india_bangladesh_agreement_1974"
            )
            add_ref(target_ext, m.group(0), "externalStatute", None)
        masked = re.sub(_ext_agreement_hdr_pat, "EXT_AGREEMENT_ART", masked)
    masked = re.sub(r"\b(?:sub-)?sections?\s+[\d\(\)a-zA-Z,\s]+of\s+(?:the\s+)?[A-Z][A-Za-z\s\(\),\-]+Act,\s*\d{4}", "EXT_STATUTE_SEC", masked)
    _sch_ref_pat = (
        r"(?:Parts?\s+[IVX]+[A-Z]*(?:\s*,\s*(?:(?:and|or)\s+)?(?:Part\s+)?[IVX]+[A-Z]*|\s+(?:and|or)\s+(?:Part\s+)?[IVX]+[A-Z]*)*\s+of\s+the\s+)?"
        r"(?:First|Second|Third|Fourth|Fifth|Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth)\s+Schedule"
    )
    _ext_sch_pat = (
        rf"\b{_sch_ref_pat}(?:\s+(?:but\s+excluding|and|or)\s+the\s+territories\s+referred\s+to\s+in\s+{_sch_ref_pat})*"
        r"\s+(?:to|of)\s+(?:the\s+)?([A-Z][A-Za-z\s\(\),\-]+Act,\s*\d{4})"
    )
    for m in re.finditer(_ext_sch_pat, masked):
        add_ref(f"ext/{_slug(m.group(1))}", m.group(0), "externalStatute", None)
    masked = re.sub(_ext_sch_pat, "EXT_STATUTE_SCH", masked)

    table_part_pat = r"\b(?:Parts?\s+[IVX]+[A-Z]*(?:\s*,\s*(?:\[\s*)?(?:Part\s+)?[IVX]+[A-Z]*|[\]\s]+(?:and|or)\s+(?:in\s+)?(?:Part\s+)?[IVX]+[A-Z]*)*)[\]\s]*(?:of|in)\s+the\s+table\b"
    has_table_part = False
    for m in re.finditer(table_part_pat, masked, re.IGNORECASE):
        has_table_part = True
        for pm in re.finditer(r"\b([IVX]+[A-Z]*)\b", m.group(0)):
            add_ref(f"rel/table_part_{pm.group(1).lower()}", m.group(0), "selfOrRelative", None)
    masked = re.sub(table_part_pat, "REL_TABLE_PART", masked, flags=re.IGNORECASE)
    if has_table_part:
        said_part_pat = r"\bthe\s+said\s+Part\s+([IVX]+[A-Z]*)\b"
        for m in re.finditer(said_part_pat, masked):
            add_ref(f"rel/table_part_{m.group(1).lower()}", m.group(0), "selfOrRelative", None)
        masked = re.sub(said_part_pat, "REL_TABLE_PART", masked)
    masked = re.sub(r"\bPart\s+[IVX]+[A-Z]*(?=\s*\*)", "REL_TABLE_PART", masked)

    if not skip_art_refs:
        # 4a. Specific subdivision chains: "sub-clause (a) of clause (1) of article 19"
        for m in re.finditer(r"\bsub-clause\s*\(([a-z]{1,2})\)\s+of\s+clause\s*\((\d+[A-Z]*)\)\s+of\s+article\s+(\d{1,3}[A-Z]*(?:-[A-Z]+)?)", masked, re.IGNORECASE):
            scl, cl, art = m.group(1), m.group(2), norm_art(m.group(3))
            if art in all_art_ids or int(re.match(r"^\d+", art).group(0)) <= 395:
                # Check if cited as sub-clause when target is actually an item (e.g. Art 19(6)(ii) in Art 305)
                cand_item = f"art/{art}/cl/{cl}/item/{scl}"
                cand_scl = f"art/{art}/cl/{cl}/scl/{scl}"
                if cand_item in node_map and cand_scl not in node_map:
                    add_ref(cand_item, m.group(0), "internal", "subClause")
                else:
                    add_ref(cand_scl, m.group(0), "internal", "subClause")

        # 4b. "clause (X) of article Y" (check if X is digit -> clause, or letter -> subClause/clause!)
        for m in re.finditer(r"\bclause\s*\(([0-9A-Za-z]+)\)\s+of\s+article\s+(\d{1,3}[A-Z]*(?:-[A-Z]+)?)", masked, re.IGNORECASE):
            cl, art = m.group(1), norm_art(m.group(2))
            if cl.isdigit() or re.match(r"^\d+[A-Z]+$", cl):
                add_ref(f"art/{art}/cl/{cl}", m.group(0), "internal", "clause")
            else:
                # Could be root sub-clause like art/3/scl/a or level slip!
                cand_scl = f"art/{art}/scl/{cl}"
                cand_cl = f"art/{art}/cl/{cl}"
                if cand_scl in node_map:
                    add_ref(cand_scl, m.group(0), "internal", "clause")
                else:
                    add_ref(cand_cl, m.group(0), "internal", "clause")

        # 4c. Parenthetical inline article citations like "article 370(3)", "article 19(1)(a)", "article 244(2)"
        for m in re.finditer(r"\barticle\s+(\d{1,3}[A-Z]*(?:-[A-Z]+)?)\s*\((\d+[A-Z]*)\)(?:\s*\(([a-z]{1,2})\))?", masked, re.IGNORECASE):
            art = norm_art(m.group(1))
            cl = m.group(2)
            scl = m.group(3)
            if scl:
                add_ref(f"art/{art}/cl/{cl}/scl/{scl}", m.group(0), "internal", "subClause")
            else:
                add_ref(f"art/{art}/cl/{cl}", m.group(0), "internal", "clause")

        # 4d. Multi-article & single-article references: "article 21", "articles 14, 19 and 31", "articles 243-I and 243Y"
        for m in re.finditer(r"\barticles?\s+((?:\d{1,3}[A-Z]*(?:-[A-Z]+)?(?:\s*\([^)]+\))?(?:\s*,\s*|\s+and\s+|\s+or\s+)?)+)", masked, re.IGNORECASE):
            span = m.group(1)
            # Extract individual article tokens (ignore parenthetical clause numbers inside span)
            span_no_paren = re.sub(r"\([^)]*\)", "", span)
            for am in re.finditer(r"\b(\d{1,3}[A-Z]*(?:-[A-Z]+)?)\b", span_no_paren):
                art = norm_art(am.group(1))
                num = int(re.match(r"^\d+", art).group(0))
                if 1 <= num <= 395:
                    add_ref(f"art/{art}", m.group(0), "internal", "article")

        # 4e. "clause (X) of that article" -> resolve to last cited article in same text
        for m in re.finditer(r"\bclause\s*\((\d+[A-Z]*)\)\s+of\s+that\s+article\b", masked, re.IGNORECASE):
            # Look backward in masked for the nearest "article <id>"
            preceding = masked[: m.start()]
            prev_arts = list(re.finditer(r"\barticle\s+(\d{1,3}[A-Z]*(?:-[A-Z]+)?)\b", preceding, re.IGNORECASE))
            if prev_arts:
                target_art = norm_art(prev_arts[-1].group(1))
                add_ref(f"art/{target_art}/cl/{m.group(1)}", m.group(0), "internal", "clause")

        # 4f. Intra-article subdivision references when source is inside an Article:
        # e.g., "sub-clause (a) of clause (1)" or "clause (2)" (not followed by "of article ..." or "of that article")
        if source_id.startswith("art/"):
            base_art = "/".join(source_id.split("/")[:2])
            for m in re.finditer(r"\bsub-clause\s*\(([a-z]{1,2})\)\s+of\s+clause\s*\((\d+[A-Z]*)\)(?!\s*(?:,|\s+and\s+\(|\s+or\s+\()?\s*of\s+(?:article|section|paragraph|that\s+|the\s+))", masked, re.IGNORECASE):
                scl, cl = m.group(1), m.group(2)
                cand_item = f"{base_art}/cl/{cl}/item/{scl}"
                cand_scl = f"{base_art}/cl/{cl}/scl/{scl}"
                if cand_item in node_map and cand_scl not in node_map:
                    add_ref(cand_item, m.group(0), "internal", "subClause")
                else:
                    add_ref(cand_scl, m.group(0), "internal", "subClause")
            for m in re.finditer(r"\bclause\s*\((\d+[A-Z]*)\)(?!\s*(?:,\s*|\s+and\s+|\s+or\s+)?(?:of\s+(?:article|section|paragraph|this\s+Schedule|sub-paragraph|that\s+article|the\s+(?:said|last|preceding))))", masked, re.IGNORECASE):
                # Also check trailing window up to 45 chars doesn't immediately attach "of article N" or "of that article"
                tail = masked[m.end() : m.end() + 45]
                if re.match(r"^(?:\s*(?:,|and|or)\s*(?:clause\s*)?\(\d+[A-Z]*\))*\s+of\s+(?:article|that\s+article|the\s+last|the\s+preceding|the\s+said)", tail, re.IGNORECASE):
                    continue
                cl = m.group(1)
                add_ref(f"{base_art}/cl/{cl}", m.group(0), "internal", "clause")

    # 5. Part references: "Part III", "Part VII", "Part IVA", "Part IXB"
    for m in re.finditer(r"\bPart\s+([IVX]+[A-Z]*)\b(?!\s+of\s+the\s+(?:First|Second|Third|Fourth|Fifth|Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth|Indian|Constitution|said))", masked):
        p = m.group(1)
        if p in ROMAN_PARTS:
            add_ref(f"part/{p}", m.group(0), "internal", "part")

    # 6. Schedule references
    for m in re.finditer(r"\b(First|Second|Third|Fourth|Fifth|Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth)\s+Schedule\b", masked, re.IGNORECASE):
        s_num = ORDINAL_WORDS[m.group(1).lower()]
        if is_reproduced_act:
            tail = masked[m.end() : m.end() + 25]
            if re.match(r"^\s+to\s+(?:the\s+)?Constitution\b(?!\s*\()", tail, re.IGNORECASE):
                add_ref(f"sch/{s_num}", m.group(0), "internal", "schedule")
            else:
                add_ref(f"rel/act_schedule_{s_num}", m.group(0), "selfOrRelative", None)
        else:
            add_ref(f"sch/{s_num}", m.group(0), "internal", "schedule")

    # 7. Seventh Schedule List / Entry references
    for m in re.finditer(r"\bentry\s+(\d+[A-Z]*)\s+of\s+List\s+(I|II|III)\b", masked, re.IGNORECASE):
        add_ref(f"sch/7/list/{m.group(2).upper()}/entry/{m.group(1)}", m.group(0), "internal", "scheduleEntry")
    for m in re.finditer(r"\bList\s+(I|II|III)\s+of\s+the\s+Seventh\s+Schedule\b", masked, re.IGNORECASE):
        add_ref(f"sch/7/list/{m.group(1).upper()}", m.group(0), "internal", "scheduleSection")

    # 8. Tenth Schedule paragraph references
    if source_id.startswith("sch/10"):
        for m in re.finditer(r"\bparagraph\s+(\d+[A-Z]*)\b", masked, re.IGNORECASE):
            add_ref(f"sch/10/para/{m.group(1)}", m.group(0), "internal", "schedulePara")
    else:
        for m in re.finditer(r"\bparagraph\s+(\d+[A-Z]*)\s+of\s+the\s+(Fifth|Sixth|Tenth)\s+Schedule\b", masked, re.IGNORECASE):
            s_num = ORDINAL_WORDS[m.group(2).lower()]
            if s_num in ("6", "10"):
                add_ref(f"sch/{s_num}/para/{m.group(1)}", m.group(0), "internal", "schedulePara")

    # 9. Appendix references
    for m in re.finditer(r"\bAppendix\s+(I|II|III)\b", masked):
        add_ref(f"app/{m.group(1)}", m.group(0), "internal", "appendix")

    return refs


STABLE_FAULT_IDS = {
    ("levelSlip", "art/7", ("art/7", "art/6/scl/b")): "F-0001",
    ("inactiveRef", "art/124/cl/2", ("art/124/cl/2", "art/124A")): "F-0003",
    ("inactiveRef", "art/217/cl/1", ("art/217/cl/1", "art/124A")): "F-0004",
    ("inactiveRef", "art/222/cl/1", ("art/222/cl/1", "art/124A")): "F-0005",
    ("levelSlip", "art/305", ("art/305", "art/19/cl/6/item/ii")): "F-0006",
    ("inactiveRef", "art/312A/cl/3", ("art/312A/cl/3", "art/314")): "F-0007",
    ("inactiveRef", "art/312A/cl/4", ("art/312A/cl/4", "art/314")): "F-0008",
    ("inactiveRef", "art/323B/cl/2", ("art/323B/cl/2", "art/329A")): "F-0009",
    ("inactiveRef", "art/370/cl/1", ("art/370/cl/1", "art/238")): "F-0010",
    ("missingSubdivision", "art/372/cl/3", ("art/372/cl/3", "art/382")): "F-0011",
    ("inactiveRef", "art/372/cl/3", ("art/372/cl/3", "art/382")): "F-0012",
    ("inactiveRef", "art/392/cl/3", ("art/392/cl/3", "art/391")): "F-0013",
    ("inactiveRef", "art/394", ("art/394", "art/379")): "F-0014",
    ("inactiveRef", "art/394", ("art/394", "art/380")): "F-0015",
    ("inactiveRef", "art/394", ("art/394", "art/388")): "F-0016",
    ("inactiveRef", "art/394", ("art/394", "art/391")): "F-0017",
}


def _has_unlabelled_leading_sentence(article: dict, first_label: str) -> bool:
    """Return True if the article has body text before its first labelled clause."""
    op = article.get("operative_text", "")
    idx = op.find(first_label)
    if idx <= 0:
        return False
    prefix = op[:idx]
    m = re.match(r"^\d+[A-Z]*\.\s*.*?—\s*(.*)$", prefix, re.DOTALL)
    if not m:
        return False
    body = re.sub(r"[\s*]+", " ", m.group(1)).strip()
    return bool(re.search(r"[A-Za-z]", body))


def detect_structural_and_ref_faults(ast: dict, nodes: list[dict], node_map: dict[str, dict], refs: list[dict]) -> list[dict]:
    faults: list[dict] = []
    f_idx = 17

    def add_fault(f_class: str, f_kind: str, severity: str, culprit: str, affected: list[str], evidence: dict):
        nonlocal f_idx
        key = (f_kind, culprit, tuple(affected))
        if key in STABLE_FAULT_IDS:
            fid = STABLE_FAULT_IDS[key]
        else:
            f_idx += 1
            fid = f"F-{f_idx:04d}"
        faults.append({
            "fault_id": fid,
            "fault_class": f_class,
            "fault_kind": f_kind,
            "severity": severity,
            "primary_culprit": culprit,
            "affected": affected,
            "evidence": evidence,
        })

    # 1. Check all internal CrossRefs against node_map
    for r in refs:
        if r["ref_kind"] != "internal":
            continue
        src = r["source_provision"]
        tgt = r["target_provision"]
        # Skip self-audit if source itself is inactive (not inForce)
        src_node = node_map.get(src)
        if src_node and src_node["status"] != "inForce":
            continue
        tgt_node = node_map.get(tgt)
        if tgt_node is None:
            # Check if parent exists (missingSubdivision vs pure danglingRef)
            parts = tgt.split("/")
            parent_cand = "/".join(parts[:2]) if len(parts) >= 2 else ""
            if parent_cand and parent_cand in node_map:
                # Could be missingSubdivision or known omitted sub-clause like art/19/cl/1/scl/f
                if tgt in KNOWN_INACTIVE_SUBDIV_TARGETS:
                    st = KNOWN_INACTIVE_SUBDIV_TARGETS[tgt]
                    add_fault("reference", "inactiveRef", "structural", src, [src, tgt], {
                        "kind": "inactiveTarget",
                        "source": src,
                        "target": tgt,
                        "actual_status": st,
                        "quote": r["raw_text"],
                    })
                else:
                    add_fault("reference", "missingSubdivision", "structural", src, [src, parent_cand], {
                        "kind": "missingSubdiv",
                        "source": src,
                        "parent_target": parent_cand,
                        "missing_child": tgt,
                        "quote": r["raw_text"],
                    })
            else:
                add_fault("reference", "danglingRef", "structural", src, [src, tgt], {
                    "kind": "danglingTarget",
                    "source": src,
                    "target": tgt,
                    "quote": r["raw_text"],
                })
        else:
            st = tgt_node["status"]
            if st != "inForce":
                sev = "substantiveLoophole" if st == "judiciallyStruckDown" else "structural"
                add_fault("reference", "inactiveRef", sev, src, [src, tgt], {
                    "kind": "inactiveTarget",
                    "source": src,
                    "target": tgt,
                    "actual_status": st,
                    "quote": r["raw_text"],
                })
            elif r["cited_level"] and r["cited_level"] != tgt_node["level"]:
                # e.g. calling a subClause a clause ("clauses (a) to (e)" in Art. 3 Expl I)
                add_fault("designation", "levelSlip", "slip", src, [src, tgt], {
                    "kind": "levelMismatch",
                    "source": src,
                    "target": tgt,
                    "cited_level": r["cited_level"],
                    "actual_level": tgt_node["level"],
                    "quote": r["raw_text"],
                })

    # 2. Schedule Enabling Authority Check (Mechanical Module 6)
    # Every Article cited in a Schedule header must exist, be inForce, AND reference that Schedule
    art_refs_by_target: dict[str, set[str]] = {}
    for r in refs:
        if r["ref_kind"] == "internal" and r["source_provision"].startswith("art/"):
            art_id = "/".join(r["source_provision"].split("/")[:2])
            art_refs_by_target.setdefault(r["target_provision"], set()).add(art_id)

    for s in ast["schedules"]:
        sid = s["id"]
        citing_arts = art_refs_by_target.get(sid, set())
        raw_hdr = s["enabling_citation_raw"]
        hdr_refs = extract_refs_from_text(sid, raw_hdr, {a["article"] for a in ast["articles"]}, node_map)
        for hr in hdr_refs:
            if hr["ref_kind"] != "internal":
                continue
            tgt = hr["target_provision"]
            base_art = "/".join(tgt.split("/")[:2])
            t_node = node_map.get(tgt)
            if t_node is None or t_node["status"] != "inForce":
                add_fault("reference", "missingEnablingAuthority", "structural", sid, [sid, base_art], {
                    "kind": "brokenEnablingAuthority",
                    "schedule_id": sid,
                    "cited_article": tgt,
                    "reason": "Enabling article cited in Schedule header is missing or not inForce",
                })
            elif base_art not in citing_arts:
                add_fault("reference", "missingEnablingAuthority", "structural", sid, [sid, base_art], {
                    "kind": "brokenEnablingAuthority",
                    "schedule_id": sid,
                    "cited_article": tgt,
                    "reason": f"Schedule header cites {tgt}, but {base_art} never references {sid}",
                })

    # 3. Designation gap & duplicate check across Articles 1..395
    base_art_nums = {int(a["article"]) for a in ast["articles"] if a["article"].isdigit()}
    for n in range(1, 396):
        if n not in base_art_nums:
            add_fault("designation", "designationGap", "structural", "constitution", [f"art/{n}"], {
                "kind": "gapDesig",
                "parent_id": "constitution",
                "prev_desig": str(n - 1),
                "next_desig": str(n + 1),
                "missing_id": f"art/{n}",
            })

    # 4. Check Clause numbering gaps within inForce Articles (1, 2, 3...)
    for a in ast["articles"]:
        if a["status"] != "inForce":
            continue
        cls = a["subdivisions"]["clauses"]
        num_cls = sorted({int(re.match(r"^\d+", c["label"].strip("()")).group(0)) for c in cls})
        if num_cls:
            if 1 not in num_cls and _has_unlabelled_leading_sentence(a, cls[0]["label"]):
                num_cls = [1] + num_cls
            for k in range(1, max(num_cls)):
                if k not in num_cls:
                    # Check if omitted marker exists in operative text (e.g. (2)* * *)
                    if not re.search(rf"\({k}\)\s*\*", a["operative_text"]):
                        add_fault("designation", "designationGap", "structural", a["id"], [a["id"]], {
                            "kind": "gapDesig",
                            "parent_id": a["id"],
                            "prev_desig": f"({k-1})",
                            "next_desig": f"({k+1})",
                            "missing_id": f"{a['id']}/cl/{k}",
                        })

    return faults


def main() -> None:
    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    nodes, node_map = build_nodes(ast)
    all_art_ids = {a["article"] for a in ast["articles"]}

    all_refs: list[dict] = []
    # Preamble
    all_refs.extend(extract_refs_from_text("preamble", ast["preamble"]["operative_text"], all_art_ids, node_map))

    # Articles (per-clause/sub-clause granularity where present, else article root)
    for a in ast["articles"]:
        if a["status"] in ("omitted", "repealed"):
            continue
        subs = a["subdivisions"]
        if subs["clauses"]:
            # Also scan intro text before clause (1)
            intro = a["operative_text"].split("(1)", 1)[0]
            all_refs.extend(extract_refs_from_text(a["id"], intro, all_art_ids, node_map))
            for cl in subs["clauses"]:
                all_refs.extend(extract_refs_from_text(cl["id"], cl["text"], all_art_ids, node_map))
        else:
            all_refs.extend(extract_refs_from_text(a["id"], a["operative_text"], all_art_ids, node_map))

    # Schedules (header + units)
    for s in ast["schedules"]:
        all_refs.extend(extract_refs_from_text(s["id"], s["enabling_citation_raw"], all_art_ids, node_map))
        skip_art = (s["schedule_number"] == 9)  # Ninth Schedule lists external Acts
        for u in s["units"]:
            if u.get("status") in ("omitted", "repealed"):
                continue
            all_refs.extend(extract_refs_from_text(u["id"], u["text"], all_art_ids, node_map, skip_art_refs=skip_art))
        if not s["units"]:
            all_refs.extend(extract_refs_from_text(s["id"], s["operative_text"], all_art_ids, node_map))

    # Appendices
    for ap in ast["appendices"]:
        all_refs.extend(extract_refs_from_text(ap["id"], ap["operative_text"], all_art_ids, node_map))

    faults = detect_structural_and_ref_faults(ast, nodes, node_map, all_refs)

    by_kind = {}
    for r in all_refs:
        by_kind[r["ref_kind"]] = by_kind.get(r["ref_kind"], 0) + 1
    f_by_kind = {}
    for f in faults:
        f_by_kind[f["fault_kind"]] = f_by_kind.get(f["fault_kind"], 0) + 1

    out = {
        "stats": {
            "total_nodes": len(node_map),
            "total_refs": len(all_refs),
            "refs_by_kind": by_kind,
            "candidate_faults_count": len(faults),
            "faults_by_kind": f_by_kind,
        },
        "nodes": list(node_map.values()),
        "refs": all_refs,
        "proved_faults_candidates": faults,
    }
    (NORM_DIR / "references_and_nodes.json").write_text(json.dumps(out, indent=2, ensure_ascii=False))
    print("Stats:", json.dumps(out["stats"], indent=2))
    print("Sample faults:")
    for f in faults[:25]:
        print(" ", f["fault_id"], f["fault_kind"], f["primary_culprit"], "->", f["evidence"])


if __name__ == "__main__":
    main()
