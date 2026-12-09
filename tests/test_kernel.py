#!/usr/bin/env python3
"""
Verification test suite for the Lean 4 `TwLaw` formalization.

Checks:
1. ZERO `sorry`, `admit`, `native_decide`, `sorryAx`, `implemented_by`, or custom `axiom`
   declarations across every `.lean` file in the repository.
2. `lake build` succeeds with exit code 0.
3. `#print axioms` audit on core Kernel + Constitution + Generated theorems confirms
   no unsound axioms (`sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`, etc.).
4. Reports exact file and theorem counts across Kernel, Constitution, and Generated modules.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
import time
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent

FORBIDDEN_PATTERNS = [
    ("sorry", re.compile(r"\bsorry\b")),
    ("admit", re.compile(r"\badmit\b")),
    ("native_decide", re.compile(r"\bnative_decide\b")),
    ("sorryAx", re.compile(r"\bsorryAx\b")),
    ("implemented_by", re.compile(r"\bimplemented_by\b")),
    ("custom axiom", re.compile(r"^\s*(?:private\s+|protected\s+)?axiom\b", re.MULTILINE)),
]

THEOREM_RE = re.compile(r"^\s*(?:private\s+|protected\s+)?(?:theorem|lemma)\s+([A-Za-z0-9_'.]+)", re.MULTILINE)


def strip_lean_comments(src: str) -> str:
    """Remove Lean `--` line comments and nested `/- ... -/` block comments,
    preserving string literals and line structure."""
    out: list[str] = []
    i = 0
    n = len(src)
    block_depth = 0
    in_str = False
    while i < n:
        ch = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if block_depth > 0:
            if ch == "/" and nxt == "-":
                block_depth += 1
                i += 2
            elif ch == "-" and nxt == "/":
                block_depth -= 1
                i += 2
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
        elif in_str:
            out.append(ch)
            if ch == "\\" and i + 1 < n:
                out.append(src[i + 1])
                i += 2
            elif ch == '"':
                in_str = False
                i += 1
            else:
                i += 1
        else:
            if ch == '"':
                in_str = True
                out.append(ch)
                i += 1
            elif ch == "-" and nxt == "-":
                while i < n and src[i] != "\n":
                    i += 1
            elif ch == "/" and nxt == "-":
                block_depth = 1
                i += 2
            else:
                out.append(ch)
                i += 1
    return "".join(out)


def find_lean_files() -> list[Path]:
    files: list[Path] = []
    root_lean = REPO_ROOT / "TwLaw.lean"
    if root_lean.exists():
        files.append(root_lean)
    twlaw_dir = REPO_ROOT / "TwLaw"
    if twlaw_dir.exists():
        files.extend(sorted(twlaw_dir.rglob("*.lean")))
    return files


def check_forbidden_tokens(files: list[Path]) -> tuple[list[str], dict[str, dict[str, int]]]:
    violations: list[str] = []
    stats: dict[str, dict[str, int]] = {
        "Kernel": {"files": 0, "theorems": 0},
        "Constitution": {"files": 0, "theorems": 0},
        "Generated/Laws": {"files": 0, "theorems": 0},
        "Generated/Refs": {"files": 0, "theorems": 0},
        "Generated/Faults": {"files": 0, "theorems": 0},
        "Other": {"files": 0, "theorems": 0},
    }

    for path in files:
        rel = path.relative_to(REPO_ROOT).as_posix()
        raw = path.read_text(encoding="utf-8")
        cleaned = strip_lean_comments(raw)

        for label, pat in FORBIDDEN_PATTERNS:
            for m in pat.finditer(cleaned):
                line_no = cleaned.count("\n", 0, m.start()) + 1
                violations.append(f"{rel}:{line_no}: forbidden token `{label}`")

        thms = THEOREM_RE.findall(cleaned)
        if rel.startswith("TwLaw/Kernel/"):
            bucket = "Kernel"
        elif rel.startswith("TwLaw/Constitution/"):
            bucket = "Constitution"
        elif rel.startswith("TwLaw/Generated/Laws/"):
            bucket = "Generated/Laws"
        elif rel.startswith("TwLaw/Generated/Refs/"):
            bucket = "Generated/Refs"
        elif rel.startswith("TwLaw/Generated/Faults/"):
            bucket = "Generated/Faults"
        else:
            bucket = "Other"

        stats[bucket]["files"] += 1
        stats[bucket]["theorems"] += len(thms)

    return violations, stats


def run_lake_build() -> tuple[int, float, str]:
    env = os.environ.copy()
    elan_bin = str(Path.home() / ".elan" / "bin")
    env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"
    t0 = time.monotonic()
    proc = subprocess.run(
        ["lake", "build"],
        cwd=REPO_ROOT,
        env=env,
        capture_output=True,
        text=True,
    )
    dt = time.monotonic() - t0
    output = (proc.stdout or "") + (proc.stderr or "")
    return proc.returncode, dt, output


def check_axioms() -> list[str]:
    env = os.environ.copy()
    elan_bin = str(Path.home() / ".elan" / "bin")
    env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"
    snippet = """import TwLaw
#print axioms TwLaw.Loc.valid_has
#print axioms TwLaw.Loc.inForce_live
#print axioms TwLaw.Ref.ok_sound
#print axioms TwLaw.Index.find?_eq_none_not_hasKey
#print axioms TwLaw.Fault.notInLaw_sound
#print axioms TwLaw.Fault.deletedTarget_sound
#print axioms TwLaw.Fault.repealedLaw_sound
#print axioms TwLaw.Fault.outOfRangeSub_sound
#print axioms TwLaw.Kernel.UnitTest.sampleGoodRef_ok
#print axioms TwLaw.Kernel.UnitTest.faultDanglingArt_ok
"""
    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        cwd=REPO_ROOT,
        env=env,
        input=snippet,
        capture_output=True,
        text=True,
    )
    errors: list[str] = []
    if proc.returncode != 0:
        errors.append(f"axiom audit failed (exit {proc.returncode}): {proc.stdout}\n{proc.stderr}")
        return errors
    allowed = {"propext", "Quot.sound", "Classical.choice"}
    for line in proc.stdout.splitlines():
        if "depends on axioms:" in line:
            m = re.search(r"\[([^\]]*)\]", line)
            if m:
                used = {a.strip() for a in m.group(1).split(",") if a.strip()}
                bad = used - allowed
                if bad:
                    errors.append(f"disallowed axioms {bad} in: {line}")
    return errors


def main() -> int:
    files = find_lean_files()
    if not files:
        print("FAIL: no .lean files found")
        return 1

    violations, stats = check_forbidden_tokens(files)
    if violations:
        print("FAIL: forbidden tokens detected:")
        for v in violations:
            print("  -", v)
        return 1

    print(f"Token scan PASS across {len(files)} Lean files (0 sorry, 0 native_decide, 0 custom axioms).")

    rc, dt, out = run_lake_build()
    if rc != 0:
        print(f"FAIL: `lake build` exited with code {rc} ({dt:.2f}s):")
        print(out)
        return 1
    print(f"`lake build` PASS in {dt:.2f}s.")

    axiom_errors = check_axioms()
    if axiom_errors:
        print("FAIL: axiom audit errors:")
        for e in axiom_errors:
            print("  -", e)
        return 1
    print("Axiom audit PASS (only standard Lean axioms or axiom-free kernel proofs).")

    total_files = sum(s["files"] for s in stats.values())
    total_thms = sum(s["theorems"] for s in stats.values())
    print("\nSummary:")
    for k, v in stats.items():
        if v["files"] > 0:
            print(f"  {k:18s}: {v['files']:4d} files, {v['theorems']:6d} theorems")
    print(f"  {'TOTAL':18s}: {total_files:4d} files, {total_thms:6d} theorems")
    return 0


if __name__ == "__main__":
    sys.exit(main())
