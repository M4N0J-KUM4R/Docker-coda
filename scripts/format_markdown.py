#!/usr/bin/env python3
"""Format every Markdown file without breaking Killercoda exec-fence macros."""

from __future__ import annotations

import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FENCE_OPEN = re.compile(r"^(\s*)(`{3,}|~{3,})(.*?)(\r?\n)?$")


def rewrite_exec_fences(text: str, restore: bool = False, flags: list[str] | None = None):
    """Temporarily remove closing-fence exec annotations before Prettier parses Markdown."""
    lines = text.splitlines(keepends=True)
    output: list[str] = []
    in_fence = False
    fence_char = ""
    fence_size = 0
    found: list[str] = []

    for line in lines:
        if not in_fence:
            opening = FENCE_OPEN.match(line)
            if opening:
                in_fence = True
                fence_char = opening.group(2)[0]
                fence_size = len(opening.group(2))
            output.append(line)
            continue

        content = line.rstrip("\r\n")
        closing = re.match(
            rf"^\s*({re.escape(fence_char)}{{{fence_size},}})\s*(\{{\{{exec(?: interrupt)?\}}\}})?\s*$",
            content,
        )
        if not closing:
            output.append(line)
            continue

        indentation = re.match(r"^\s*", content).group(0)
        original_flag = closing.group(2) or ""
        if restore:
            assert flags is not None
            if len(found) >= len(flags):
                raise ValueError("Prettier introduced an unexpected fenced code block")
            original_flag = flags[len(found)]
        found.append(original_flag)

        if restore:
            newline = "\r\n" if line.endswith("\r\n") else "\n" if line.endswith("\n") else ""
            line = indentation + closing.group(1) + original_flag + newline
        elif original_flag:
            newline = "\r\n" if line.endswith("\r\n") else "\n" if line.endswith("\n") else ""
            line = indentation + closing.group(1) + newline

        output.append(line)
        in_fence = False
        fence_char = ""
        fence_size = 0

    if in_fence:
        raise ValueError("Markdown contains an unclosed fenced code block")
    if restore and flags is not None and len(found) != len(flags):
        raise ValueError("Prettier changed the number of fenced code blocks")
    return "".join(output), found


def main() -> int:
    files = sorted(path for path in ROOT.rglob("*.md") if ".git" not in path.parts)
    if not files:
        print("No Markdown files found.")
        return 0

    npx = shutil.which("npx")
    if not npx:
        print("error: npx is required to run the pinned Prettier formatter", file=sys.stderr)
        return 1

    try:
        with tempfile.TemporaryDirectory(prefix="docker-coda-markdown-") as temp_dir:
            stage = Path(temp_dir)
            macro_flags: dict[Path, list[str]] = {}
            staged: list[Path] = []

            for source in files:
                relative = source.relative_to(ROOT)
                destination = stage / relative
                destination.parent.mkdir(parents=True, exist_ok=True)
                cleaned, flags = rewrite_exec_fences(source.read_text(encoding="utf-8"))
                destination.write_text(cleaned, encoding="utf-8")
                macro_flags[relative] = flags
                staged.append(destination)

            command = [
                npx,
                "--yes",
                "prettier@3.6.2",
                "--write",
                "--log-level",
                "error",
                "--prose-wrap",
                "always",
                "--print-width",
                "100",
                *map(str, staged),
            ]
            subprocess.run(command, cwd=stage, check=True)

            formatted: dict[Path, str] = {}
            for relative, flags in macro_flags.items():
                formatted_text = (stage / relative).read_text(encoding="utf-8")
                try:
                    restored, _ = rewrite_exec_fences(formatted_text, restore=True, flags=flags)
                except ValueError as exc:
                    raise ValueError(f"{relative}: {exc}") from exc
                formatted[relative] = restored

            for relative, content in formatted.items():
                (ROOT / relative).write_text(content, encoding="utf-8")

    except (OSError, subprocess.CalledProcessError, ValueError) as exc:
        print(f"error: Markdown formatting failed: {exc}", file=sys.stderr)
        return 1

    print(f"Formatted {len(files)} Markdown files (Prettier 3.6.2, 100-column prose wrap).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
