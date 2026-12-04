#!/usr/bin/env python3
"""Check generated links, fragments and the public-file allowlist."""
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1] / "dist"


class Links(HTMLParser):
    def __init__(self, text):
        super().__init__()
        self.targets = []
        self.ids = set()
        self.feed(text)

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if "id" in attrs:
            self.ids.add(attrs["id"])
        for key in ("href", "src"):
            if key in attrs:
                self.targets.append(attrs[key])


pages = {p: Links(p.read_text()) for p in ROOT.rglob("*.html")}
errors = []
for path, page in pages.items():
    for url in page.targets:
        parts = urlsplit(url)
        if parts.scheme or parts.netloc:
            continue
        target = (path.parent / unquote(parts.path)).resolve() if parts.path else path
        if target.is_dir():
            target /= "index.html"
        if not target.is_relative_to(ROOT) or not target.is_file():
            errors.append(f"{path}: missing local target {url}")
        elif parts.fragment and target in pages and unquote(parts.fragment) not in pages[target].ids:
            errors.append(f"{path}: missing fragment {url}")
for path in ROOT.rglob("*"):
    if path.is_file() and path.suffix not in {".html", ".css", ".js", ".c"}:
        errors.append(f"Unexpected public file: {path}")
if not pages:
    errors.append("No generated HTML pages")
if errors:
    raise SystemExit("\n".join(errors))
print(f"Checked links and fragments in {len(pages)} public pages")
