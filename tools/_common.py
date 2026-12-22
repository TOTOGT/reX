import hashlib, json, os, subprocess, sys
CLASSES = {"public-ok", "private-only", "phat-confidential", "swarm3-restricted"}
STATUSES = {"proved", "compiled", "hand-proof", "computed", "open", "draft",
            "private-machine-checked", "reported-unverified"}
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(1 << 20), b""):
            h.update(b)
    return h.hexdigest()
def git(*a, check=True):
    r = subprocess.run(["git", "-C", ROOT, "--no-optional-locks"] + list(a), capture_output=True, text=True)
    if check and r.returncode:
        sys.exit("git %s failed: %s" % (" ".join(a), r.stderr.strip()))
    return r.stdout.strip()
def die(msg):
    sys.exit("REFUSED: " + msg)

def policy():
    try:
        return json.load(open(os.path.join(ROOT, ".exchange-policy.json")))
    except FileNotFoundError:
        return {"visibility": "private", "allowed_classes": sorted(CLASSES)}
