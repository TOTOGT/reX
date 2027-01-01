import csv
days=150*365
with open('loop.csv','w') as f:
 w=csv.writer(f);w.writerow(['lossFraction','litersRequired','nutrientUnitsRequired','daysCoveredByExtra1000L'])
 for frac in [0,.000001,.00001,.0001,.001]:
  w.writerow([frac,days*1000*frac,days*frac,1/frac if frac else 'unlimited under assumption'])
