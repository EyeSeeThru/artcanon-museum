#!/usr/bin/env python3
"""Deterministic exhibit linter for the ArtCanon Museum repo.

No LLM: pure regex + HTTP checks. Modes:
  tools/exhibit_lint.py                 lint every _exhibits/*.md (fail on any error)
  tools/exhibit_lint.py FILE [FILE...]  lint specific exhibit files
Exit code 0 = clean, 1 = failures found.

Checks (each deterministic):
  E01 image URL not fetchable (non-200)
  E02 image Content-Type not browser-renderable (e.g. image/tiff)
  E03 long unbroken token in visible text (likely a raw URL that breaks margins)
  E04 raw URL visible in a figcaption (should be link text instead)
  E05 <img> missing alt attribute
  E06 <figure> missing figcaption
  W02 local asset referenced in exhibit but missing from repo

429 responses from image hosts are treated as SKIP (rate limiting, not a defect).
"""
import base64
import glob
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOKEN_LIMIT = 80

def visible_markdown(md: str) -> str:
    """Strip link URLs (keep link text), code spans/blocks, and HTML tags."""
    s = re.sub(r"```.*?```", "", md, flags=re.S)
    s = re.sub(r"`[^`]*`", "", s)
    s = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", s)  # [text](url) -> text
    s = re.sub(r"\{\{[^}]*\}\}", "", s)              # drop Liquid templates
    s = re.sub(r"<[^>]+>", " ", s)                   # drop HTML tags
    return s

def check_file(path: str) -> list:
    issues = []
    rel = os.path.relpath(path, REPO)
    md = open(path, encoding="utf-8").read()
    body = md.split("---", 2)[-1] if md.startswith("---") else md

    # --- HTML figures ---
    for m in re.finditer(r"<figure>(.*?)</figure>", body, re.S):
        fig = m.group(1)
        n = body[: m.start()].count("\n") + 1
        if "figcaption" not in fig:
            issues.append((rel, n, "E06", "figure has no figcaption"))
        for img in re.finditer(r"<img\b[^>]*>", fig):
            tag = img.group(0)
            if "alt=" not in tag:
                issues.append((rel, n, "E05", f"img missing alt: {tag[:60]}"))
        for url in re.findall(r'src="([^"]+)"', fig):
            issues.extend(check_image_url(rel, n, url))

    # stray <img> outside figures
    for m in re.finditer(r"<img\b[^>]*>", body):
        n = body[: m.start()].count("\n") + 1
        before = body.rfind("<figure>", 0, m.start())
        after = body.find("</figure>", m.start())
        if before == -1 or (after != -1 and body.find("<img", before, m.start()) == -1):
            pass  # inside a figure already covered
        for url in re.findall(r'src="([^"]+)"', m.group(0)):
            issues.extend(check_image_url(rel, n, url))

    # --- visible-text checks ---
    vis = visible_markdown(body)
    for i, line in enumerate(vis.split("\n"), 1):
        for tok in line.split():
            if len(tok) > TOKEN_LIMIT:
                issues.append((rel, i, "E03", f"unbroken token ({len(tok)} chars) breaks margins: {tok[:60]}..."))
    for m in re.finditer(r"<figcaption>(.*?)</figcaption>", body, re.S):
        cap = visible_markdown(m.group(1))
        if "https://" in cap:
            n = body[: m.start()].count("\n") + 1
            issues.append((rel, n, "E04", "raw URL visible in figcaption"))

    # --- figure placement: figures before any section heading are the standard
    # top-portrait pattern, so no placement check here; section-fit stays human/LLM work.

    # --- local assets exist ---
    for m in re.finditer(r'src="(/artcanon-museum/assets/[^"]+)"', body):
        relpath = m.group(1).replace("/artcanon-museum/", "")
        if not os.path.exists(os.path.join(REPO, relpath)):
            n = body[: m.start()].count("\n") + 1
            issues.append((rel, n, "W02", f"local asset missing from repo: {m.group(1)}"))

    return issues

def check_image_url(rel: str, n: int, url: str) -> list:
    issues = []
    if url.startswith("/") or "{{" in url:  # local/Liquid asset, checked separately
        return issues
    r = subprocess.run(
        ["curl", "-sL", "-o", "/dev/null", "-w", "%{http_code} %{content_type}",
         "--max-time", "30", "-A", "artcanon-museum-lint/1.0", url],
        capture_output=True, text=True)
    out = (r.stdout or "").strip()
    code, _, ctype = out.partition(" ")
    if code == "429":
        import time
        time.sleep(6)
        r = subprocess.run(
            ["curl", "-sL", "-o", "/dev/null", "-w", "%{http_code} %{content_type}",
             "--max-time", "30", "-A", "artcanon-museum-lint/1.0", url],
            capture_output=True, text=True)
        out = (r.stdout or "").strip()
        code, _, ctype = out.partition(" ")
    if code == "429":
        return []  # still rate-limited after retry: skip, not a defect
    if code != "200":
        issues.append((rel, n, "E01", f"image not fetchable ({code}): {url[:80]}"))
    elif not ctype.startswith("image/") or ctype == "image/tiff":
        issues.append((rel, n, "E02", f"image not browser-renderable ({ctype}): {url[:80]}"))
    return issues

def main():
    files = sys.argv[1:] or sorted(glob.glob(os.path.join(REPO, "_exhibits", "*.md")))
    all_issues = []
    for f in files:
        all_issues.extend(check_file(f))
    for rel, line, code, msg in all_issues:
        print(f"{rel}:{line}: {code} {msg}")
    print(f"\n{len(files)} file(s) checked, {len(all_issues)} issue(s)")
    sys.exit(1 if all_issues else 0)

if __name__ == "__main__":
    main()
