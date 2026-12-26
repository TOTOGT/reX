import hashlib,json,subprocess
from pathlib import Path
for row in Path(__file__).with_name('audit.txt').read_text().splitlines():
    rev,ident,digest,count=row.split()
    def read(path):
        return subprocess.check_output(['git','show',rev+':'+path])
    p=json.loads(read('handover/claude.latest.json'))
    raw=read(p['checkpoint'])
    assert hashlib.sha256(raw).hexdigest()==digest==p['checkpoint_sha256']
    c=json.loads(raw)
    assert c['id']==ident==p['latest'] and len(c['items'])==int(count)
    for x in c['items']:
        data=read(x['path'])
        assert len(data)==x['bytes'] and hashlib.sha256(data).hexdigest()==x['sha256']
    print(ident,count,'OK')
