#!/usr/bin/env python3
"""Re-hash every file named in a checkpoint (working tree, or a git ref with --ref) and check the ledger chain."""
import glob, json, os, sys, hashlib, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from _common import *

def blob(ref, path):
    r = subprocess.run(["git", "-C", ROOT, "show", "%s:%s" % (ref, path)], capture_output=True)
    return r.stdout if r.returncode == 0 else None

def superseded_version(cp_path, it):
    """True only if a LATER checkpoint lists this path (so this entry is history, not the current claim)
    and the content it hashed is found in git: at the recorded commit, else at the commit that added the checkpoint."""
    rel = os.path.relpath(os.path.abspath(cp_path), ROOT).replace(os.sep, "/")
    later = any(any(x["path"] == it["path"] for x in json.load(open(f))["items"])
                for f in glob.glob(os.path.join(ROOT, "checkpoints", "*.json"))
                if os.path.basename(f) > os.path.basename(rel))
    if not later:
        return None
    try:
        rec = json.load(open(os.path.join(ROOT, "checkpoint-history.json")))["versions"]
    except FileNotFoundError:
        rec = []
    commits = [r["commit"] for r in rec if (r["checkpoint"], r["path"], r["sha256"]) == (rel, it["path"], it["sha256"])]
    commits += git("log", "--diff-filter=A", "--format=%H", "--", rel, check=False).split()
    for c in commits:
        r = subprocess.run(["git", "-C", ROOT, "cat-file", "blob", c + ":" + it["path"]], capture_output=True)
        if not r.returncode and hashlib.sha256(r.stdout).hexdigest() == it["sha256"]:
            return c
    return None

def check(cp_path, ref=None):
    cp = json.loads(open(cp_path).read()) if ref is None else json.loads(blob(ref, cp_path))
    bad = 0
    for it in cp["items"]:
        data = open(os.path.join(ROOT, it["path"]), "rb").read() if ref is None else blob(ref, it["path"])
        ok = data is not None and hashlib.sha256(data).hexdigest() == it["sha256"]
        old = None if ok or ref is not None else superseded_version(cp_path, it)
        label = "OK       " if ok else ("HISTORY  " if old else "MISMATCH ")
        ok = ok or bool(old)
        print(label + it["path"] + "  [" + it["class"] + ", " + it["status"] + "]" + ("  @" + old[:10] if old else ""))
        bad += (not ok)
    return bad

def chain():
    import glob
    bad = 0
    for lp in sorted(glob.glob(os.path.join(ROOT, "ledger", "LEDGER*.jsonl"))):
        prev = "0" * 64
        for i, l in enumerate(x for x in open(lp).read().splitlines() if x.strip()):
            if json.loads(l)["prev_line_sha256"] != prev:
                print("LEDGER CHAIN BROKEN", os.path.basename(lp), "line", i + 1); bad += 1
            prev = hashlib.sha256(l.encode()).hexdigest()
    print("ledger chain", "OK" if not bad else "BROKEN")
    return bad

if __name__ == "__main__":
    args = sys.argv[1:]
    ref = None
    if "--ref" in args:
        i = args.index("--ref"); ref = args[i + 1]; del args[i:i + 2]
    bad = chain()
    for a in args:
        bad += check(a, ref)
    sys.exit(1 if bad else 0)
