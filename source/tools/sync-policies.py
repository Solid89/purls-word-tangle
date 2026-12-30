#!/usr/bin/env python3
"""Make the in-app policy text from design-assets/POLICIES.md (Kelly's wording, shown in full in Settings).

Only three things are left out, because they are notes for the team, not for players:
  * the heading's approval remark (everything after the dash in the first line),
  * the "[support email - to fill at submission]" placeholder line, until the address exists,
  * the "US prices are listed in ASSEMBLY-SPEC.md" bullet (an internal pointer).
Run from the repo root:  python3 source/tools/sync-policies.py
"""
import re, pathlib
root = pathlib.Path(__file__).resolve().parents[2]
src = (root / "design-assets" / "POLICIES.md").read_text(encoding="utf-8").splitlines()
out = []
for i, line in enumerate(src):
    if i == 0:
        out.append("# Privacy & Purchase Policies"); continue
    if "to fill at submission" in line or "ASSEMBLY-SPEC.md" in line:
        continue
    out.append(line)
text = re.sub(r"\n{3,}", "\n\n", "\n".join(out)).strip() + "\n"
dest = root / "source" / "Sources" / "PurlUI" / "Resources" / "Policies.md"
dest.write_text(text, encoding="utf-8")
print("wrote", dest.relative_to(root), len(text), "bytes")
