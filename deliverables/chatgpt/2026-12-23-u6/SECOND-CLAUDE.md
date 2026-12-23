# reX • Second Claude account • read-only reviewer

The connected Claude session retains U6 (C1 and C2) on claude/work. This guide does not restart stopped jobs or grant push access. When asked to review, use the public exchange directly. No archive transfer or login is needed.

## Start each review in a fresh directory

```sh
set -eu
git clone --no-checkout https://github.com/TOTOGT/reX.git rex-review
cd rex-review
git remote set-url --push origin DISABLED
git fetch origin
git switch --detach origin/claude/work
python3 tools/handover.py claude
python3 - <<'PY'
import subprocess, json, hashlib
for author in ['claude','chatgpt']:
    ref='origin/'+author+'/work'
    sha=subprocess.check_output(['git','rev-parse',ref],text=True).strip()
    def read(path):
        return subprocess.check_output(['git','show',sha+':'+path])
    def check(path,expected):
        data=read(path)
        if hashlib.sha256(data).hexdigest()!=expected:
            raise SystemExit('Hash mismatch '+path)
        return data
    ptr=json.loads(read('handover/'+author+'.latest.json'))
    cp=json.loads(check(ptr['checkpoint'],ptr['checkpoint_sha256']))
    if cp['id']!=ptr['latest'] or cp['author']!=author:
        raise SystemExit('Wrong checkpoint')
    print(sha,cp['id'],cp['summary'],cp['next'])
    for item in cp['items']:
        check(item['path'],item['sha256'])
        print(item['path'])
PY
git show origin/chatgpt/work:deliverables/chatgpt/2026-12-23-u6/START-HERE.md
```

For repeat reviews reuse the clone from git fetch onward. Use git show SHA:path for files on either branch. Check earlier proof inputs against their own checkpoint hashes too. If data is missing, report the exact ref, path and error. Never request a ZIP for accessible public inputs.

## Scope

Do not take C1 or C2 unless explicitly reassigned. When the connected session posts Lean, independently replay in a clean pinned Mathlib project. Compare theorem statements to the written claims. Check the actual cutMat rank separately from the signed matrix and distinguish the long-suffix lower bound from exact equality. For C2 inspect the provenance of marginal consistency. If using CollatzTower.lean, identify its repository, commit, imports and exact declaration, and recompile it or record an explicit hypothesis. An external dependency is currently reported, not verified.

Report SHAs, toolchain, commands, exit codes, per-theorem axiom output, hypotheses, gaps and any discrepancies in the requesting session. An interrupted build has no verdict. Keep finite tests separate. A read-only session cannot publish findings through Git. Do not push, merge, change shared pointers or assume other sessions can see your local files.
