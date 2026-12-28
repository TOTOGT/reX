#!/usr/bin/env python3
"""Copy public-ok, non-draft files from the latest checkpoints into a destination git working tree. Never commits or pushes."""
import json, os, sys, glob, shutil, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from _common import *
if len(sys.argv) != 2: die("usage: export_public.py DEST_WORKING_TREE")
dest = os.path.abspath(sys.argv[1])
br = subprocess.run(["git", "-C", dest, "rev-parse", "--abbrev-ref", "HEAD"], capture_output=True, text=True)
if br.returncode: die("destination is not a git working tree")
if br.stdout.strip() in ("main", "master", "gh-pages"): die("destination is on %s; switch to a topic branch first" % br.stdout.strip())
latest = {}
for f in sorted(glob.glob(os.path.join(ROOT, "checkpoints", "*.json"))):
    cp = json.load(open(f))
    for it in cp["items"]: latest[it["path"]] = it
n = 0
for p, it in latest.items():
    if it["class"] != "public-ok" or it["status"] in ("draft", "reported-unverified"): continue
    tgt = os.path.join(dest, os.path.basename(p)); shutil.copy2(os.path.join(ROOT, p), tgt); n += 1; print("copied", tgt)
print(n, "file(s) copied. Nothing committed, nothing pushed.")
