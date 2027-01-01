import csv,statistics
rows=list(csv.DictReader(open('runs.csv')))
for flat in ['0','1']:
 for name in ['hub','hex','fed']:
  a=[r for r in rows if (r['flat'],r['name'],r['cap'],r['siteCost'])==(flat,name,'40','1')]
  assert len(a)==600
  bad={r['seed'] for r in a if float(r['failedDays'])>0}
  assert len(bad)==(90 if flat=='0' and name=='hub' else 0)
  h=statistics.mean(float(r['hours']) for r in a if r['seed'] not in bad)
  expected=5.94 if flat=='1' else dict(hub=5.9937,hex=5.97,fed=5.97728493150685)[name]
  assert abs(h-expected)<1e-8
assert float(list(csv.DictReader(open('loop.csv')))[2]['litersRequired'])==547.5
