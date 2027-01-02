import csv,statistics
a=list(csv.DictReader(open('strict.csv')))
b=list(csv.DictReader(open('histories.csv')))
assert len(a)==15000 and len(b)==25000
for target in '123':
 def successful(rows,field,value):
    return {r['seed']:int(r['hours']) for r in rows if r[field]==value and r['target']==target and r['q']=='1' and r['common']=='0' and r['continuous']=='1'}
 assert successful(a,'archive','0')==successful(b,'early','12')
 if target=='2':two=successful(a,'archive','2')
 if target=='3':three=successful(a,'archive','2')
both=two.keys()&three.keys()
print(len(both),len(two)-len(both),len(three)-len(both),statistics.mean(three[i]-two[i] for i in both))
assert all(int(r['continuous'])<=int(r['final'])<=int(r['pass']) for r in b)
assert not any(int(r['continuous']) for r in a if r['common']=='1')
