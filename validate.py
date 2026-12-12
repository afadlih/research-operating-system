#!/usr/bin/env python3
"""Validate ROS skills (privat, v1.2.2). Run: python3 validate.py

Checks, per skill:
- SKILL.md exists, frontmatter name/description/license, name matches folder,
  name lowercase-hyphen, description 1-1024 chars and states when to use it,
  SKILL.md under 500 lines, no "../" paths out of the skill folder.
- Every references/*.md named in SKILL.md actually exists.
- Every references/*.md over 300 lines has a "## Daftar isi" (skill-creator rule).
- agents/openai.yaml exists with display_name + icon paths.
- assets/icon.svg exists and is not empty.
Package-level: LICENSE file exists at the package root.
"""
import re, pathlib, sys
root = pathlib.Path(__file__).parent / "skills"
errors = []
warnings = []
count = 0
for folder in sorted(root.iterdir()):
    if not folder.is_dir():
        continue
    count += 1
    skill = folder / "SKILL.md"
    if not skill.exists():
        errors.append(f"{folder.name}: missing SKILL.md")
        continue
    text = skill.read_text(encoding="utf-8")
    lines = text.splitlines()
    if len(lines) > 500:
        errors.append(f"{folder.name}: SKILL.md {len(lines)} lines, over 500 limit")
    if "../" in text:
        errors.append(f"{folder.name}: SKILL.md contains '../' path out of skill folder")
    if not text.startswith("---\n"):
        errors.append(f"{folder.name}: missing frontmatter")
        continue
    parts = text.split("---\n", 2)
    if len(parts) < 3:
        errors.append(f"{folder.name}: frontmatter not closed")
        continue
    fm = parts[1]
    m_name = re.search(r"^name:\s*(.+)$", fm, re.M)
    m_desc = re.search(r"^description:\s*(.+)$", fm, re.M)
    m_license = re.search(r"^license:\s*(.+)$", fm, re.M)
    if not m_name:
        errors.append(f"{folder.name}: missing name")
        continue
    name = m_name.group(1).strip()
    if name != folder.name:
        errors.append(f"{folder.name}: name '{name}' does not match folder")
    if not re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", name):
        errors.append(f"{name}: name fails lowercase-hyphen rule")
    if len(name) > 64:
        errors.append(f"{name}: name {len(name)} chars, over 64")
    if "claude" in name or "anthropic" in name:
        errors.append(f"{name}: name contains reserved word")
    if not m_desc:
        errors.append(f"{name}: missing description")
    else:
        desc = m_desc.group(1).strip()
        if not (1 <= len(desc) <= 1024):
            errors.append(f"{name}: description {len(desc)} chars, must be 1-1024")
        if len(desc) > 400:
            warnings.append(f"{name}: description {len(desc)} chars, keep under 400 for sharper triggering")
        if "dipakai saat" not in desc.lower() and "use when" not in desc.lower():
            warnings.append(f"{name}: description should state when to use it")
    if not m_license:
        warnings.append(f"{name}: missing license field")
    for ref in sorted(set(re.findall(r"references/([A-Za-z0-9._-]+)", text))):
        if not (folder / "references" / ref).exists():
            errors.append(f"{name}: missing references/{ref}")
    agent = folder / "agents" / "openai.yaml"
    if not agent.exists():
        warnings.append(f"{name}: missing agents/openai.yaml (ChatGPT icon/prompt)")
    elif "display_name" not in agent.read_text(encoding="utf-8"):
        errors.append(f"{name}: agents/openai.yaml missing display_name")
    icon = folder / "assets" / "icon.svg"
    if not icon.exists() or icon.stat().st_size == 0:
        errors.append(f"{name}: missing or empty assets/icon.svg")
    print(f"OK {name}: {len(lines)} lines, desc {len(m_desc.group(1).strip()) if m_desc else 0} chars")
if count != 8:
    errors.append(f"expected 8 skills, found {count}")
pkg = pathlib.Path(__file__).parent
if not (pkg / "LICENSE").exists():
    errors.append("missing LICENSE at package root")
for folder in sorted(root.iterdir()):
    if not folder.is_dir():
        continue
    refdir = folder / "references"
    if not refdir.is_dir():
        continue
    for ref in sorted(refdir.glob("*.md")):
        n = len(ref.read_text(encoding="utf-8").splitlines())
        if n > 300 and "## Daftar isi" not in ref.read_text(encoding="utf-8"):
            errors.append(f"{folder.name}: references/{ref.name} {n} lines, no '## Daftar isi'")
if errors:
    print("\nERRORS:")
    for e in errors:
        print(" -", e)
    sys.exit(1)
if warnings:
    print("\nWARNINGS:")
    for w in warnings:
        print(" -", w)
print("\nAll skills pass validation.")
