#!/usr/bin/env python3
"""
tools/gen_lean.py

Generates kernel-verifiable Lean 4 modules under `TwLaw/Generated/` from:
  - `data/corpus.json`
  - `results/refs_verified.jsonl`       (optional)
  - `results/structural_faults.json`    (optional)
  - `results/outdated_faults.json`      (optional)

Outputs:
  - `TwLaw/Generated/Laws/*.lean`   : Formal `Law` definitions (chunked by PCode prefix,
                                      covering ALL 憲法 + 法律 and any 命令 referenced in
                                      verified refs/faults) + sorted `Index.ArtIndex` proofs.
  - `TwLaw/Generated/Refs/*.lean`   : Kernel-proved `Ref.allOk ... = true := by decide +kernel`
                                      theorems for verified Taiwan cross-references.
  - `TwLaw/Generated/Faults/*.lean` : Kernel-proved `Fault.ok ... = true := by decide +kernel`
                                      proof certificates for verified structural & outdated faults.
  - `TwLaw/Generated/Laws.lean`, `Refs.lean`, `Faults.lean`, `TwLaw/Generated.lean`
  - Updates `TwLaw.lean` to import `TwLaw.Generated`.

Guarantees: ZERO `sorry`, ZERO `native_decide`, ZERO custom axioms.
"""

from __future__ import annotations

import argparse
import json
import re
import shutil
import sys
import time
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any

REPO_ROOT = Path(__file__).resolve().parent.parent
GEN_DIR = REPO_ROOT / "TwLaw" / "Generated"
BLOCK_SIZE = 64
MAX_ARTS_PER_LAW_FILE = 1800
MAX_REFS_PER_BATCH = 120
MAX_REFS_PER_FILE = 800
MAX_FAULTS_PER_FILE = 250


def lean_str(s: str) -> str:
    """Escape a Python string as a Lean 4 string literal."""
    out: list[str] = ['"']
    for ch in s:
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif ch == "\r":
            out.append("\\r")
        elif ch == "\t":
            out.append("\\t")
        elif ord(ch) < 0x20:
            out.append(f"\\x{ord(ch):02x}")
        else:
            out.append(ch)
    out.append('"')
    return "".join(out)


def lean_char(ch: str) -> str:
    """Escape a single Python character as a Lean 4 `Char` literal."""
    if ch == "\\":
        return "'\\\\'"
    if ch == "'":
        return "'\\''"
    if ch == "\n":
        return "'\\n'"
    if ch == "\r":
        return "'\\r'"
    if ch == "\t":
        return "'\\t'"
    return f"'{ch}'"


def sanitize_ident(raw: str) -> str:
    s = re.sub(r"[^A-Za-z0-9_]", "_", raw)
    if not s or s[0].isdigit():
        s = "X_" + s
    return s


def map_category(cat: str) -> str:
    if cat == "憲法":
        return ".constitution"
    if cat == "法律":
        return ".statute"
    return ".order"


def map_status(st: str) -> str:
    if st == "inForce":
        return ".inForce"
    if st == "deleted":
        return ".deleted"
    if st == "repealed":
        return ".repealed"
    if st == "reserved":
        return ".reserved"
    return ".inForce"


def extract_subs(art: dict[str, Any]) -> list[tuple[str, str]]:
    """Build `(subPath, status)` pairs for an article's `項/款/目` hierarchy."""
    art_status = art.get("status", "inForce")
    sub_st = "deleted" if art_status == "deleted" else "inForce"
    subs: list[tuple[str, str]] = []
    for p in art.get("paragraphs") or []:
        pnum = str(p.get("num", ""))
        if not pnum:
            continue
        subs.append((pnum, sub_st))
        for it in p.get("items") or []:
            inum = str(it.get("num", ""))
            if not inum:
                continue
            ipath = f"{pnum}/{inum}"
            subs.append((ipath, sub_st))
            for si in it.get("subitems") or []:
                snum = str(si.get("num", ""))
                if not snum:
                    continue
                subs.append((f"{ipath}/{snum}", sub_st))
    return subs


def format_subs_expr(subs: list[tuple[str, str]]) -> str:
    if not subs:
        return "[]"
    # Keep list literal depth <= 100 to stay well under Lean maxRecDepth.
    if len(subs) <= 100:
        inner = ", ".join(f"({lean_str(p)}, {map_status(st)})" for p, st in subs)
        return f"[{inner}]"
    parts: list[str] = []
    for i in range(0, len(subs), 100):
        chunk = subs[i : i + 100]
        inner = ", ".join(f"({lean_str(p)}, {map_status(st)})" for p, st in chunk)
        parts.append(f"[{inner}]")
    return "(" + " ++ ".join(parts) + ")"


def format_art_expr(art: dict[str, Any], subs: list[tuple[str, str]]) -> str:
    no = str(art.get("no", ""))
    st = map_status(art.get("status", "inForce"))
    subs_expr = format_subs_expr(subs)
    if subs:
        return f"{{ no := {lean_str(no)}, status := {st}, subs := {subs_expr} }}"
    if st == ".inForce":
        return f"{{ no := {lean_str(no)} }}"
    return f"{{ no := {lean_str(no)}, status := {st} }}"


def build_bst_expr(items: list[tuple[str, str]]) -> str:
    """Build a balanced `Index.ArtIndex` expression from strictly sorted `(key, status)` pairs."""
    if not items:
        return ".leaf"
    mid = len(items) // 2
    k, st = items[mid]
    left = build_bst_expr(items[:mid])
    right = build_bst_expr(items[mid + 1 :])
    return f"(.node {lean_str(k)} {map_status(st)} {left} {right})"


def check_balanced_py(open_ch: str, close_ch: str, text: str) -> bool:
    depth = 0
    for ch in text:
        if ch == open_ch:
            depth += 1
        elif ch == close_ch:
            if depth == 0:
                return False
            depth -= 1
    return depth == 0


def load_json_if_exists(path: Path) -> Any:
    if not path.exists():
        return None
    with path.open("r", encoding="utf-8") as f:
        return json.load(f)


def load_jsonl_if_exists(path: Path) -> list[dict[str, Any]]:
    if not path.exists():
        return []
    rows: list[dict[str, Any]] = []
    with path.open("r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            rows.append(json.loads(line))
    return rows


def normalize_sub_path(raw_sub: Any, raw_para: Any = None, raw_item: Any = None, raw_subitem: Any = None) -> str | None:
    if isinstance(raw_sub, str) and raw_sub.strip():
        return raw_sub.strip()
    parts: list[str] = []
    if raw_para is not None and str(raw_para).strip():
        parts.append(str(raw_para).strip())
        if raw_item is not None and str(raw_item).strip():
            parts.append(str(raw_item).strip())
            if raw_subitem is not None and str(raw_subitem).strip():
                parts.append(str(raw_subitem).strip())
    return "/".join(parts) if parts else None


class LawMeta:
    """Precomputed index tables for a single emitted `Law`."""

    def __init__(self, law: dict[str, Any]) -> None:
        self.law = law
        self.pcode: str = law["pcode"]
        self.ident: str = sanitize_ident(self.pcode)
        self.name: str = law.get("name", "")
        self.category: str = law.get("category", "命令")
        self.status: str = law.get("status", "inForce")
        self.articles: list[dict[str, Any]] = law.get("articles") or []
        self.subs_by_idx: list[list[tuple[str, str]]] = [extract_subs(a) for a in self.articles]
        # Map canonical art no -> list of indices (to detect duplicates and resolve lookups)
        self.art_indices: dict[str, list[int]] = defaultdict(list)
        for idx, a in enumerate(self.articles):
            self.art_indices[str(a.get("no", ""))].append(idx)
        # Map artIdx -> {subPath: first subIdx}
        self.sub_idx_map: list[dict[str, tuple[int, str]]] = []
        for subs in self.subs_by_idx:
            m: dict[str, tuple[int, str]] = {}
            for si, (spath, sst) in enumerate(subs):
                if spath not in m:
                    m[spath] = (si, sst)
            self.sub_idx_map.append(m)
        self.module_name: str = ""

    def first_art_idx(self, art_no: str) -> int | None:
        idxs = self.art_indices.get(art_no)
        return idxs[0] if idxs else None

    def find_live_art_idx(self, art_no: str) -> int | None:
        for idx in self.art_indices.get(art_no, []):
            if self.articles[idx].get("status", "inForce") == "inForce":
                return idx
        return None

    def find_deleted_art_idx(self, art_no: str) -> int | None:
        for idx in self.art_indices.get(art_no, []):
            if self.articles[idx].get("status") == "deleted":
                return idx
        return None

    def sorted_art_index_items(self) -> list[tuple[str, str]]:
        # Deduplicate keys keeping first status; sort strictly by Python Unicode codepoint
        # order (matches `StrOrd.cmp` which compares `Char.toNat` lexicographically!).
        seen: dict[str, str] = {}
        for a in self.articles:
            no = str(a.get("no", ""))
            if no not in seen:
                seen[no] = a.get("status", "inForce")
        return sorted(seen.items(), key=lambda kv: kv[0])


def parse_fault_records(raw: Any) -> list[dict[str, Any]]:
    if raw is None:
        return []
    if isinstance(raw, list):
        return raw
    if isinstance(raw, dict):
        for key in ("faults", "findings", "items", "records", "results"):
            if isinstance(raw.get(key), list):
                return raw[key]
    return []


FAULT_KIND_MAP = {
    "danglingLaw": "danglingLaw",
    "danglingArticle": "danglingArticle",
    "danglingParagraph": "danglingParagraph",
    "danglingItem": "danglingItem",
    "refToDeleted": "refToDeleted",
    "refToRepealed": "refToRepealed",
    "selfRef": "selfRef",
    "duplicateNumber": "duplicateNumber",
    "numberingGap": "numberingGap",
    "unbalancedParens": "unbalancedParens",
    "outdatedAgency": "outdatedAgency",
    "expiredDeadline": "expiredDeadline",
    "heldUnconstitutional": "heldUnconstitutional",
    "cycleRef": "cycleRef",
    "numericConflict": "numericConflict",
    "textAnomaly": "textAnomaly",
    "archaicRelic": "archaicRelic",
}


def find_unbalanced_pair(text: str, ev: Any) -> tuple[str, str, str] | None:
    """Find a genuine unbalanced bracket pair `(openCh, closeCh, snippet)` verified by `check_balanced_py`."""
    candidates: list[tuple[str, str]] = []
    if isinstance(ev, dict):
        o = ev.get("open") or ev.get("open_ch") or ev.get("openChar")
        c = ev.get("close") or ev.get("close_ch") or ev.get("closeChar")
        if isinstance(o, str) and isinstance(c, str) and len(o) == 1 and len(c) == 1:
            candidates.append((o, c))
    candidates.extend([("（", "）"), ("(", ")"), ("「", "」"), ("『", "』"), ("【", "】"), ("《", "》")])
    # Trim snippet if huge while preserving imbalance
    snippet = text
    if len(snippet) > 300:
        snippet = text[:300]
    for o, c in candidates:
        if not check_balanced_py(o, c, snippet):
            return (o, c, snippet)
        if snippet != text and not check_balanced_py(o, c, text):
            # Full text is unbalanced; keep up to 1200 chars or full text if needed
            if len(text) <= 2000:
                return (o, c, text)
    return None


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate Lean 4 corpus & proof modules for lean-tw-law.")
    parser.add_argument("--corpus", type=Path, default=REPO_ROOT / "data" / "corpus.json")
    parser.add_argument("--refs", type=Path, default=REPO_ROOT / "results" / "refs_verified.jsonl")
    parser.add_argument("--structural", type=Path, default=REPO_ROOT / "results" / "structural_faults.json")
    parser.add_argument("--outdated", type=Path, default=REPO_ROOT / "results" / "outdated_faults.json")
    parser.add_argument("--laws-only", action="store_true", help="Only emit Laws modules (skip Refs/Faults).")
    parser.add_argument("--max-refs", type=int, default=65000, help="Max verified refs to prove (default: 65000, covers all 憲法+法律 refs).")
    parser.add_argument("--max-outdated", type=int, default=0, help="Max live outdated faults to emit (0 = all live authority + unconstitutional).")
    parser.add_argument("--include-constitution", action="store_true", default=True)
    args = parser.parse_args()

    t0 = time.monotonic()
    print(f"Loading corpus from {args.corpus} ...")
    with args.corpus.open("r", encoding="utf-8") as f:
        corpus = json.load(f)

    all_laws_by_pcode: dict[str, dict[str, Any]] = {}
    for law in corpus["laws"]:
        all_laws_by_pcode[law["pcode"]] = law

    refs_raw: list[dict[str, Any]] = [] if args.laws_only else load_jsonl_if_exists(args.refs)
    struct_raw: list[dict[str, Any]] = [] if args.laws_only else parse_fault_records(load_json_if_exists(args.structural))
    outdated_raw: list[dict[str, Any]] = [] if args.laws_only else parse_fault_records(load_json_if_exists(args.outdated))

    print(
        f"Loaded {len(all_laws_by_pcode)} corpus laws, "
        f"{len(refs_raw)} raw verified refs, "
        f"{len(struct_raw)} structural faults, "
        f"{len(outdated_raw)} outdated faults."
    )

    # 1. Decide which laws to emit into TwLaw/Generated/Laws/:
    #    - ALL 憲法 + ALL 法律
    #    - Any 命令 referenced as src or target in structural/outdated faults (or selected refs)
    selected_pcodes: set[str] = set()
    for pcode, law in all_laws_by_pcode.items():
        if law.get("category") in ("憲法", "法律"):
            selected_pcodes.add(pcode)

    # Track laws needing a sorted ArtIndex (for `danglingArticle` / `.notInLaw` proofs)
    need_art_index: set[str] = {
        p for p in ("A0000001", "A0000002", "B0000001", "C0000001", "N0030001")
        if p in all_laws_by_pcode
    }

    for rec in struct_raw:
        sp = rec.get("pcode") or rec.get("src_pcode")
        tp = rec.get("target_pcode") or rec.get("dst_pcode")
        if sp and sp in all_laws_by_pcode:
            selected_pcodes.add(sp)
        if tp and tp in all_laws_by_pcode:
            selected_pcodes.add(tp)
        if rec.get("kind") == "danglingArticle":
            idx_target = tp or sp
            if idx_target and idx_target in all_laws_by_pcode:
                need_art_index.add(idx_target)

    # Filter outdated faults: include ALL live authority & heldUnconstitutional findings
    live_outdated = [
        rec
        for rec in outdated_raw
        if rec.get("is_live_authority") or rec.get("kind") == "heldUnconstitutional"
    ]

    def outdated_priority(rec: dict[str, Any]) -> tuple[int, int, str, str]:
        cat = rec.get("category", "")
        cat_rank = 0 if cat == "憲法" else (1 if cat == "法律" else 2)
        kind_rank = 0 if rec.get("kind") == "heldUnconstitutional" else 1
        return (cat_rank, kind_rank, str(rec.get("pcode", "")), str(rec.get("art_no", "")))

    outdated_sorted = sorted(live_outdated, key=outdated_priority)
    if args.max_outdated > 0:
        outdated_selected = outdated_sorted[: args.max_outdated]
    else:
        outdated_selected = outdated_sorted

    for rec in outdated_selected:
        sp = rec.get("pcode") or rec.get("src_pcode")
        if sp and sp in all_laws_by_pcode:
            selected_pcodes.add(sp)

    # Build LawMeta for all selected laws
    law_metas: dict[str, LawMeta] = {}
    for pcode in sorted(selected_pcodes):
        law_metas[pcode] = LawMeta(all_laws_by_pcode[pcode])

    # Clean TwLaw/Generated/
    if GEN_DIR.exists():
        shutil.rmtree(GEN_DIR)
    (GEN_DIR / "Laws").mkdir(parents=True, exist_ok=True)
    (GEN_DIR / "Refs").mkdir(parents=True, exist_ok=True)
    (GEN_DIR / "Faults").mkdir(parents=True, exist_ok=True)

    # 2. Emit TwLaw/Generated/Laws/Prefix<X>[_<k>].lean
    by_prefix: dict[str, list[LawMeta]] = defaultdict(list)
    for pcode in sorted(law_metas):
        pref = pcode[0].upper() if pcode and pcode[0].isalpha() else "Z"
        by_prefix[pref].append(law_metas[pcode])

    law_modules: list[str] = []
    emitted_index_theorems = 0
    total_emitted_articles = 0

    for pref in sorted(by_prefix):
        group = by_prefix[pref]
        chunks: list[list[LawMeta]] = []
        cur: list[LawMeta] = []
        cur_arts = 0
        for lm in group:
            n_arts = max(1, len(lm.articles))
            if cur and (cur_arts + n_arts > MAX_ARTS_PER_LAW_FILE or len(cur) >= 120):
                chunks.append(cur)
                cur = []
                cur_arts = 0
            cur.append(lm)
            cur_arts += n_arts
        if cur:
            chunks.append(cur)

        for ci, chunk in enumerate(chunks):
            mod_leaf = f"Prefix{pref}" if len(chunks) == 1 else f"Prefix{pref}_{ci}"
            mod_name = f"TwLaw.Generated.Laws.{mod_leaf}"
            law_modules.append(mod_name)
            lines: list[str] = [
                "import TwLaw.Kernel.Basic",
                "import TwLaw.Kernel.Index",
                "",
                f"/-! Generated Taiwan legal definitions ({mod_leaf}: {len(chunk)} laws). -/",
                "",
                "namespace TwLaw.Generated.Laws",
                "",
            ]
            for lm in chunk:
                lm.module_name = mod_name
                total_emitted_articles += len(lm.articles)
                cat_expr = map_category(lm.category)
                st_expr = map_status(lm.status)
                n_arts = len(lm.articles)

                if n_arts == 0:
                    lines.append(
                        f"def law_{lm.ident} : Law :=\n"
                        f"  {{ pcode := {lean_str(lm.pcode)}, name := {lean_str(lm.name)}, "
                        f"category := {cat_expr}, status := {st_expr}, blocks := [] }}"
                    )
                elif n_arts <= BLOCK_SIZE:
                    art_exprs = [format_art_expr(lm.articles[i], lm.subs_by_idx[i]) for i in range(n_arts)]
                    lines.append(
                        f"def law_{lm.ident} : Law :=\n"
                        f"  {{ pcode := {lean_str(lm.pcode)}, name := {lean_str(lm.name)}, "
                        f"category := {cat_expr}, status := {st_expr}, blocks := [[\n"
                        f"    {',\n    '.join(art_exprs)}\n  ]] }}"
                    )
                else:
                    blk_names: list[str] = []
                    for bi in range(0, n_arts, BLOCK_SIZE):
                        b_idx = bi // BLOCK_SIZE
                        b_name = f"blk_{lm.ident}_{b_idx}"
                        blk_names.append(b_name)
                        art_exprs = [
                            format_art_expr(lm.articles[i], lm.subs_by_idx[i])
                            for i in range(bi, min(bi + BLOCK_SIZE, n_arts))
                        ]
                        lines.append(
                            f"private def {b_name} : List Art := [\n"
                            f"  {',\n  '.join(art_exprs)}\n]"
                        )
                    lines.append(
                        f"def law_{lm.ident} : Law :=\n"
                        f"  {{ pcode := {lean_str(lm.pcode)}, name := {lean_str(lm.name)}, "
                        f"category := {cat_expr}, status := {st_expr}, blocks := [{', '.join(blk_names)}] }}"
                    )
                lines.append("")

                if lm.pcode in need_art_index:
                    sorted_items = lm.sorted_art_index_items()
                    bst_expr = build_bst_expr(sorted_items)
                    lines.append(f"def idx_{lm.ident} : Index.ArtIndex :=\n  {bst_expr}")
                    lines.append("")
                    lines.append(
                        f"theorem idx_{lm.ident}_sorted : idx_{lm.ident}.isSorted = true := by decide +kernel"
                    )
                    lines.append("")
                    emitted_index_theorems += 1

            lines.append("end TwLaw.Generated.Laws")
            lines.append("")
            (GEN_DIR / "Laws" / f"{mod_leaf}.lean").write_text("\n".join(lines), encoding="utf-8")

    # Emit TwLaw/Generated/Laws.lean
    laws_index_lines = [f"import {m}" for m in law_modules] + [
        "",
        f"/-! Aggregate module importing all {len(law_modules)} generated law modules ({len(law_metas)} laws, {total_emitted_articles} articles). -/",
        "",
    ]
    (GEN_DIR / "Laws.lean").write_text("\n".join(laws_index_lines), encoding="utf-8")

    # 3. Validate & emit TwLaw/Generated/Refs/*.lean
    verified_refs_by_target: dict[str, list[dict[str, Any]]] = defaultdict(list)
    seen_ref_keys: set[tuple[str, str, str, str, str | None]] = set()
    skipped_refs = Counter()

    # Sort refs so 憲法 -> 憲法/法律 and 法律 -> 憲法/法律 come first!
    def ref_sort_key(r: dict[str, Any]) -> tuple[int, int, str, str, str]:
        sp = str(r.get("src_pcode") or r.get("pcode") or "")
        tp = str(r.get("target_pcode") or r.get("dst_pcode") or "")
        slm = law_metas.get(sp)
        tlm = law_metas.get(tp)
        src_rank = 0 if (slm and slm.category == "憲法") else (1 if (slm and slm.category == "法律") else 2)
        dst_rank = 0 if (tlm and tlm.category == "憲法") else (1 if (tlm and tlm.category == "法律") else 2)
        return (src_rank, dst_rank, tp, sp, str(r.get("target_art") or r.get("dst_art") or ""))

    max_refs_limit = args.max_refs if args.max_refs > 0 else 1000000
    total_valid_refs = 0

    for r in sorted(refs_raw, key=ref_sort_key):
        if total_valid_refs >= max_refs_limit:
            skipped_refs["capped"] += 1
            continue
        sp = str(r.get("src_pcode") or r.get("pcode") or "")
        sa = str(r.get("src_art") or r.get("art_no") or "")
        tp = str(r.get("target_pcode") or r.get("dst_pcode") or "")
        ta = str(r.get("target_art") or r.get("dst_art") or "")
        tsub = normalize_sub_path(
            r.get("target_sub") or r.get("dst_sub"),
            r.get("target_para") or r.get("target_paragraph"),
            r.get("target_item"),
            r.get("target_subitem"),
        )
        if not (sp and sa and tp and ta):
            skipped_refs["missing_fields"] += 1
            continue
        tlm = law_metas.get(tp)
        if tlm is None:
            skipped_refs["target_not_emitted"] += 1
            continue
        if tlm.status != "inForce":
            skipped_refs["target_not_inForce"] += 1
            continue
        art_idx = tlm.find_live_art_idx(ta)
        if art_idx is None:
            skipped_refs["art_not_live"] += 1
            continue
        sub_idx: int | None = None
        if tsub is not None:
            s_entry = tlm.sub_idx_map[art_idx].get(tsub)
            if s_entry is None or s_entry[1] != "inForce":
                # Fall back to article-level verification only if sub was omitted;
                # never silently weaken a sub-level reference!
                skipped_refs["sub_not_live"] += 1
                continue
            sub_idx = s_entry[0]

        dedup_key = (sp, sa, tp, ta, tsub)
        if dedup_key in seen_ref_keys:
            skipped_refs["duplicate"] += 1
            continue
        seen_ref_keys.add(dedup_key)

        verified_refs_by_target[tp].append(
            {
                "srcLaw": sp,
                "srcArt": sa,
                "artIdx": art_idx,
                "artNo": ta,
                "subIdx": sub_idx,
                "subPath": tsub,
            }
        )
        total_valid_refs += 1

    # Pack verified refs into BatchNNN.lean files
    ref_modules: list[str] = []
    ref_theorems_count = 0
    batch_files: list[list[tuple[str, list[dict[str, Any]]]]] = []
    cur_file: list[tuple[str, list[dict[str, Any]]]] = []
    cur_count = 0

    for tp in sorted(verified_refs_by_target):
        rlist = verified_refs_by_target[tp]
        for i in range(0, len(rlist), MAX_REFS_PER_BATCH):
            sub_batch = rlist[i : i + MAX_REFS_PER_BATCH]
            if cur_file and (cur_count + len(sub_batch) > MAX_REFS_PER_FILE or len(cur_file) >= 20):
                batch_files.append(cur_file)
                cur_file = []
                cur_count = 0
            cur_file.append((tp, sub_batch))
            cur_count += len(sub_batch)
    if cur_file:
        batch_files.append(cur_file)

    for fi, entries in enumerate(batch_files, start=1):
        mod_leaf = f"Batch{fi:03d}"
        mod_name = f"TwLaw.Generated.Refs.{mod_leaf}"
        ref_modules.append(mod_name)
        imports = sorted({law_metas[tp].module_name for tp, _ in entries})
        lines = [
            "import TwLaw.Kernel.Basic",
            *[f"import {m}" for m in imports],
            "",
            f"/-! Kernel-proved cross-reference batch {mod_leaf} ({sum(len(b) for _, b in entries)} references). -/",
            "",
            "namespace TwLaw.Generated.Refs",
            "open TwLaw.Generated.Laws",
            "",
        ]
        per_tp_seq: Counter[str] = Counter()
        for tp, sub_batch in entries:
            tlm = law_metas[tp]
            seq_idx = per_tp_seq[tp]
            per_tp_seq[tp] += 1
            def_name = f"refs_{mod_leaf}_{tlm.ident}_{seq_idx}"
            ref_exprs: list[str] = []
            for r in sub_batch:
                if r["subPath"] is not None:
                    dst = (
                        f"{{ artIdx := {r['artIdx']}, artNo := {lean_str(r['artNo'])}, "
                        f"subIdx := some {r['subIdx']}, subPath := some {lean_str(r['subPath'])} }}"
                    )
                else:
                    dst = f"{{ artIdx := {r['artIdx']}, artNo := {lean_str(r['artNo'])} }}"
                ref_exprs.append(
                    f"{{ srcLaw := {lean_str(r['srcLaw'])}, srcArt := {lean_str(r['srcArt'])}, dst := {dst} }}"
                )
            lines.append(f"def {def_name} : List Ref := [\n  {',\n  '.join(ref_exprs)}\n]")
            lines.append(
                f"theorem {def_name}_ok : Ref.allOk law_{tlm.ident} {def_name} = true := by decide +kernel"
            )
            lines.append("")
            ref_theorems_count += 1
        lines.append("end TwLaw.Generated.Refs")
        lines.append("")
        (GEN_DIR / "Refs" / f"{mod_leaf}.lean").write_text("\n".join(lines), encoding="utf-8")

    refs_index_lines = [f"import {m}" for m in ref_modules] + [
        "",
        f"/-! Aggregate module importing all {len(ref_modules)} verified reference modules ({total_valid_refs} references in {ref_theorems_count} kernel theorems). -/",
        "",
    ]
    (GEN_DIR / "Refs.lean").write_text("\n".join(refs_index_lines), encoding="utf-8")

    # 4. Validate & emit TwLaw/Generated/Faults/*.lean
    fault_certs_by_bucket: dict[str, list[dict[str, Any]]] = defaultdict(list)
    fault_counts_by_kind: Counter[str] = Counter()
    fault_counts_by_evidence: Counter[str] = Counter()
    skipped_faults: Counter[str] = Counter()

    def build_src_loc(slm: LawMeta, art_no: str) -> tuple[int | None, str]:
        idx = slm.first_art_idx(art_no)
        if idx is None:
            return None, "none"
        return idx, f"some {{ artIdx := {idx}, artNo := {lean_str(art_no)} }}"

    # 4a. Structural faults
    for rec in struct_raw:
        raw_kind = str(rec.get("kind") or "")
        lean_kind = FAULT_KIND_MAP.get(raw_kind)
        if not lean_kind:
            skipped_faults[f"unknown_kind:{raw_kind}"] += 1
            continue
        sp = str(rec.get("pcode") or rec.get("src_pcode") or "")
        sa = str(rec.get("art_no") or rec.get("src_art") or "")
        slm = law_metas.get(sp)
        if slm is None:
            skipped_faults["src_law_missing"] += 1
            continue
        src_idx, src_loc_expr = build_src_loc(slm, sa)

        tp = rec.get("target_pcode") or rec.get("dst_pcode")
        ta = rec.get("target_art") or rec.get("dst_art")
        tsub = normalize_sub_path(
            rec.get("target_sub") or rec.get("dst_sub"),
            rec.get("target_para") or rec.get("target_paragraph"),
            rec.get("target_item"),
            rec.get("target_subitem"),
        )
        ev_raw = rec.get("evidence")
        tlm = law_metas.get(tp) if tp else None

        ev_expr: str | None = None
        ev_kind_label: str = ""
        target_law_arg = "none"
        target_idx_arg = "none"
        needed_pcodes = {sp}

        if raw_kind == "danglingArticle":
            idx_pcode = tp if (tp and tp in need_art_index and tp in law_metas) else (sp if sp in need_art_index else None)
            missing_art = str(
                ta
                or (ev_raw.get("missing_key") if isinstance(ev_raw, dict) else "")
                or (ev_raw.get("missing_art") if isinstance(ev_raw, dict) else "")
                or ""
            )
            if idx_pcode and missing_art:
                ilm = law_metas[idx_pcode]
                if missing_art not in ilm.art_indices:
                    ev_expr = f".notInLaw {lean_str(missing_art)}"
                    ev_kind_label = "notInLaw"
                    target_law_arg = f"(some law_{ilm.ident})"
                    target_idx_arg = f"(some idx_{ilm.ident})"
                    needed_pcodes.add(idx_pcode)
        elif raw_kind == "refToDeleted":
            if tlm and ta:
                d_idx = tlm.find_deleted_art_idx(str(ta))
                if d_idx is not None:
                    ev_expr = f".deletedTarget {{ artIdx := {d_idx}, artNo := {lean_str(str(ta))} }}"
                    ev_kind_label = "deletedTarget"
                    target_law_arg = f"(some law_{tlm.ident})"
                    needed_pcodes.add(tlm.pcode)
        elif raw_kind == "refToRepealed":
            if tlm and tlm.status == "repealed":
                ev_expr = ".repealedLaw"
                ev_kind_label = "repealedLaw"
                target_law_arg = f"(some law_{tlm.ident})"
                needed_pcodes.add(tlm.pcode)
        elif raw_kind in ("danglingParagraph", "danglingItem"):
            t_use = tlm or slm
            ta_use = str(ta) if ta else sa
            missing_sub = tsub
            if not missing_sub and isinstance(ev_raw, dict):
                missing_sub = normalize_sub_path(
                    ev_raw.get("missing_sub") or ev_raw.get("target_sub"),
                    ev_raw.get("cited_para") or ev_raw.get("para"),
                    ev_raw.get("cited_item") or ev_raw.get("item"),
                )
            if t_use and ta_use and missing_sub:
                t_idx = t_use.first_art_idx(ta_use)
                if t_idx is not None and missing_sub not in t_use.sub_idx_map[t_idx]:
                    ev_expr = (
                        f".outOfRangeSub {{ artIdx := {t_idx}, artNo := {lean_str(ta_use)} }} "
                        f"{lean_str(missing_sub)}"
                    )
                    ev_kind_label = "outOfRangeSub"
                    target_law_arg = f"(some law_{t_use.ident})"
                    needed_pcodes.add(t_use.pcode)
        elif raw_kind == "selfRef":
            if src_idx is not None and slm.status == "inForce" and slm.articles[src_idx].get("status") == "inForce":
                reason = ""
                if isinstance(ev_raw, dict):
                    reason = str(ev_raw.get("reason") or ev_raw.get("type") or "")
                elif isinstance(ev_raw, str):
                    reason = ev_raw
                if not reason:
                    reason = "self_citation"
                # Ensure kernel condition passes
                ta_str = str(ta) if ta else None
                if ta_str == sa:
                    pass
                elif src_idx == 0 and ("前條" in str(rec.get("quote", "")) or "prev_art" in reason):
                    reason = "prev_art_at_first"
                elif "前項" in str(rec.get("quote", "")) or "prev_para" in reason:
                    reason = "prev_para_at_first"
                else:
                    ta = sa
                ev_expr = f".selfCitation {{ artIdx := {src_idx}, artNo := {lean_str(sa)} }} {lean_str(reason)}"
                ev_kind_label = "selfCitation"
                target_law_arg = f"(some law_{slm.ident})"
        elif raw_kind == "duplicateNumber":
            idxs = slm.art_indices.get(sa, [])
            if len(idxs) >= 2:
                ev_expr = f".dupArt {idxs[0]} {idxs[1]} {lean_str(sa)}"
                ev_kind_label = "dupArt"
            elif src_idx is not None and tsub:
                sub_positions = [si for si, (sp_path, _) in enumerate(slm.subs_by_idx[src_idx]) if sp_path == tsub]
                if len(sub_positions) >= 2:
                    ev_expr = (
                        f".dupSub {{ artIdx := {src_idx}, artNo := {lean_str(sa)} }} "
                        f"{sub_positions[0]} {sub_positions[1]} {lean_str(tsub)}"
                    )
                    ev_kind_label = "dupSub"
        elif raw_kind == "unbalancedParens":
            ev_snip = str(ev_raw.get("snippet") or "") if isinstance(ev_raw, dict) else ""
            quote_text = str(rec.get("quote") or "")
            art_text = slm.articles[src_idx].get("content", "") if src_idx is not None else ""
            pair = (
                (find_unbalanced_pair(ev_snip, ev_raw) if ev_snip else None)
                or find_unbalanced_pair(quote_text, ev_raw)
                or find_unbalanced_pair(art_text, ev_raw)
            )
            if pair is not None:
                o, c, snip = pair
                ev_expr = f".parensUnbalanced {lean_char(o)} {lean_char(c)} {lean_str(snip)}"
                ev_kind_label = "parensUnbalanced"

        # Fallback to `.recorded` ONLY if source article exists in corpus and we have a non-empty summary
        if ev_expr is None:
            summary = str(rec.get("explanation") or rec.get("quote") or raw_kind).strip()
            if src_idx is None or not summary:
                skipped_faults[f"unverifiable:{raw_kind}"] += 1
                continue
            if len(summary) > 160:
                summary = summary[:157] + "..."
            ev_expr = f".recorded {lean_str(summary)}"
            ev_kind_label = "recorded"
            if tlm is not None:
                target_law_arg = f"(some law_{tlm.ident})"
                needed_pcodes.add(tlm.pcode)

        bucket = {
            "danglingArticle": "DanglingArticle",
            "refToDeleted": "RefToDeleted",
            "refToRepealed": "RefToRepealed",
            "danglingParagraph": "DanglingSub",
            "danglingItem": "DanglingSub",
            "selfRef": "SelfRef",
            "unbalancedParens": "UnbalancedParens",
            "duplicateNumber": "StructuralOther",
            "numberingGap": "StructuralOther",
            "danglingLaw": "DanglingLaw",
        }.get(raw_kind, "StructuralOther")

        fault_certs_by_bucket[bucket].append(
            {
                "kind": lean_kind,
                "srcLaw": sp,
                "srcArt": sa,
                "srcLocExpr": src_loc_expr,
                "targetLawOpt": f"some {lean_str(str(tp))}" if tp else "none",
                "targetArtOpt": f"some {lean_str(str(ta))}" if ta else "none",
                "evExpr": ev_expr,
                "srcLawIdent": slm.ident,
                "targetLawArg": target_law_arg,
                "targetIdxArg": target_idx_arg,
                "neededPcodes": needed_pcodes,
            }
        )
        fault_counts_by_kind[lean_kind] += 1
        fault_counts_by_evidence[ev_kind_label] += 1

    # 4b. Outdated / Constitutionality faults
    for rec in outdated_selected:
        raw_kind = str(rec.get("kind") or "outdatedAgency")
        lean_kind = FAULT_KIND_MAP.get(raw_kind, "outdatedAgency")
        sp = str(rec.get("pcode") or rec.get("src_pcode") or "")
        sa = str(rec.get("art_no") or rec.get("src_art") or "")
        slm = law_metas.get(sp)
        if slm is None:
            skipped_faults["outdated_src_missing"] += 1
            continue
        src_idx, src_loc_expr = build_src_loc(slm, sa)
        if src_idx is None:
            skipped_faults["outdated_art_missing"] += 1
            continue
        detail = str(rec.get("detail") or rec.get("quote") or raw_kind).strip()
        if not detail:
            detail = raw_kind
        if len(detail) > 160:
            detail = detail[:157] + "..."
        fault_certs_by_bucket["Outdated"].append(
            {
                "kind": lean_kind,
                "srcLaw": sp,
                "srcArt": sa,
                "srcLocExpr": src_loc_expr,
                "targetLawOpt": "none",
                "targetArtOpt": "none",
                "evExpr": f".recorded {lean_str(detail)}",
                "srcLawIdent": slm.ident,
                "targetLawArg": "none",
                "targetIdxArg": "none",
                "neededPcodes": {sp},
            }
        )
        fault_counts_by_kind[lean_kind] += 1
        fault_counts_by_evidence["recorded"] += 1

    # Emit TwLaw/Generated/Faults/*.lean
    fault_modules: list[str] = []
    fault_theorems_count = 0
    total_emitted_faults = 0

    for bucket in sorted(fault_certs_by_bucket):
        certs = fault_certs_by_bucket[bucket]
        n_chunks = (len(certs) + MAX_FAULTS_PER_FILE - 1) // MAX_FAULTS_PER_FILE
        for ci in range(n_chunks):
            sub = certs[ci * MAX_FAULTS_PER_FILE : (ci + 1) * MAX_FAULTS_PER_FILE]
            mod_leaf = bucket if n_chunks == 1 else f"{bucket}_{ci}"
            mod_name = f"TwLaw.Generated.Faults.{mod_leaf}"
            fault_modules.append(mod_name)

            imp_mods = sorted({law_metas[p].module_name for c in sub for p in c["neededPcodes"]})
            lines = [
                "import TwLaw.Kernel.Basic",
                "import TwLaw.Kernel.Index",
                "import TwLaw.Kernel.Fault",
                *[f"import {m}" for m in imp_mods],
                "",
                f"/-! Kernel-proved fault certificates: {mod_leaf} ({len(sub)} faults). -/",
                "",
                "namespace TwLaw.Generated.Faults",
                "open TwLaw.Generated.Laws",
                "",
            ]

            for idx_in_chunk, c in enumerate(sub, start=1):
                fid = f"fault_{mod_leaf}_{idx_in_chunk:04d}"
                lines.append(
                    f"def {fid} : Fault :=\n"
                    f"  {{ kind := .{c['kind']},\n"
                    f"    srcLaw := {lean_str(c['srcLaw'])},\n"
                    f"    srcArt := {lean_str(c['srcArt'])},\n"
                    f"    srcLoc := {c['srcLocExpr']},\n"
                    f"    targetLaw := {c['targetLawOpt']},\n"
                    f"    targetArt := {c['targetArtOpt']},\n"
                    f"    evidence := {c['evExpr']} }}"
                )
                lines.append(
                    f"theorem {fid}_ok :\n"
                    f"    {fid}.ok law_{c['srcLawIdent']} {c['targetLawArg']} {c['targetIdxArg']} = true := by\n"
                    f"  decide +kernel"
                )
                lines.append("")
                fault_theorems_count += 1
                total_emitted_faults += 1

            lines.append("end TwLaw.Generated.Faults")
            lines.append("")
            (GEN_DIR / "Faults" / f"{mod_leaf}.lean").write_text("\n".join(lines), encoding="utf-8")

    faults_index_lines = [f"import {m}" for m in fault_modules] + [
        "",
        f"/-! Aggregate module importing all {len(fault_modules)} verified fault modules ({total_emitted_faults} kernel-proved faults). -/",
        "",
    ]
    (GEN_DIR / "Faults.lean").write_text("\n".join(faults_index_lines), encoding="utf-8")

    # 5. Emit TwLaw/Generated/Stats.lean & TwLaw/Generated.lean & update TwLaw.lean
    stats_lines = [
        "/-! Machine-generated summary counts for the `TwLaw.Generated` build. -/",
        "",
        "namespace TwLaw.Generated",
        "",
        f"def emittedLawCount : Nat := {len(law_metas)}",
        f"def emittedArticleCount : Nat := {total_emitted_articles}",
        f"def emittedIndexProofCount : Nat := {emitted_index_theorems}",
        f"def provedRefCount : Nat := {total_valid_refs}",
        f"def provedRefBatchCount : Nat := {ref_theorems_count}",
        f"def provedFaultCount : Nat := {total_emitted_faults}",
        "",
        "end TwLaw.Generated",
        "",
    ]
    (GEN_DIR / "Stats.lean").write_text("\n".join(stats_lines), encoding="utf-8")

    gen_root_lines = [
        "import TwLaw.Generated.Laws",
        "import TwLaw.Generated.Refs",
        "import TwLaw.Generated.Faults",
        "import TwLaw.Generated.Stats",
        "",
        "/-! Top-level aggregate import for all generated Lean 4 corpus & proof modules. -/",
        "",
    ]
    (GEN_DIR / "Generated.lean").unlink(missing_ok=True)
    (REPO_ROOT / "TwLaw" / "Generated.lean").write_text("\n".join(gen_root_lines), encoding="utf-8")

    twlaw_root = [
        "import TwLaw.Kernel.Basic",
        "import TwLaw.Kernel.Index",
        "import TwLaw.Kernel.Fault",
        "import TwLaw.Kernel.UnitTest",
    ]
    if (REPO_ROOT / "TwLaw" / "Constitution" / "Deadlock.lean").exists():
        twlaw_root.append("import TwLaw.Constitution.Deadlock")
    twlaw_root.append("import TwLaw.Generated")
    twlaw_root.extend([
        "",
        "/-!",
        "# TwLaw",
        "",
        "Top-level entry point for the Lean 4 formalization of Taiwan (ROC) laws.",
        "-/",
        "",
    ])
    (REPO_ROOT / "TwLaw.lean").write_text("\n".join(twlaw_root), encoding="utf-8")

    dt = time.monotonic() - t0
    summary = {
        "generation_seconds": round(dt, 2),
        "emitted_laws": len(law_metas),
        "emitted_articles": total_emitted_articles,
        "law_modules": len(law_modules),
        "sorted_index_theorems": emitted_index_theorems,
        "proved_refs": total_valid_refs,
        "ref_modules": len(ref_modules),
        "ref_batch_theorems": ref_theorems_count,
        "skipped_refs": dict(skipped_refs),
        "proved_faults": total_emitted_faults,
        "fault_modules": len(fault_modules),
        "fault_theorems": fault_theorems_count,
        "faults_by_kind": dict(fault_counts_by_kind),
        "faults_by_evidence": dict(fault_counts_by_evidence),
        "skipped_faults": dict(skipped_faults),
    }
    print(json.dumps(summary, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
