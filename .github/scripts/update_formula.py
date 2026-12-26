#!/usr/bin/env python3
"""Point Formula/nr.rb at the latest noderings/cli release."""
import json
import os
import re
import sys
import urllib.request
from urllib.parse import urlparse

REPO = "noderings/cli"
FORMULA = "Formula/nr.rb"


def get(url):
    headers = {"User-Agent": "noderings-tap"}
    token = os.environ.get("GITHUB_TOKEN", "").strip()
    if token and urlparse(url).hostname == "api.github.com":
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read().decode()


tag = json.loads(get(f"https://api.github.com/repos/{REPO}/releases/latest"))["tag_name"]
version = tag.lstrip("v")
sums = {}
for line in get(f"https://github.com/{REPO}/releases/download/{tag}/checksums.txt").splitlines():
    digest, _, name = line.partition("  ")
    sums[name.strip()] = digest

text = open(FORMULA).read()
if f'version "{version}"' in text:
    print(f"already at {version}")
    sys.exit(0)

text = re.sub(r'version "[^"]+"', f'version "{version}"', text, count=1)


def fix(match):
    osname, arch = match.group(1), match.group(2)
    name = f"nr_{version}_{osname}_{arch}.tar.gz"
    return (
        f'url "https://github.com/{REPO}/releases/download/{tag}/{name}"\n'
        f'      sha256 "{sums[name]}"'
    )


text = re.sub(
    r'url "https://github.com/noderings/cli/releases/download/[^/]+/nr_[^_]+_(darwin|linux)_(arm64|amd64)\.tar\.gz"\n\s+sha256 "[0-9a-f]+"',
    fix,
    text,
)
open(FORMULA, "w").write(text)
print(f"updated to {version}")
