"""Offline tests. Run without sudo beside install.sh. No network or system services."""
from pathlib import Path
import subprocess,tempfile,os
src=Path(__file__).with_name('install.sh').read_text()
url='rtmps://a.rtmps.youtube.com/live2'
key='dummy-only-1234'
def run(data,existing=True,ok=False,fail=False):
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)
        (p/'etc/systemd/system').mkdir(parents=True)
        f=p/'etc/cajueiro/ingest'
        if existing:
            f.parent.mkdir()
            f.write_text('previous')
            inode=f.stat().st_ino
        for name in ['cajueiro.py','cajueiro.service']:
            (p/name).write_text('stub')
        script=src.replace('/etc/',tmp+'/etc/').replace('/opt/',tmp+'/opt/')
        mocks="""apt-get(){ echo apt >>calls; }
systemctl(){ echo "$*" >>calls; }
sleep(){ :; }
"""
        if fail: mocks+='mv(){ return 1; }\n'
        (p/'install.sh').write_text(mocks+script)
        r=subprocess.run(['bash','install.sh'],cwd=p,input=data,text=True,capture_output=True,env={'PATH':'/usr/bin:/bin'})
        assert key not in r.stdout+r.stderr
        assert (r.returncode==0)==ok
        calls=(p/'calls').read_text() if (p/'calls').exists() else ''
        assert not list(f.parent.glob('.ingest.*'))
        if ok:
            assert f.read_text()==data.splitlines()[1].rstrip('/')+'/'+key+'\n'
            assert f.stat().st_mode&0o777==0o600 and f.parent.stat().st_mode&0o777==0o700
            assert calls.count('restart cajueiro')==1
        else:
            assert calls==('apt\napt\n' if fail else '')
            if existing: assert f.read_text()=='previous' and inode==f.stat().st_ino
            else: assert not f.exists()
def form(server=url,k=key):
    return 'cajueiro\n'+server+'\n'+k+'\n'
bad=['','\n\n','yes\n','cajueiro\n'+url+'\n',form(''),form(k=''),form(k=' '+key),form(k=key+' '),form(k='abc'),form(k='bad/keyxx'),form(url+'?bad'),form(url.replace('a.rtmps.youtube.com','example.invalid')),form(url.replace('rtmps:', 'rtmp:'))]
for existing in (True,False):
    for data in bad:run(data,existing)
    run(form(),existing,fail=True)
    for server in (url,url+'/',url.replace('/live2',':443/live2')):
        run(form(server),existing,ok=True)
print(2*(len(bad)+4),'offline cases passed')
