#!/usr/bin/env python3
"""Validate a handoff, hash its files, write checkpoint + pointer + ledger line. Never pushes, never merges."""
import json, os, sys, datetime
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from _common import *

def main():
    if len(sys.argv) != 2:
        die("usage: checkpoint.py handoff.json")
    h = json.load(open(sys.argv[1]))
    author = h.get("author")
    if author not in ("claude", "chatgpt"):
        die("author must be claude or chatgpt")
    branch = git("rev-parse", "--abbrev-ref", "HEAD")
    if branch in ("main", "master", "gh-pages") or not branch.startswith(author + "/"):
        die("branch %r is not an %s/* branch" % (branch, author))
    items = h.get("items") or die("no items")
    out = []
    for it in items:
        p = it.get("path", "")
        full = os.path.join(ROOT, p)
        if not os.path.isfile(full):
            die("missing file " + p)
        if not p.startswith("deliverables/%s/" % author):
            die("%s is outside deliverables/%s/" % (p, author))
        if it.get("class") not in CLASSES:
            die("%s: class must be one of %s" % (p, sorted(CLASSES)))
        if it.get("status") not in STATUSES:
            die("%s: status must be one of %s" % (p, sorted(STATUSES)))
        if it["class"] not in policy()["allowed_classes"]:
            die("%s: class %r is not allowed in this %s repository (allowed: %s)" % (p, it["class"], policy()["visibility"], policy()["allowed_classes"]))
        if it["class"] == "swarm3-restricted" and not (h.get("authorization") or "").strip():
            die("%s is swarm3-restricted: record Pablo's authorization text in 'authorization'" % p)
        if it.get("verified_by", "none") == "independent" and it.get("status") == "reported-unverified":
            die("%s: independent verification cannot coexist with reported-unverified" % p)
        out.append(dict(path=p, sha256=sha256(full), bytes=os.path.getsize(full), **{k: it.get(k, d) for k, d in
            (("class", None), ("status", None), ("depends_on", []), ("verified_by", "none"), ("vctx", None), ("note", ""))}))
    now = datetime.datetime.now(datetime.timezone.utc)
    cid = "%s-%s-%s" % (now.strftime("%Y%m%dT%H%M%SZ"), author, h.get("topic", "untitled"))
    cp = dict(id=cid, author=author, branch=branch, parent_commit=git("rev-parse", "HEAD", check=False) or None,
              created_utc=now.isoformat(), topic=h.get("topic"), summary=h.get("summary"),
              authorization=h.get("authorization", ""), items=out,
              not_claimed=h.get("not_claimed", []), next=h.get("next", []))
    body = json.dumps(cp, indent=1, sort_keys=True, ensure_ascii=False)
    cpath = os.path.join(ROOT, "checkpoints", cid + ".json")
    open(cpath, "w").write(body + "\n")
    ptr = dict(latest=cid, checkpoint="checkpoints/%s.json" % cid, checkpoint_sha256=sha256(cpath), branch=branch)
    open(os.path.join(ROOT, "handover", author + ".latest.json"), "w").write(json.dumps(ptr, indent=1) + "\n")
    lp = os.path.join(ROOT, "ledger", "LEDGER-%s.jsonl" % author)
    prev = "0" * 64
    if os.path.exists(lp):
        lines = [l for l in open(lp).read().splitlines() if l.strip()]
        if lines:
            import hashlib
            prev = hashlib.sha256(lines[-1].encode()).hexdigest()
    line = json.dumps(dict(prev_line_sha256=prev, checkpoint=cid, checkpoint_sha256=ptr["checkpoint_sha256"], author=author,
                           created_utc=cp["created_utc"], files=len(out)), sort_keys=True)
    open(lp, "a").write(line + "\n")
    print("checkpoint", cid, "files", len(out))
    print("Next: git add -A && git commit && git push origin", branch, " (never main)")
main()
