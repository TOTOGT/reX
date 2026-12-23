# Compare observed full-key thresholds k*(m) with the "below-only reach" heuristic.
# Heuristic: b0 = smallest b with 2*3^(b-1) >= 2^m (first class whose below-only reach could fill Z_{2^m}),
# ratio = 2*3^(b0-1)/2^m.  Rule A: s_m = b0+1  (i.e. b* = b0-1, k* = 2^(m-2)+b*+2).
# Observed k* from repo notes (m<=9: threshold-fit/note.md; m10-13: m10..m13 notes; m14..18: ChatGPT checkpoints).
obs={2:6,3:8,4:9,5:13,6:22,7:39,8:71,9:136,10:264,11:521,12:1034,13:2058,14:4107,15:8204,16:16396,17:32781,18:65549}
def pred(m):
    b=1
    while 2*3**(b-1)<2**m: b+=1
    return b, 2*3**(b-1)/2**m, 2**(m-2)+(b-1)+2
print("m  obs  predA  ratio  match")
for m in range(5,19):
    b0,r,p=pred(m); print(m,obs[m],p,round(r,3),"ok" if p==obs[m] else "DIFF %+d"%(obs[m]-p))
print("predictions (unverified):")
for m in range(19,27):
    b0,r,p=pred(m); print(m,p,round(r,3),"(rule reliable only if ratio>=1.3 per 14 data points)" if r>=1.3 else "ratio<1.3: rule may be low by 1")
