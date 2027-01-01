#!/usr/bin/env python3
"""Site failure with and without loss of through-traffic. Usage: transit.py <path to experiment-XIII>.
Runs the reviewed run.py in temporary directories; writes nothing into the repository."""
import os, sys, tempfile
import numpy as np
src = open(os.path.join(sys.argv[1], 'run.py')).read()
old = "  b=A.copy();b[12,i]=0;losses.append(loss(b))"
assert old in src
new = "  b=A.copy();b[12,i]=0;b[i,:12]=0;b[:12,i]=0;losses.append(loss(b))"
for label, line in [('processing only', old), ('processing and transit', new)]:
    with tempfile.TemporaryDirectory() as tmp:
        os.chdir(tmp)
        exec(src.replace(old, line), {})
        d = [l.split(',') for l in open('runs.csv').read().split()[1:]]
        net = [l.split(',') for l in open('net.csv').read().split()[1:]]
        os.chdir('/')
    print(label)
    for r in net:
        if r[2] == '40' and r[1] == '0':
            print('  %s mean site-loss deficit %.1f worst %s' % (r[0], float(r[5]), r[6]))
    for c in ['0', '1', '4']:
        for n in ['hub', 'hex', 'fed']:
            x = [r for r in d if r[:4] == [n, '0', '40', c]]
            ok = np.array([float(r[8]) for r in x]).reshape(100, 6).sum(1) == 0
            h = np.array([float(r[6]) for r in x])
            print('  c %s %s passed %d mean_h %.5f worst_free %.2f' % (c, n, ok.sum(), h[ok.repeat(6)].mean(), min(float(r[7]) for r in x)))
