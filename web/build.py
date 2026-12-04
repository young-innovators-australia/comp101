#!/usr/bin/env python3
"""Build the public handouts. Requires the Python-Markdown package only."""
import html
import os
from pathlib import Path
import re
import shutil
import sys
from urllib.parse import urlsplit

try:
    import markdown
except ImportError:
    sys.exit("Install the website builder first: sudo apt install python3-markdown")

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "dist"
PAGES = {ROOT / "web/index.md": OUT / "index.html",
         ROOT / "labs/README.md": OUT / "labs/index.html"}
PAGES.update({p: OUT / p.relative_to(ROOT).parent / "index.html"
              for p in sorted((ROOT / "labs").glob("[0-9][0-9]/README.md"))})


def relative(path, current):
    return os.path.relpath(path, current.parent).replace(os.sep, "/")


def rewrite_links(markup, source, destination):
    def replace(match):
        url = html.unescape(match[1])
        parts = urlsplit(url)
        if parts.scheme or parts.netloc or not parts.path or parts.path.startswith("/"):
            return match[0]
        target = (source.parent / parts.path).resolve()
        if target in PAGES:
            target = PAGES[target]
        elif target.is_relative_to(ROOT / "labs") and target.suffix == ".c":
            target = OUT / target.relative_to(ROOT)
        else:
            raise ValueError(f"Unpublished local link in {source}: {url}")
        url = relative(target, destination)
        if parts.fragment:
            url += "#" + parts.fragment
        return 'href="' + html.escape(url, quote=True) + '"'
    return re.sub(r'href="([^"]+)"', replace, markup)


# dist is generated: rebuilding removes pages for deleted exercises as well.
if OUT.is_symlink():
    sys.exit("Refusing to build into a symlinked dist directory")
if OUT.exists():
    shutil.rmtree(OUT)
OUT.mkdir()
shutil.copytree(ROOT / "web/assets", OUT / "assets", dirs_exist_ok=True)
for source, destination in PAGES.items():
    text = source.read_text()
    title, body = text.split("\n", 1)
    title = title.removeprefix("# ").strip()
    md = markdown.Markdown(extensions=["fenced_code", "tables", "toc"],
                           extension_configs={"toc": {"toc_depth": "2-2"}})
    content = rewrite_links(md.convert(body), source, destination)
    links = []
    for path in PAGES:
        if path.parent.name.isdecimal():
            current = 'aria-current="page"' if path == source else ""
            links.append(f'<a {current} href="{relative(PAGES[path], destination)}">'
                         f'Lab {path.parent.name}</a>')
    navigation = "".join(links)
    destination.parent.mkdir(parents=True, exist_ok=True)
    page = f'''<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="YIA C101 programming labs: C, arrays, functions and practical exercises.">
<title>{html.escape(title)} | YIA C101</title>
<link rel="stylesheet" href="{relative(OUT / 'assets/main.css', destination)}">
<script src="{relative(OUT / 'assets/main.js', destination)}" defer></script>
</head><body><a class="skip" href="#main">Skip to content</a>
<header><a class="brand" href="{relative(OUT / 'index.html', destination)}"><b>YIA</b><span>Young Innovators Australia</span></a><span class="course">C101 / Programming fundamentals</span></header>
<div class="layout"><aside><p class="nav-label">LABORATORY HANDBOOK</p>
<nav aria-label="Labs"><a href="{relative(OUT / 'index.html', destination)}">Course home</a>{navigation}</nav>
<div class="on-page"><p class="nav-label">ON THIS PAGE</p>{md.toc}</div>
<p class="aside-note">Write. Run. Understand.<br>Ask your tutor when you get stuck.</p></aside>
<main id="main"><div class="eyebrow">YOUNG INNOVATORS AUSTRALIA · C101</div>
<h1>{html.escape(title)}</h1>{content}
<footer>C101 · Young Innovators Australia<br>Run compiler, autotest and submission commands on the YIA server.</footer>
</main></div></body></html>'''
    destination.write_text(page)
for starter in (ROOT / "labs").glob("[0-9][0-9]/starter/*.c"):
    destination = OUT / starter.relative_to(ROOT)
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(starter, destination)
print(f"Built {len(PAGES)} pages in {OUT}")
