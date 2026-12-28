#!/usr/bin/env python3
"""Read the OTHER author's latest checkpoint from origin and re-hash its files at that commit."""
import json, os, sys, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from _common import *
me = sys.argv[1] if len(sys.argv) > 1 else "claude"
other = "chatgpt" if me == "claude" else "claude"
git("fetch", "origin", check=False)
ref = "origin/%s/work" % other
ptr_txt = subprocess.run(["git", "-C", ROOT, "show", "%s:handover/%s.latest.json" % (ref, other)], capture_output=True, text=True)
if ptr_txt.returncode:
    print("No checkpoint from %s yet on %s." % (other, ref)); sys.exit(0)
ptr = json.loads(ptr_txt.stdout)
cp = json.loads(git("show", "%s:%s" % (ref, ptr["checkpoint"])))
print("Latest from %s: %s\n%s\n" % (other, cp["id"], cp.get("summary", "")))
import hashlib
bad = 0
for it in cp["items"]:
    r = subprocess.run(["git", "-C", ROOT, "show", "%s:%s" % (ref, it["path"])], capture_output=True)
    ok = r.returncode == 0 and hashlib.sha256(r.stdout).hexdigest() == it["sha256"]
    bad += not ok
    print(("OK       " if ok else "MISMATCH ") + it["path"] + "  [%s, %s, verified_by=%s]" % (it["class"], it["status"], it["verified_by"]))
print("\nNot claimed:", *cp.get("not_claimed", []), sep="\n  - ")
print("Next:", *cp.get("next", []), sep="\n  - ")
sys.exit(1 if bad else 0)
