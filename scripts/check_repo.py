#!/usr/bin/env python3
"""Check the Docker-coda curriculum's indexes, scenario files, and shell syntax."""

from __future__ import annotations

import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
errors: list[str] = []
registered: set[Path] = set()
registered_ids: set[str] = set()


def fail(message: str) -> None:
    errors.append(message)


def read_json(path: Path):
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        fail(f"{path.relative_to(ROOT)}: invalid or unreadable JSON ({exc})")
        return None


root_index = read_json(ROOT / "structure.json")
if not isinstance(root_index, dict) or not isinstance(root_index.get("items"), list):
    fail("structure.json must contain an items array")
else:
    for level in root_index["items"]:
        rel = Path(str(level.get("path", "")))
        level_dir = ROOT / rel
        if not rel.parts or not level_dir.is_dir():
            fail(f"structure.json references missing level directory: {rel}")
            continue
        level_index = read_json(level_dir / "structure.json")
        if not isinstance(level_index, dict) or not isinstance(level_index.get("items"), list):
            fail(f"{rel}/structure.json must contain an items array")
            continue
        for item in level_index["items"]:
            scenario_rel = rel / str(item.get("path", ""))
            scenario = ROOT / scenario_rel
            if not scenario.is_dir():
                fail(f"{rel}/structure.json references missing scenario: {scenario_rel}")
                continue
            registered.add(scenario.resolve())
            for required in ("index.json", "intro.md", "setup.sh", "finish.md"):
                if not (scenario / required).is_file():
                    fail(f"{scenario_rel}: missing {required}")

            index = read_json(scenario / "index.json")
            if not isinstance(index, dict):
                continue
            scenario_id = re.match(r"(S\d+\.\d+\.\d+)\b", str(index.get("title", "")))
            if scenario_id:
                registered_ids.add(scenario_id.group(1))
            else:
                fail(f"{scenario_rel}/index.json: title must start with a scenario ID such as S0.1.1")
            steps = index.get("details", {}).get("steps", [])
            if not isinstance(steps, list) or not steps:
                fail(f"{scenario_rel}/index.json: details.steps must be a non-empty array")
                continue
            for number, step in enumerate(steps, start=1):
                for key in ("text", "verify"):
                    ref = step.get(key)
                    # Verification is intentionally optional for observational steps.
                    if key == "verify" and ref is None:
                        continue
                    if not isinstance(ref, str) or not (scenario / ref).is_file():
                        fail(f"{scenario_rel}/index.json: step {number} has missing {key} file {ref!r}")

orphans = []
for index_file in ROOT.glob("level-*/**/index.json"):
    if index_file.parent.resolve() not in registered:
        orphans.append(index_file.parent.relative_to(ROOT))
for orphan in orphans:
    fail(f"scenario has index.json but is not registered in a level structure: {orphan}")

roadmap_path = ROOT / "SCENARIO_ROADMAP.md"
try:
    roadmap = roadmap_path.read_text(encoding="utf-8")
    roadmap_ids = set(re.findall(r"^\| `(S\d+\.\d+\.\d+)` \|", roadmap, re.MULTILINE))
    for missing_id in sorted(registered_ids - roadmap_ids):
        fail(f"SCENARIO_ROADMAP.md: registered scenario {missing_id} is not listed")
    for stale_id in sorted(roadmap_ids - registered_ids):
        fail(f"SCENARIO_ROADMAP.md: lists unregistered scenario {stale_id} as present")
except OSError as exc:
    fail(f"SCENARIO_ROADMAP.md: unreadable ({exc})")

shell_files = sorted(ROOT.glob("**/*.sh"))
shell_files = [p for p in shell_files if ".git" not in p.parts]
bash = shutil.which("bash")
if bash:
    for script in shell_files:
        result = subprocess.run([bash, "-n", str(script)], capture_output=True, text=True)
        if result.returncode:
            fail(f"{script.relative_to(ROOT)}: bash -n failed: {result.stderr.strip()}")
else:
    print("SKIP: bash syntax checks (bash not found)")

scenario_count = len(registered)
module_count = sum(1 for p in ROOT.glob("level-*/*") if p.is_dir() and p.name.startswith("M"))
if errors:
    print(f"FAIL: {len(errors)} issue(s) found across {scenario_count} registered scenarios")
    for error in errors:
        print(f"- {error}")
    sys.exit(1)

print(f"PASS: {scenario_count} registered scenarios; {module_count} module directories")
print(f"PASS: required scenario files and all referenced step files exist")
print(f"PASS: {len(shell_files)} shell scripts pass bash -n" if bash else "PASS: structure checks")
