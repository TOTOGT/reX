# Compare observed full-key thresholds k*(m) with two rules.
# Rule A (my earlier fit, 2^(m-2)+b0+1, b0 = least b with 2*3^(b-1) >= 2^m): matches 11/14, misses m=7,12,15 by +1.
# Rule B (d+c+1, c = least c with 3^c >= 2*2^m; the form the Lean lower bound uses): see output.
obs={2:6,3:8,4:9,5:13,6:22,7:39,8:71,9:136,10:264,11:521,12:1034,13:2058,14:4107,15:8204,16:16396,17:32781,18:65549}
def ruleA(m):
    b=1
    while 2*3**(b-1)<2**m: b+=1
    return 2**(m-2)+b+1
def ruleB(m):
    c=1
    while 3**c<2*2**m: c+=1
    return 2**(m-2)+c+1
print("m obs ruleA ruleB")
for m in range(2,19):
    print(m,obs[m],ruleA(m),ruleB(m),"A_ok" if ruleA(m)==obs[m] else "A_diff","B_ok" if ruleB(m)==obs[m] else "B_diff")
print("Rule B predictions m=19..26:",[ (m,ruleB(m)) for m in range(19,27)])
