import csv,collections,statistics
groups=collections.defaultdict(list)
for x in csv.DictReader(open('histories.csv')):
    groups[tuple(x[k] for k in ('p','q','common','method','k'))].append(x)
assert len(groups)==20
with open('results.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow('interest teacher common policy target survived teacherGap interestGap allocationGap meanRemaining hoursIfSuccessful'.split())
 for key,a in groups.items():
    assert len(a)==len(set(x['seed'] for x in a))==1000
    c=collections.Counter(x['reason'] for x in a)
    winners=[int(x['hours']) for x in a if x['first']=='7']
    for x in a:
        h=[int(x['g'+str(i)]) for i in range(1,7)]
        assert h==sorted(h,reverse=True) and (min(h)==12)==(x['first']=='7')
        assert int(x['hours'])==900*int(x['courses'])<=194400
    w.writerow([*key,len(winners),c['teacher'],c['interest'],c['allocation'],statistics.mean(int(x['g6']) for x in a),round(statistics.mean(winners),1) if winners else 'NA'])
