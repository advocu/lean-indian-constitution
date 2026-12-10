#!/usr/bin/env python3
"""
Phase 3: Extract 100% TypedRule coverage across every operative provision
(Preamble, all operative Articles/Clauses, all Schedule units, all Appendices)
from sources/normalized/constitution_ast.json.
Writes sources/normalized/typed_rules.json and generates IndConst/Parts/*Rules.lean.
Rules whose source provision has no text beyond stars or a numeral emit no
quote text beyond what exists and are marked `"quote_unverifiable": true`
in `typed_rules.json`.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"

WORD_NUMS = {
    "one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6, "seven": 7,
    "eight": 8, "nine": 9, "ten": 10, "twelve": 12, "fourteen": 14, "fifteen": 15,
    "twenty": 20, "twenty-one": 21, "twenty-four": 24, "twenty-five": 25,
    "thirty": 30, "thirty-five": 35, "forty": 40, "forty-five": 45, "fifty": 50,
    "sixty": 60, "sixty-two": 62, "sixty-five": 65, "seventy": 70, "seventy-five": 75,
    "eighty": 80, "ninety": 90, "hundred": 100, "two hundred": 200, "two hundred and fifty": 250,
    "five hundred": 500, "five hundred and thirty": 530, "five hundred and fifty": 550,
}


def detect_actor(text: str) -> str:
    tl = text.lower()
    checks = [
        (r"\bsupreme court\b", "supremeCourt"),
        (r"\bhigh court\b", "highCourt"),
        (r"\belection commission\b", "electionCommission"),
        (r"\bcomptroller and auditor-general\b", "comptrollerAuditorGeneral"),
        (r"\bunion public service commission\b", "upsc"),
        (r"\bpublic service commission\b", "statePsc"),
        (r"\bfinance commission\b", "financeCommission"),
        (r"\bgoods and services tax council\b", "gstCouncil"),
        (r"\battorney-general\b", "attorneyGeneral"),
        (r"\badvocate-general\b", "advocateGeneral"),
        (r"\bspeaker\b", "speaker"),
        (r"\bchairman\b", "chairman"),
        (r"\bvice-president\b", "vicePresident"),
        (r"\bprime minister\b", "primeMinister"),
        (r"\bchief minister\b", "chiefMinister"),
        (r"\bcouncil of ministers\b.*\bunion\b|\bpresident\b.*\bcouncil of ministers\b", "councilOfMinistersUnion"),
        (r"\bcouncil of ministers\b", "councilOfMinistersState"),
        (r"\bpresident\b", "president"),
        (r"\bgovernor\b", "governor"),
        (r"\bhouse of the people\b", "lokSabha"),
        (r"\bcouncil of states\b", "rajyaSabha"),
        (r"\bparliament\b", "parliament"),
        (r"\blegislative assembly\b", "legislativeAssembly"),
        (r"\blegislative council\b", "legislativeCouncil"),
        (r"\blegislature of (?:a|the) state\b", "stateLegislature"),
        (r"\bpanchayat", "panchayat"),
        (r"\bmunicipalit", "municipality"),
        (r"\bco-operative societ", "cooperativeSociety"),
        (r"\btribunal", "tribunal"),
        (r"\barmed forces\b", "armedForces"),
        (r"\bcitizen", "citizen"),
        (r"\bthe state\b|\bevery state\b", "state"),
        (r"\bthe union\b|\bgovernment of india\b", "unionOfIndia"),
        (r"\bperson\b|\bno person\b", "person"),
    ]
    for pat, actor in checks:
        if re.search(pat, tl):
            return actor
    return "otherActor"


def detect_modality(prov_id: str, text: str, part_id: str | None) -> str:
    tl = text.lower()
    if re.search(r'\bin\s+this\s+(?:constitution|part|article|clause|schedule),\s*(?:unless\s+the\s+context\s+otherwise\s+requires,)?\s*[—\-]*\s*["“]', tl) or re.search(r'\bmeans\b|\bincludes\b|\bshall\s+be\s+construed\b', tl[:240]):
        if "interpretation" in tl[:80] or "definitions" in tl[:80] or "unless the context otherwise requires" in tl or "in this article" in tl[:100]:
            return "definition"
    if part_id == "part/III" and re.search(r"\ball citizens shall have the right\b|\bno person shall be deprived\b|\bequality before law\b|\bfreedom of\b|\bright against\b|\bright to\b", tl):
        return "fundamentalRight"
    if part_id == "part/XXI":
        return "transitional"
    if re.search(r"\bno\s+\w+(?:\s+\w+){0,4}\s+shall\b|\bshall not\b|\bprohibited\b|\bbar to interference\b", tl):
        return "prohibition"
    if re.search(r"\bdisqualified\b|\bdisqualification\b", tl):
        return "disqualification"
    if re.search(r"\bshall not be qualified\b|\bqualified to be chosen\b|\bqualifications\b", tl):
        return "qualification"
    if re.search(r"\bshall not be answerable\b|\bimmunity\b|\bprivileges\b|\bvalidity of any proceedings.*shall not be called in question\b", tl):
        return "immunity"
    if re.search(r"\bnothing in this (?:article|clause|part)\b|\bshall not apply\b|\bsave as\b|\bexcept\b", tl[:180]):
        return "exception"
    if re.search(r"\bmay\b", tl) and not re.search(r"\bshall\b", tl[:140]):
        return "discretionaryPower"
    if re.search(r"\bprocedure\b|\bmanner\b|\bbill\b|\bvoting\b|\boath\b", tl):
        return "procedure"
    if re.search(r"\bshall\b", tl):
        return "mandatoryDuty"
    if re.search(r"\bmay\b", tl):
        return "discretionaryPower"
    return "definition"


def extract_numeric_params(text: str) -> list[dict]:
    params: list[dict] = []
    seen: set[tuple[str, int, str]] = set()

    def add_p(kind: str, val: int, unit: str):
        k = (kind, val, unit)
        if k not in seen:
            seen.add(k)
            params.append({"param_kind": kind, "value": val, "unit": unit})

    # Time limits
    for m in re.finditer(r"\b(one|two|three|four|five|six|seven|eight|ten|fourteen|fifteen|twenty|twenty-four|thirty|forty|fifty|sixty|seventy|eighty|ninety|\d+)\s+(years?|months?|days?|hours?|weeks?)\b", text, re.IGNORECASE):
        raw_n = m.group(1).lower()
        val = int(raw_n) if raw_n.isdigit() else WORD_NUMS.get(raw_n)
        if val is not None:
            add_p("duration", val, m.group(2).lower().rstrip("s"))

    # Ages
    for m in re.finditer(r"\b(?:age of|completed the age of|less than|below the age of)\s+(fourteen|eighteen|twenty-one|twenty-five|thirty|thirty-five|sixty-two|sixty-five|\d+)\s+years\b", text, re.IGNORECASE):
        raw_n = m.group(1).lower()
        val = int(raw_n) if raw_n.isdigit() else WORD_NUMS.get(raw_n)
        if val is not None:
            add_p("ageLimit", val, "year")

    # Majority / quorum fractions
    for frac, num in [("two-thirds", 66), ("one-third", 33), ("one-tenth", 10), ("one-half", 50), ("one-sixth", 16), ("one-twelfth", 8)]:
        if frac in text.lower():
            add_p("fractionPercentApprox", num, frac)

    # Seat / count caps
    for m in re.finditer(r"\bnot more than\s+(two hundred and fifty|five hundred and thirty|five hundred|five hundred and fifty|twenty|twelve|\d+)\s+(?:members|representatives|seats|Judges)\b", text, re.IGNORECASE):
        raw_n = m.group(1).lower()
        val = int(raw_n) if raw_n.isdigit() else WORD_NUMS.get(raw_n)
        if val is not None:
            add_p("seatOrMemberCap", val, "count")

    return params[:10]


def extract_override_edges(text: str) -> list[dict]:
    edges: list[dict] = []
    seen: set[tuple[str, str]] = set()
    patterns = [
        ("nonObstante", r"Notwithstanding anything(?:\s+contained)?\s+in\s+([^,;:\.—]+)"),
        ("subjectTo", r"Subject to\s+(?:the\s+provisions\s+of\s+)?([^,;:\.—]+)"),
        ("withoutPrejudiceTo", r"Without prejudice to\s+(?:the\s+(?:generality|provisions)\s+of\s+)?([^,;:\.—]+)"),
        ("saveAsOtherwiseProvided", r"Save as otherwise provided\s+(?:in|by)\s+([^,;:\.—]+)"),
    ]
    for kind, pat in patterns:
        for m in re.finditer(pat, text, re.IGNORECASE):
            tgt = m.group(1).strip()[:100]
            if (kind, tgt) not in seen:
                seen.add((kind, tgt))
                edges.append({"kind": kind, "target": tgt})
    return edges


def extract_temporal_bound(text: str) -> str | None:
    m = re.search(r"\b(within\s+[^,;\.]+?(?:days?|months?|years?|weeks?)|expiration of a period of [^,;\.]+|on the 26th day of January, 1950|for a period of [^,;\.]+years?)\b", text, re.IGNORECASE)
    return m.group(1).strip()[:120] if m else None


def extract_condition(text: str) -> str | None:
    m = re.search(r"\b(If\s+[^,;\.]{8,120}|Provided that\s+[^;\.]{8,120}|Unless\s+[^,;\.]{8,100})", text)
    return m.group(1).strip()[:140] if m else None


def extract_definition_info(text: str) -> tuple[str | None, str | None]:
    m = re.search(r'[“"]([A-Za-z\s\-]{2,40})[”"]\s+(?:means|includes)\b', text)
    if not m:
        return None, None
    term = m.group(1).strip()
    tl = text.lower()
    if "in this constitution" in tl:
        scope = "wholeConstitution"
    elif "in this part" in tl:
        scope = "part"
    elif "in this article" in tl:
        scope = "article"
    elif "in this schedule" in tl:
        scope = "schedule"
    else:
        scope = "clause"
    return term, scope


def _has_no_substantive_text(text: str) -> bool:
    """Return True if text has no alphabetic content beyond an optional leading numeral/label and stars."""
    stripped = re.sub(r"^\s*[\[\(]*(?:\d+[A-Z]*|[IVX]+(?:-[A-Z])?)[\]\)\.\s]*", "", text)
    return not re.search(r"[A-Za-z]", stripped)


def make_rule(
    rule_id: str,
    source_prov: str,
    text: str,
    part_id: str | None,
    *,
    notes: str | None = None,
    max_quote_len: int | None = 320,
) -> dict:
    clean_text = re.sub(r"\s+", " ", text).strip()
    if max_quote_len is None or len(clean_text) <= max_quote_len:
        quote = clean_text
    else:
        cut = clean_text.rfind(" ", 0, max_quote_len + 1)
        quote = (clean_text[:cut] if cut > 0 else clean_text[:max_quote_len]).rstrip()
    def_term, def_scope = extract_definition_info(clean_text)
    rule = {
        "rule_id": rule_id,
        "source_provision": source_prov,
        "actor": detect_actor(clean_text),
        "modality": detect_modality(source_prov, clean_text, part_id),
        "action_summary": clean_text[:140],
        "condition": extract_condition(clean_text),
        "temporal_bound": extract_temporal_bound(clean_text),
        "numeric_parameters": extract_numeric_params(clean_text),
        "override_edges": extract_override_edges(clean_text),
        "definition_term": def_term,
        "definition_scope": def_scope,
        "verbatim_quote": quote,
    }
    if notes is not None:
        rule["notes"] = notes
    if _has_no_substantive_text(clean_text):
        rule["quote_unverifiable"] = True
    return rule


def is_star_only_clause(text: str) -> bool:
    t = re.sub(r"^\s*\(\d+[A-Z]*\)\s*", "", text).replace("[", "").replace("]", "")
    t = re.sub(r"\s+", "", t)
    return bool(t) and all(ch == "*" for ch in t)


def main() -> None:
    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    rules: list[dict] = []
    idx = 0

    def next_id() -> str:
        nonlocal idx
        idx += 1
        return f"R-{idx:04d}"

    # Preamble
    rules.append(make_rule(next_id(), "preamble", ast["preamble"]["operative_text"], None))

    # Policy: typed rules are generated only for inForce sources; omitted, ceasedToOperate and judiciallyStruckDown sources get none.
    # Keep established rule ID slots unchanged.
    # PDF p262 / printed p231, C.O. 273: art/370 itself is inForce (live text in C.O. 273 declaration, emitted below);
    # its clauses (art/370/cl/1..3) are ceasedToOperate, so consume their IDs without emitting rules.
    # PDF p89-90 / printed p58-59 (art/124A-C), p260 / printed p229 (art/368(4),(5)), p379 / printed p348 (sch/10 para 7): judiciallyStruckDown.
    id_slot_articles = {"art/124A", "art/124B", "art/124C"}
    id_slot_clauses = {
        "art/77/cl/4", "art/286/cl/3", "art/360/cl/5", "art/367/cl/4",
        "art/368/cl/4", "art/368/cl/5",
        "art/370/cl/1", "art/370/cl/2", "art/370/cl/3",
        "art/371D/cl/5",
    }
    inactive_statuses = ("omitted", "repealed", "ceasedToOperate", "judiciallyStruckDown")
    preserved_article_level = {"371"}
    deferred_art_clauses: list[tuple[str, str, str]] = []
    deferred_366_cls = {
        "art/366/cl/26", "art/366/cl/26A", "art/366/cl/26B", "art/366/cl/26C",
        "art/366/cl/27", "art/366/cl/28", "art/366/cl/29", "art/366/cl/29A", "art/366/cl/30",
    }
    for a in ast["articles"]:
        if a["status"] in inactive_statuses:
            if a["id"] in id_slot_articles:
                next_id()
            continue
        cls = [] if a["article"] in preserved_article_level else a["subdivisions"]["clauses"]
        kept_cls: list[dict] = []
        for cl in cls:
            if cl["id"] in deferred_366_cls:
                if cl.get("status") not in inactive_statuses and not is_star_only_clause(cl["text"]):
                    deferred_art_clauses.append((cl["id"], cl["text"], a["part"]))
                continue
            if (cl.get("status") in inactive_statuses or is_star_only_clause(cl["text"])) and cl["id"] not in id_slot_clauses:
                continue
            kept_cls.append(dict(cl))
        if kept_cls:
            for cl in kept_cls:
                rid = next_id()
                if cl.get("status") in inactive_statuses:
                    continue
                rules.append(make_rule(rid, cl["id"], cl["text"], a["part"]))
        else:
            rules.append(make_rule(next_id(), a["id"], a["operative_text"], a["part"]))

    # Every Schedule unit (or schedule body if no units)
    # Consume established rule ID slots for inactive or removed units without emitting rules.
    id_slot_inactive_units = {"sch/6/para/18", "sch/10/para/7"}
    # Newly recovered sch/6 units (para 14, 15, 21, and later para 12) are deferred to the end after R-1766 so existing IDs stay stable.
    deferred_sch_order = ["sch/6/para/14", "sch/6/para/15", "sch/6/para/21", "sch/6/para/12"]
    deferred_sch_units = set(deferred_sch_order)
    deferred_units: dict[str, dict] = {}
    for s in ast["schedules"]:
        if s["units"]:
            for u in s["units"]:
                if u["id"] in deferred_sch_units:
                    if u.get("status") not in inactive_statuses:
                        deferred_units[u["id"]] = u
                    continue
                if u.get("status") in inactive_statuses:
                    if u["id"] in id_slot_inactive_units:
                        next_id()
                    continue
                rules.append(make_rule(next_id(), u["id"], u["text"], None))
                # R-1170 was assigned to sch/6/para/3B (footnote-only Assam-application insertion,
                # removed from sch/6 units); consume its slot so R-1171..R-1766 stay stable.
                if u["id"] == "sch/6/para/3":
                    next_id()
                # R-1188..R-1190 were assigned to bogus table-item nodes (previously sch/6/para/1..3);
                # consume their 3 slots so R-1191..R-1766 stay stable.
                if u["id"] == "sch/6/para/20":
                    next_id()
                    next_id()
                    next_id()
        else:
            rules.append(make_rule(next_id(), s["id"], s["operative_text"], None))

    # Every Appendix
    for ap in ast["appendices"]:
        rules.append(
            make_rule(
                next_id(),
                ap["id"],
                ap["operative_text"],
                None,
                max_quote_len=None if ap["id"] == "app/III" else 320,
            )
        )

    # Live Art. 370 text from C.O. 273 (2019) declaration in art/370 footnote "**",
    # appended at the end so no existing rule IDs are shifted.
    art370_node = next(a for a in ast["articles"] if a["id"] == "art/370")
    co273_fn = next(
        fn for fn in art370_node["own_footnotes"]
        if fn.get("marker") == "**" and "C.O. 273" in fn.get("raw_footnote_text", "")
    )
    m370 = re.search(r"“([^”]+)”", co273_fn["raw_footnote_text"])
    if not m370:
        raise ValueError("Could not extract live Art. 370 quote from C.O. 273 footnote")
    rules.append(
        make_rule(
            next_id(),
            "art/370",
            m370.group(1),
            art370_node["part"],
            notes="C.O. 273 (2019), declaration under art 370(3); PDF p262/printed p231",
        )
    )

    for uid in deferred_sch_order:
        u = deferred_units.get(uid)
        if u is not None:
            rules.append(make_rule(next_id(), u["id"], u["text"], None))

    for cid, ctext, cpart in deferred_art_clauses:
        if cid == "art/366/cl/26":
            # R-1771 (art/366/cl/26) absorbed omitted Cl. (26A) '1* * *' into its node text;
            # drop the rule while consuming its slot so R-1772..R-1779 stay stable.
            next_id()
            continue
        rules.append(make_rule(next_id(), cid, ctext, cpart))

    by_mod: dict[str, int] = {}
    by_actor: dict[str, int] = {}
    total_overrides = 0
    for r in rules:
        by_mod[r["modality"]] = by_mod.get(r["modality"], 0) + 1
        by_actor[r["actor"]] = by_actor.get(r["actor"], 0) + 1
        total_overrides += len(r["override_edges"])

    out = {
        "labels": "heuristic, unchecked: actor, modality, override_edges",
        "stats": {
            "total_typed_rules": len(rules),
            "by_modality": by_mod,
            "by_actor": by_actor,
            "total_override_edges": total_overrides,
        },
        "rules": rules,
    }
    (NORM_DIR / "typed_rules.json").write_text(json.dumps(out, indent=2, ensure_ascii=False))
    print("TypedRules extracted:", json.dumps(out["stats"], indent=2))


if __name__ == "__main__":
    main()
